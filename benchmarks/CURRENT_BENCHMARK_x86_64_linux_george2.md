# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-18 09:24 MST on **george2**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2278/2291**
Output reuse at or above 2.0× NumPy: **196/272**
Median nvarray vs NumPy: **3.39× faster** · Average nvarray vs NumPy: **5.58× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 40,900.0 | 103,405.0 | 2.53× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 44,612.0 | 103,466.0 | 2.32× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,595.0 | 3,455.5 | 2.17× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, reversed | 2,141.5 | 3,511.5 | 1.64× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,593.0 | 26,229.5 | 1.41× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,876.5 | 26,290.0 | 1.39× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 922.5 | 1,086.5 | 1.18× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,187.4 | 23,323.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 87.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.2 | 86.9 | 1.04× slower |
| tan **NumPy wins** | 1,024 elements | 8,176.1 | 8,456.1 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 84.3 | 85.3 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 84.6 | 85.4 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 47.5 | 47.4 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.4 | 47.2 | 1.00× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,013.3 | 20,872.3 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,845.5 | 8,764.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,423.4 | 26,150.6 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,401.9 | 11,280.7 | 1.01× faster |
| pow | 1,024 elements | 16,773.6 | 16,548.7 | 1.01× faster |
| power | 1,024 elements | 16,793.5 | 16,539.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,008.3 | 24,602.8 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,208.5 | 16,924.0 | 1.02× faster |
| sinh | 1,024 elements | 13,940.6 | 13,708.4 | 1.02× faster |
| arcsinh | 1,024 elements | 17,052.4 | 16,740.2 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,393.8 | 10,183.6 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,774.4 | 12,511.9 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,185.5 | 49,106.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,572.5 | 19,118.0 | 1.02× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,762.1 | 8,522.9 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,460.5 | 49,074.0 | 1.03× faster |
| expm1 | 1,024 elements | 7,515.7 | 7,288.4 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,492.0 | 20,830.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,479.8 | 9,185.6 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,936.0 | 24,074.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,891.0 | 21,102.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,905.5 | 17,257.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 215.9 | 207.9 | 1.04× faster |
| log1p | 1,024 elements | 8,410.6 | 8,079.7 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,776.5 | 20,876.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,368.0 | 24,268.0 | 1.05× faster |
| arctan | 1,024 elements | 6,261.4 | 5,988.1 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,848.0 | 1,764.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,018.5 | 17,191.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,990.0 | 19,040.5 | 1.05× faster |
| sin | 1,024 elements | 6,804.6 | 6,478.0 | 1.05× faster |
| arctan2 | 1,024 elements | 16,742.6 | 15,928.1 | 1.05× faster |
| log | 1,024 elements | 6,122.6 | 5,812.6 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,689.1 | 21,489.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,175.5 | 20,979.5 | 1.06× faster |
| arccos | 1,024 elements | 6,331.4 | 5,986.2 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,131.0 | 18,026.5 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,191.0 | 19,961.5 | 1.06× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 723.6 | 681.3 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,800.6 | 10,153.0 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 981.0 | 921.5 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,773.5 | 26,087.0 | 1.06× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,153.3 | 8,594.4 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,586.6 | 12,715.2 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,084.5 | 17,810.0 | 1.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,114.5 | 1,040.0 | 1.07× faster |
| log2 | 1,024 elements | 7,470.5 | 6,910.7 | 1.08× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 903.5 | 834.5 | 1.08× faster |
| log10 | 1,024 elements | 9,437.1 | 8,668.0 | 1.09× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 930.5 | 853.5 | 1.09× faster |
| arcsin | 1,024 elements | 6,269.2 | 5,744.3 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,812.7 | 36,457.2 | 1.09× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 647.6 | 593.0 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,955.0 | 15,523.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,031.5 | 19,214.5 | 1.09× faster |
| sin out | 512 elements | 4,038.2 | 3,688.6 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 72,168.5 | 65,755.9 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,240.0 | 1,129.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,016.5 | 922.0 | 1.10× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,611.4 | 9,593.3 | 1.11× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,343.9 | 5,729.2 | 1.11× faster |
| cos | 1,024 elements | 7,566.0 | 6,826.1 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,005.1 | 58,536.4 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.8 | 129.4 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.9 | 123.1 | 1.11× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 507.8 | 453.8 | 1.12× faster |
| Array method: tolist | 3 elements | 127.7 | 113.9 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,561.5 | 19,197.0 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,522.5 | 15,584.0 | 1.12× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 492.4 | 437.0 | 1.13× faster |
| divmod | 1,024 elements | 10,258.4 | 9,087.6 | 1.13× faster |
| Array method: transpose | 1,024 elements | 238.2 | 210.8 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.7 | 110.2 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,722.5 | 2,382.0 | 1.14× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,601.9 | 7,510.6 | 1.15× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.3 | 387.9 | 1.15× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 451.7 | 393.2 | 1.15× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,291.1 | 2,860.0 | 1.15× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 535.6 | 465.2 | 1.15× faster |
| Array method: tolist | 1,024 elements | 14,007.8 | 12,140.9 | 1.15× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 463.9 | 401.5 | 1.16× faster |
| Array method: transpose | 3 elements | 244.5 | 211.4 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 139.8 | 120.6 | 1.16× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 908.5 | 783.5 | 1.16× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,993.3 | 15,513.1 | 1.16× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 477.6 | 411.5 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 128.3 | 110.3 | 1.16× faster |
| exp | 1,024 elements | 6,005.2 | 5,160.0 | 1.16× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 12,328.8 | 10,593.0 | 1.16× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,114.1 | 8,657.8 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 286.9 | 244.9 | 1.17× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,560.3 | 8,154.0 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.2 | 176.9 | 1.18× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.6 | 369.8 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 192.5 | 159.5 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,914.8 | 53,485.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.9 | 87.7 | 1.22× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,155.4 | 1,761.5 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,386.0 | 1,112.0 | 1.25× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,144.0 | 11,293.5 | 1.25× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,940.7 | 7,901.3 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,260.0 | 1,795.0 | 1.26× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 959.5 | 761.5 | 1.26× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,068.5 | 846.0 | 1.26× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 533.1 | 420.8 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,133.3 | 2,466.3 | 1.27× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,540.5 | 1,211.5 | 1.27× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,183.2 | 11,106.2 | 1.28× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 691.7 | 535.7 | 1.29× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 546.2 | 422.1 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,478.8 | 9,620.8 | 1.30× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 612.0 | 471.2 | 1.30× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,004.5 | 771.0 | 1.30× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 700.1 | 537.2 | 1.30× faster |
| square | 3 elements | 379.3 | 290.8 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,651.1 | 44,958.3 | 1.30× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,347.2 | 5,616.1 | 1.31× faster |
| Column-major output: add | 16 × 8, float64, transposed | 508.3 | 386.7 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,554.4 | 9,515.9 | 1.32× faster |
| Array method: reshape | 3 elements | 209.1 | 157.7 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 951.0 | 717.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.5 | 116.8 | 1.35× faster |
| sqrt | 1,024 elements | 1,160.7 | 856.6 | 1.36× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,172.3 | 341,063.2 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,162.0 | 1,583.0 | 1.37× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.8 | 105.4 | 1.38× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,790.6 | 9,204.8 | 1.39× faster |
| Array method: ravel | 3 elements | 137.7 | 98.7 | 1.40× faster |
| Array method: ravel | 1,024 elements | 137.6 | 98.6 | 1.40× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 669.9 | 476.1 | 1.41× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.8 | 232.3 | 1.41× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.2 | 233.4 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,546.0 | 1,084.5 | 1.43× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,558.5 | 63,395.5 | 1.43× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,207.1 | 15,515.7 | 1.43× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,419.3 | 989.3 | 1.43× faster |
| float64 | scalar 3 | 132.2 | 91.6 | 1.44× faster |
| isfinite | 1,024 elements | 617.6 | 427.0 | 1.45× faster |
| float64 | scalar 1,024 | 132.5 | 91.2 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,677.0 | 1,142.5 | 1.47× faster |
| ceil | 1,024 elements | 624.0 | 423.5 | 1.47× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,600.2 | 3,115.9 | 1.48× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 19,270.7 | 13,051.5 | 1.48× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,402.5 | 949.0 | 1.48× faster |
| floor | 1,024 elements | 622.9 | 420.3 | 1.48× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 606.9 | 407.9 | 1.49× faster |
| integer true divide | 1,024 elements, int64 | 2,329.1 | 1,557.9 | 1.50× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 497,976.2 | 332,394.5 | 1.50× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 980.3 | 648.5 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,799.7 | 3,170.6 | 1.51× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,464.5 | 963.0 | 1.52× faster |
| subtract | 1,024 elements | 811.6 | 533.6 | 1.52× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,211.4 | 6,025.5 | 1.53× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,180.7 | 5,995.4 | 1.53× faster |
| normalize | 1,024 elements | 2,628.4 | 1,708.5 | 1.54× faster |
| sqrt out | 512 elements | 790.0 | 513.5 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,302.5 | 842.0 | 1.55× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,714.3 | 6,904.5 | 1.55× faster |
| iterable | 3 elements | 129.3 | 83.2 | 1.55× faster |
| iterable | 1,024 elements | 128.8 | 82.8 | 1.56× faster |
| integer divide | 1,024 elements, int64 | 2,424.1 | 1,558.2 | 1.56× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,425.7 | 6,038.6 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,894.7 | 3,135.4 | 1.56× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 955.1 | 610.6 | 1.56× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,237.1 | 3,976.2 | 1.57× faster |
| divide | 1,024 elements | 972.2 | 617.8 | 1.57× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,281.8 | 813.7 | 1.58× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,361.4 | 5,932.5 | 1.58× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,265.5 | 5,857.8 | 1.58× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,370.5 | 5,918.1 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.8 | 859.4 | 1.58× faster |
| Array method: all | 1,024 elements | 1,344.1 | 848.5 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,367.0 | 859.1 | 1.59× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,391.5 | 874.0 | 1.59× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 783.8 | 491.2 | 1.60× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,470.6 | 5,934.0 | 1.60× faster |
| true divide | 1,024 elements | 992.7 | 621.8 | 1.60× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,618.5 | 5,998.6 | 1.60× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,585.4 | 5,953.1 | 1.61× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,616.1 | 5,967.8 | 1.61× faster |
| in-place floor divide | 1,024 elements | 2,060.5 | 1,275.5 | 1.62× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,684.5 | 5,989.5 | 1.62× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 990.4 | 612.2 | 1.62× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,711.7 | 5,988.8 | 1.62× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,001.6 | 8,609.1 | 1.63× faster |
| zeros | 1,024 elements | 291.4 | 179.1 | 1.63× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 627.7 | 385.2 | 1.63× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,272.5 | 3,235.4 | 1.63× faster |
| Array method: min | 1,024 elements | 715.2 | 436.5 | 1.64× faster |
| integer negative | 1,024 elements, int64 | 548.1 | 334.4 | 1.64× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,633.6 | 13,178.2 | 1.64× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,526.9 | 1,527.2 | 1.65× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,333.5 | 805.5 | 1.66× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,972.8 | 13,195.5 | 1.67× faster |
| Array method: astype | 1,024 elements | 775.7 | 462.7 | 1.68× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 697.8 | 415.8 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.7 | 863.8 | 1.69× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,973.2 | 5,894.8 | 1.69× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,468.5 | 4,389.3 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,470.9 | 862.6 | 1.71× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,382.2 | 6,654.7 | 1.71× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 502.2 | 293.5 | 1.71× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 706.4 | 412.5 | 1.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,104.3 | 643.4 | 1.72× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,418.3 | 1,400.6 | 1.73× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.0 | 269.6 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,247.6 | 720.8 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,379.4 | 796.9 | 1.73× faster |
| nvarray | 3 elements | 171.8 | 99.1 | 1.73× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 482.9 | 278.0 | 1.74× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,254.1 | 720.6 | 1.74× faster |
| Column-major output: add | 128 × 256, int64, transposed | 14,094.2 | 8,051.8 | 1.75× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,386.9 | 5,933.6 | 1.75× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 14,078.3 | 8,036.9 | 1.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 829.3 | 473.3 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,380.0 | 787.5 | 1.75× faster |
| where | 1,024 elements | 1,665.6 | 949.6 | 1.75× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 14,132.8 | 8,032.4 | 1.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,380.9 | 88,758.3 | 1.76× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 14,139.0 | 8,023.5 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.8 | 723.9 | 1.76× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 34,190.7 | 19,369.5 | 1.77× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,487.5 | 842.0 | 1.77× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,027.8 | 5,109.3 | 1.77× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 759.0 | 428.9 | 1.77× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.3 | 263.8 | 1.77× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 107,185.8 | 60,461.5 | 1.77× faster |
| add | 3 elements | 382.6 | 215.3 | 1.78× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,248.0 | 88,454.7 | 1.78× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,484.9 | 11,516.8 | 1.78× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,705.4 | 59,953.9 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.5 | 678.1 | 1.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,423.0 | 798.5 | 1.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.1 | 1,985.9 | 1.79× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,168.1 | 1,212.7 | 1.79× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,127.7 | 630.4 | 1.79× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,824.5 | 2,135.4 | 1.79× faster |
| sinh | 3 elements | 405.9 | 226.4 | 1.79× faster |
| not equal | 1,024 elements | 558.2 | 311.0 | 1.79× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,515.4 | 5,298.6 | 1.80× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 576.4 | 320.8 | 1.80× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,065.7 | 6,697.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,222.9 | 678.3 | 1.80× faster |
| integer add | 1,024 elements, int64 | 707.4 | 392.2 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 703.4 | 389.9 | 1.80× faster |
| empty | 3 elements | 166.9 | 92.5 | 1.80× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 605.4 | 334.2 | 1.81× faster |
| zeros | 3 elements | 168.8 | 93.1 | 1.81× faster |
| Array method: max | 1,024 elements | 714.3 | 393.2 | 1.82× faster |
| size | 1,024 elements | 217.9 | 119.9 | 1.82× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,686.3 | 11,380.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,233.3 | 678.3 | 1.82× faster |
| isclose | 128 × 128, strided float64, broadcast column | 69,125.6 | 37,951.9 | 1.82× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,537.0 | 20,604.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,632.9 | 1,992.1 | 1.82× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,903.1 | 55,276.8 | 1.83× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,760.5 | 7,528.1 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 688.3 | 376.1 | 1.83× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,803.7 | 7,535.3 | 1.83× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,740.8 | 7,477.3 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.2 | 677.2 | 1.84× faster |
| size | 3 elements | 219.2 | 119.2 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 560.0 | 304.1 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.8 | 724.0 | 1.84× faster |
| subtract | 3 elements | 379.9 | 206.0 | 1.84× faster |
| isinf | 1,024 elements | 611.3 | 331.3 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,340.7 | 726.3 | 1.85× faster |
| random.rand | 1,024 elements | 6,262.6 | 3,389.8 | 1.85× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,589.4 | 12,762.4 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,819.5 | 7,473.2 | 1.85× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,872.2 | 6,408.2 | 1.85× faster |
| isclose | 128 × 128, strided int64, broadcast column | 74,232.2 | 39,999.0 | 1.86× faster |
| expm1 | 3 elements | 383.1 | 206.4 | 1.86× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 415.6 | 223.9 | 1.86× faster |
| Arguments: empty like shape | 8 × 3, float64 | 379.6 | 203.6 | 1.86× faster |
| multiply | 3 elements | 380.9 | 204.0 | 1.87× faster |
| allclose | 128 × 128, strided float64, broadcast column | 71,540.8 | 38,308.3 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,241.0 | 1,734.2 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,045.2 | 5,366.1 | 1.87× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,323.3 | 5,510.1 | 1.87× faster |
| arcsinh | 3 elements | 430.9 | 229.9 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 255.5 | 136.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,664.4 | 1,950.2 | 1.88× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 685.8 | 364.9 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 974.7 | 518.5 | 1.88× faster |
| log10 | 3 elements | 391.2 | 207.9 | 1.88× faster |
| arcsin | 3 elements | 383.1 | 203.5 | 1.88× faster |
| negative | 1,024 elements | 577.4 | 306.6 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,671.1 | 1,948.3 | 1.88× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 543.5 | 288.1 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,895.9 | 1,534.4 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.5 | 684.3 | 1.89× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 430,855.2 | 227,300.8 | 1.90× faster |
| arctan2 | 3 elements | 416.9 | 219.8 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,888.2 | 1,522.1 | 1.90× faster |
| frombuffer.writable | 3 elements | 247.5 | 130.4 | 1.90× faster |
| integer operator.negative | 1,024 elements, int64 | 613.1 | 322.6 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,166.2 | 613.3 | 1.90× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,427.5 | 750.0 | 1.90× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,777.7 | 1,457.1 | 1.91× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,208.0 | 1,156.8 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.7 | 685.2 | 1.91× faster |
| empty | 1,024 elements | 217.9 | 114.0 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.2 | 682.5 | 1.91× faster |
| Arguments: tobytes order | 512 × 3, float64 | 902.0 | 471.2 | 1.91× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,582.5 | 1,869.9 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.7 | 682.5 | 1.92× faster |
| log2 | 3 elements | 384.8 | 200.8 | 1.92× faster |
| Column-major output: add | 16 × 8, int64, transposed | 509.6 | 265.9 | 1.92× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 22,074.2 | 11,517.8 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,845.4 | 2,005.3 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.1 | 1,692.3 | 1.92× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 577.6 | 300.2 | 1.92× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,121.8 | 13,055.4 | 1.92× faster |
| log | 3 elements | 382.2 | 198.1 | 1.93× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 636.0 | 329.0 | 1.93× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,260.4 | 13,062.5 | 1.93× faster |
| trunc | 1,024 elements | 693.3 | 358.4 | 1.93× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 632.2 | 326.6 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,288.5 | 1,178.5 | 1.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,744.9 | 1,927.2 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,862.3 | 1,985.4 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,894.9 | 2,002.1 | 1.95× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,704.7 | 5,496.2 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 550.8 | 282.6 | 1.95× faster |
| concatenate | 1,024 elements | 1,119.6 | 574.2 | 1.95× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 597.3 | 306.1 | 1.95× faster |
| signbit | 1,024 elements | 564.1 | 288.9 | 1.95× faster |
| nvarray | 1,024 elements | 326.7 | 166.8 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,895.2 | 1,985.9 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,602.4 | 816.2 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,136.6 | 578.6 | 1.96× faster |
| sin out | 8 elements | 440.4 | 223.9 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,053.8 | 534.6 | 1.97× faster |
| log1p | 3 elements | 406.8 | 206.2 | 1.97× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,445.2 | 5,287.5 | 1.98× faster |
| equal | 1,024 elements | 566.9 | 286.7 | 1.98× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 665.3 | 336.4 | 1.98× faster |
| Arguments: empty like shape | 512 × 3, float64 | 422.8 | 213.6 | 1.98× faster |
| Column-major output: less | 16 × 8, float64, transposed | 556.2 | 279.9 | 1.99× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 573.4 | 288.4 | 1.99× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 506.4 | 254.5 | 1.99× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 468,572.7 | 235,192.0 | 1.99× faster |
| less equal | 1,024 elements | 566.1 | 283.1 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 296.7 | 148.0 | 2.00× faster |
| arctan | 3 elements | 399.7 | 199.3 | 2.01× faster |
| exp | 3 elements | 399.4 | 199.1 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,399.1 | 697.4 | 2.01× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 441.9 | 220.2 | 2.01× faster |
| cumprod | 1,024 elements | 5,205.9 | 2,593.7 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 946.5 | 470.4 | 2.01× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,336.5 | 1,161.0 | 2.01× faster |
| greater | 1,024 elements | 570.7 | 283.1 | 2.02× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,204.1 | 8,524.2 | 2.02× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 567.7 | 280.8 | 2.02× faster |
| 3D vector addition | pre-existing rows | 412.7 | 204.0 | 2.02× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 550.3 | 270.5 | 2.03× faster |
| ndim | 3 elements | 179.7 | 88.2 | 2.04× faster |
| ndim | 1,024 elements | 179.7 | 88.1 | 2.04× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,509.8 | 1,720.1 | 2.04× faster |
| frombuffer | 3 elements | 257.9 | 126.3 | 2.04× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,135.9 | 10,825.0 | 2.04× faster |
| 2D vector addition | pre-existing rows | 415.5 | 203.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,068.6 | 1,498.6 | 2.05× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 540.5 | 263.6 | 2.05× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,239.1 | 4,989.0 | 2.05× faster |
| abs | 1,024 elements | 612.5 | 298.3 | 2.05× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 582.2 | 283.5 | 2.05× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,498.6 | 1,703.0 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,170.5 | 569.3 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 757.0 | 367.5 | 2.06× faster |
| absolute | 1,024 elements | 615.2 | 298.5 | 2.06× faster |
| column stack | 1,024 elements | 2,790.9 | 1,353.4 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,079.8 | 1,492.6 | 2.06× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 20,336.4 | 9,847.6 | 2.07× faster |
| fmin | 1,024 elements | 765.4 | 370.4 | 2.07× faster |
| tan | 3 elements | 350.5 | 169.1 | 2.07× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,347.7 | 18,016.9 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,087.9 | 1,488.4 | 2.07× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 497.6 | 239.8 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,641.8 | 791.1 | 2.08× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,563.6 | 18,083.4 | 2.08× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,300.2 | 9,763.2 | 2.08× faster |
| less | 1,024 elements | 591.1 | 284.0 | 2.08× faster |
| greater equal | 1,024 elements | 600.0 | 288.0 | 2.08× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,130.7 | 14,933.6 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,038.3 | 497.7 | 2.09× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 454.8 | 217.9 | 2.09× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 570.3 | 272.7 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 770.6 | 368.1 | 2.09× faster |
| frombuffer | 1,024 elements | 257.5 | 122.9 | 2.10× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.1 | 200.5 | 2.10× faster |
| floor divide | 1,024 elements | 9,050.4 | 4,317.9 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,344.4 | 640.6 | 2.10× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 663.5 | 316.0 | 2.10× faster |
| Arguments: interp period | 512 elements | 16,535.9 | 7,869.3 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,928.8 | 1,393.3 | 2.10× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 447.1 | 212.6 | 2.10× faster |
| 3D vector subtraction | pre-existing rows | 409.4 | 194.6 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 787.8 | 373.9 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,147.3 | 1,492.8 | 2.11× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 609.9 | 288.7 | 2.11× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,907.5 | 1,847.4 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,327.6 | 1,573.1 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,236.2 | 584.1 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,358.3 | 641.7 | 2.12× faster |
| Column-major output: square | 16 × 8, float64, transposed | 592.3 | 279.8 | 2.12× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 556.2 | 262.6 | 2.12× faster |
| 3D vector component-wise multiplication | pre-existing rows | 407.7 | 191.9 | 2.12× faster |
| Array method: flatten | 3 elements | 246.9 | 116.1 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,023.5 | 480.1 | 2.13× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,007.1 | 472.3 | 2.13× faster |
| 2D vector subtraction | pre-existing rows | 412.5 | 193.4 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,007.7 | 472.2 | 2.13× faster |
| 2D vector component-wise multiplication | pre-existing rows | 408.5 | 191.4 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,414.7 | 662.7 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,025.1 | 479.8 | 2.14× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 555.5 | 260.0 | 2.14× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,391.3 | 650.5 | 2.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,114.0 | 987.0 | 2.14× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,903.9 | 13,027.1 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,017.3 | 474.9 | 2.14× faster |
| power | 3 elements | 430.1 | 200.6 | 2.14× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 479.5 | 223.6 | 2.14× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 627.7 | 292.2 | 2.15× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,833.8 | 7,368.8 | 2.15× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,797.3 | 836.3 | 2.15× faster |
| pow | 3 elements | 436.4 | 203.0 | 2.15× faster |
| multiply | 1,024 elements | 758.5 | 351.9 | 2.16× faster |
| Array method: copy | 3 elements | 241.3 | 111.8 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.0 | 216.8 | 2.16× faster |
| sin | 3 elements | 353.0 | 163.4 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,978.1 | 1,375.1 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,038.6 | 479.2 | 2.17× faster |
| cos | 3 elements | 354.8 | 163.4 | 2.17× faster |
| integer remainder | 3 elements, int64 | 407.0 | 187.3 | 2.17× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,275.7 | 9,789.2 | 2.17× faster |
| integer mod | 3 elements, int64 | 407.4 | 187.2 | 2.18× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 622.2 | 285.9 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,033.1 | 474.7 | 2.18× faster |
| empty like | 3 elements | 312.2 | 143.3 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 579.1 | 265.8 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.5 | 550.5 | 2.18× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 703.8 | 322.4 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,322.8 | 1,979.6 | 2.18× faster |
| rint | 1,024 elements | 673.5 | 308.4 | 2.18× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 473.8 | 216.8 | 2.19× faster |
| Output reuse: greater equal | 512 × 3, float64 | 769.7 | 351.9 | 2.19× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,400.7 | 639.5 | 2.19× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 942.0 | 429.5 | 2.19× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,994.1 | 5,007.8 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.5 | 207.4 | 2.20× faster |
| interp.periodic | 1,024 elements | 38,959.7 | 17,718.5 | 2.20× faster |
| arccos | 3 elements | 350.4 | 159.2 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,256.8 | 1,929.9 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,472.6 | 1,572.5 | 2.21× faster |
| Array method: copy | 1,024 elements | 403.0 | 182.4 | 2.21× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,704.5 | 2,129.2 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,144.3 | 517.6 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,278.0 | 1,934.6 | 2.21× faster |
| Array method: astype | 3 elements | 310.0 | 140.0 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 399.4 | 180.3 | 2.22× faster |
| operator.divmod | 3 elements | 966.1 | 436.1 | 2.22× faster |
| integer divmod | 3 elements, int64 | 921.5 | 413.6 | 2.23× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 584.0 | 262.1 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,119.3 | 1,398.9 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,113.6 | 1,395.6 | 2.23× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 577.4 | 258.4 | 2.23× faster |
| Output reuse: greater | 512 × 3, float64 | 791.5 | 354.2 | 2.23× faster |
| searchsorted | 1,024 elements | 13,750.3 | 6,146.2 | 2.24× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,023.3 | 457.4 | 2.24× faster |
| where(condition): 1d | 8 elements | 373.7 | 166.5 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,212.2 | 539.4 | 2.25× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,562.6 | 14,036.4 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,031.7 | 458.1 | 2.25× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 580.0 | 257.5 | 2.25× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 562.9 | 249.5 | 2.26× faster |
| square | 1,024 elements | 680.8 | 301.2 | 2.26× faster |
| random.uniform | 1,024 elements | 7,944.4 | 3,513.4 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,033.1 | 456.0 | 2.27× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 506.2 | 223.3 | 2.27× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 504.1 | 221.8 | 2.27× faster |
| fmin.different | 1,024 elements | 732.0 | 322.0 | 2.27× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 582.7 | 256.3 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 680.1 | 298.9 | 2.28× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 633.8 | 278.3 | 2.28× faster |
| integer less equal | 1,024 elements, int64 | 681.0 | 298.9 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,069.9 | 469.1 | 2.28× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,342.0 | 3,218.9 | 2.28× faster |
| integer minimum | 1,024 elements, int64 | 796.2 | 348.6 | 2.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 949.2 | 415.5 | 2.28× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 651.7 | 284.9 | 2.29× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,589.1 | 13,768.9 | 2.29× faster |
| Arguments: fromiter count | 8 Python integers | 673.6 | 293.2 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.1 | 481.3 | 2.30× faster |
| fromiter | 3 elements | 550.3 | 239.0 | 2.30× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 576.4 | 250.2 | 2.30× faster |
| reshape | 1,024 elements | 642.8 | 278.6 | 2.31× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 547.3 | 237.2 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 867.8 | 375.8 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,112.2 | 481.4 | 2.31× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 390.1 | 168.7 | 2.31× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,278.5 | 4,010.5 | 2.31× faster |
| Output reuse: square | 512 × 3, float64 | 699.7 | 302.1 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,117.0 | 482.1 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,107.6 | 477.9 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,107.5 | 477.8 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,910.0 | 1,685.3 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,613.8 | 1,986.0 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,072.5 | 461.6 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,607.6 | 1,982.8 | 2.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 837.1 | 359.7 | 2.33× faster |
| signbit | 3 elements | 375.0 | 161.1 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,134.8 | 486.6 | 2.33× faster |
| Array method: flatten | 1,024 elements | 423.2 | 181.4 | 2.33× faster |
| integer less | 1,024 elements, int64 | 697.8 | 298.8 | 2.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 494.5 | 211.6 | 2.34× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,960.0 | 1,693.5 | 2.34× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 620.0 | 265.1 | 2.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,113.4 | 475.9 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.7 | 480.9 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,133.7 | 484.2 | 2.34× faster |
| argmax | 1,024 elements | 1,190.2 | 508.0 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,073.4 | 458.0 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,139.4 | 485.7 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 809.4 | 345.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,610.4 | 1,961.4 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 810.1 | 344.6 | 2.35× faster |
| Arguments: bincount weights | 8 elements | 490.2 | 208.4 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.2 | 1,957.5 | 2.35× faster |
| atleast 1d | 3 elements | 244.3 | 103.7 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,963.0 | 1,681.5 | 2.36× faster |
| isfinite | 3 elements | 386.9 | 164.1 | 2.36× faster |
| integer abs | 1,024 elements, int64 | 610.5 | 258.9 | 2.36× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,940.2 | 3,790.7 | 2.36× faster |
| rint | 3 elements | 367.8 | 155.9 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,051.5 | 1,717.0 | 2.36× faster |
| atleast 1d | 1,024 elements | 245.7 | 104.0 | 2.36× faster |
| array | 3 elements | 318.7 | 134.8 | 2.36× faster |
| floor | 3 elements | 350.0 | 147.7 | 2.37× faster |
| Arguments: astype dtype | 8 × 3, float64 | 335.7 | 141.6 | 2.37× faster |
| integer greater equal | 1,024 elements, int64 | 705.9 | 297.6 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.5 | 475.6 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 574.2 | 241.8 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 583.5 | 245.6 | 2.38× faster |
| isnan | 3 elements | 386.7 | 162.7 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,191.5 | 7,652.0 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,024.5 | 1,690.5 | 2.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 342.9 | 144.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,009.5 | 7,958.0 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,590.8 | 1,082.1 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 417.1 | 174.2 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,152.0 | 7,994.5 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,679.4 | 1,952.9 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,177.7 | 491.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,859.0 | 3,688.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,967.7 | 1,233.9 | 2.41× faster |
| fmax | 1,024 elements | 913.5 | 379.8 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,109.0 | 7,522.5 | 2.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 709.0 | 294.2 | 2.41× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 19,305.1 | 7,996.1 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 971.1 | 402.2 | 2.41× faster |
| isnan | 1,024 elements | 586.4 | 242.8 | 2.42× faster |
| hypot | 3 elements | 390.0 | 161.4 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 628.4 | 259.6 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,137.0 | 7,488.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,095.1 | 451.7 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,096.0 | 452.0 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 571.8 | 234.9 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,765.5 | 1,957.4 | 2.43× faster |
| isinf | 3 elements | 387.4 | 159.1 | 2.43× faster |
| squared distance | 1,024 elements | 1,736.2 | 712.6 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 572.6 | 234.7 | 2.44× faster |
| Output reuse: invert | 512 × 3, int64 | 645.4 | 264.5 | 2.44× faster |
| degrees | 3 elements | 339.5 | 139.1 | 2.44× faster |
| integer operator.greater equal | 1,024 elements, int64 | 709.7 | 290.7 | 2.44× faster |
| integer operator.greater | 1,024 elements, int64 | 710.5 | 290.8 | 2.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,810.8 | 740.8 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 736.7 | 301.2 | 2.45× faster |
| rad2deg | 3 elements | 340.1 | 139.0 | 2.45× faster |
| radians | 3 elements | 338.9 | 138.4 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,433.0 | 7,116.0 | 2.45× faster |
| Array protocol: unpickle | 3 int64 elements | 2,853.3 | 1,164.3 | 2.45× faster |
| ceil | 3 elements | 350.7 | 143.1 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,209.0 | 3,756.5 | 2.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.0 | 466.1 | 2.45× faster |
| shape | 3 elements | 205.4 | 83.7 | 2.45× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,611.2 | 1,877.0 | 2.46× faster |
| shape | 1,024 elements | 204.9 | 83.4 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 754.5 | 306.8 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,571.2 | 1,044.1 | 2.46× faster |
| isscalar | 1,024 elements | 684.2 | 277.8 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 561.9 | 228.1 | 2.46× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 632.9 | 256.9 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 754.9 | 306.4 | 2.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 760.4 | 308.5 | 2.46× faster |
| deg2rad | 3 elements | 340.4 | 138.1 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,534.0 | 7,110.5 | 2.47× faster |
| trunc | 3 elements | 382.1 | 154.9 | 2.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,489.7 | 603.5 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,045.4 | 423.5 | 2.47× faster |
| integer operator.less | 1,024 elements, int64 | 728.0 | 294.9 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.2 | 466.2 | 2.47× faster |
| Output reuse: add | 32,768 elements, packed float64 | 17,232.9 | 6,972.4 | 2.47× faster |
| concatenate | 3 elements | 650.9 | 263.3 | 2.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,141.9 | 461.8 | 2.47× faster |
| result type | 1,024 elements | 183.3 | 74.1 | 2.47× faster |
| Column-major output: add | 128 × 256, float64, transposed | 19,300.0 | 7,801.1 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 428.5 | 173.2 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,199.2 | 888.9 | 2.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,544.0 | 623.5 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,053.1 | 424.8 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,800.5 | 7,579.0 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,537.9 | 1,424.6 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,117.3 | 449.3 | 2.49× faster |
| result type | 3 elements | 183.4 | 73.7 | 2.49× faster |
| empty like | 1,024 elements | 365.4 | 146.8 | 2.49× faster |
| isscalar | 3 elements | 683.5 | 274.5 | 2.49× faster |
| where(condition): 2d | 8 × 2 | 664.9 | 266.8 | 2.49× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 516.3 | 207.1 | 2.49× faster |
| Output reuse: less | 512 × 3, float64 | 768.0 | 308.0 | 2.49× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 527.4 | 211.5 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 585.4 | 234.7 | 2.49× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 19,242.4 | 7,714.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 585.3 | 234.6 | 2.49× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,096.3 | 439.1 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,060.5 | 424.7 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,058.4 | 423.5 | 2.50× faster |
| integer equal | 1,024 elements, int64 | 601.5 | 240.5 | 2.50× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 837.1 | 334.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 744.4 | 297.3 | 2.50× faster |
| diagonal | 32 × 32 | 601.4 | 240.1 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,892.0 | 1,552.5 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 813.0 | 323.8 | 2.51× faster |
| transpose | 16 × 64 | 381.4 | 151.9 | 2.51× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,800.7 | 6,691.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,582.5 | 7,792.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,169.6 | 465.2 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,822.5 | 6,687.2 | 2.52× faster |
| frombuffer.offset | 3 elements | 485.5 | 192.8 | 2.52× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,392.7 | 552.6 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 815.1 | 323.4 | 2.52× faster |
| frombuffer.offset | 1,024 elements | 486.7 | 193.1 | 2.52× faster |
| reshape | 3 elements | 663.8 | 262.7 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,453.2 | 575.0 | 2.53× faster |
| sqrt out | 8 elements | 381.5 | 150.7 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,523.0 | 996.2 | 2.53× faster |
| transpose | 1 × 3 | 384.2 | 151.4 | 2.54× faster |
| diagonal | 1 × 3 | 609.7 | 240.2 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,159.3 | 456.6 | 2.54× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,491.4 | 8,857.4 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,740.5 | 7,770.0 | 2.54× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 401.7 | 157.9 | 2.54× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,556.9 | 4,542.1 | 2.54× faster |
| bitwise not | 3 elements | 338.7 | 133.0 | 2.55× faster |
| bitwise invert | 3 elements | 338.5 | 132.9 | 2.55× faster |
| invert | 3 elements | 339.4 | 133.2 | 2.55× faster |
| logical and | 1,024 elements | 1,624.4 | 637.4 | 2.55× faster |
| all | 1,024 elements | 2,221.1 | 871.3 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 742.0 | 290.7 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,030.8 | 1,186.1 | 2.56× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,723.8 | 8,882.4 | 2.56× faster |
| Output reuse: equal | 512 × 3, float64 | 782.7 | 305.9 | 2.56× faster |
| copysign | 3 elements | 415.3 | 162.3 | 2.56× faster |
| operator.floordiv | 3 elements | 424.1 | 165.6 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 814.2 | 317.8 | 2.56× faster |
| Output reuse: less equal | 512 × 3, float64 | 785.7 | 306.3 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,390.5 | 1,709.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,323.0 | 1,683.0 | 2.57× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,253.2 | 5,548.8 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,157.9 | 2,004.4 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 639.7 | 248.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,004.0 | 7,374.0 | 2.58× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 719.3 | 279.1 | 2.58× faster |
| 3D vector component-wise division | pre-existing rows | 399.0 | 154.7 | 2.58× faster |
| logical and | 3 elements | 388.5 | 150.6 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 806.8 | 312.5 | 2.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,526.7 | 6,400.4 | 2.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 577.8 | 223.7 | 2.58× faster |
| Arguments: tobytes order | 8 × 3, float64 | 365.7 | 141.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 747.1 | 289.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,191.3 | 2,007.9 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,981.5 | 6,953.0 | 2.59× faster |
| count nonzero | 16,384 values, packed bool | 1,035.2 | 399.5 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,189.1 | 2,001.4 | 2.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,220.7 | 2,011.9 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,191.9 | 459.3 | 2.60× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 812.1 | 312.8 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,161.5 | 1,984.8 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,184.2 | 455.1 | 2.60× faster |
| 2D vector component-wise division | pre-existing rows | 397.4 | 152.6 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,182.3 | 1,986.6 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,227.0 | 1,235.5 | 2.61× faster |
| squared length | 16,384 values, packed bool | 1,030.6 | 394.4 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,795.5 | 7,192.0 | 2.61× faster |
| integer negative | 3 elements, int64 | 349.4 | 133.4 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,673.5 | 1,401.2 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,407.5 | 2,061.5 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,683.0 | 6,740.5 | 2.62× faster |
| atleast 2d | 3 elements | 502.4 | 191.5 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,870.8 | 1,475.1 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,222.5 | 1,228.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,151.1 | 438.5 | 2.63× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 627.4 | 238.9 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,854.3 | 6,417.0 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,227.8 | 467.1 | 2.63× faster |
| flip | 1,024 elements | 412.4 | 156.8 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 915.1 | 347.8 | 2.63× faster |
| squeeze | 1 × 3 | 291.8 | 110.8 | 2.63× faster |
| copysign | 1,024 elements | 1,331.3 | 503.8 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,145.5 | 433.4 | 2.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.5 | 420.2 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,332.5 | 2,015.5 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,190.5 | 7,249.0 | 2.65× faster |
| matmul | 1,024 elements | 875.3 | 330.6 | 2.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,669.9 | 1,385.4 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,209.5 | 1,211.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,347.0 | 2,016.5 | 2.65× faster |
| Output reuse: add | 1,024 elements, packed float64 | 773.6 | 291.7 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,146.7 | 432.3 | 2.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 967.7 | 364.8 | 2.65× faster |
| atleast 2d | 1,024 elements | 506.4 | 190.8 | 2.65× faster |
| flip | 3 elements | 412.0 | 155.2 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,157.5 | 6,837.5 | 2.66× faster |
| fabs | 3 elements | 369.2 | 138.9 | 2.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,481.2 | 1,685.4 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,760.1 | 661.8 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,194.5 | 448.8 | 2.66× faster |
| integer not equal | 1,024 elements, int64 | 638.4 | 239.8 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,269.5 | 1,227.5 | 2.66× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 711.7 | 267.1 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,661.7 | 1,373.1 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,460.0 | 2,047.0 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 5,452.3 | 2,038.4 | 2.67× faster |
| fmin | 3 elements | 435.8 | 162.7 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 919.8 | 342.9 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 641.8 | 239.0 | 2.69× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 940.8 | 350.3 | 2.69× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 885.1 | 329.5 | 2.69× faster |
| bitwise or | 1,024 elements | 645.3 | 240.2 | 2.69× faster |
| nanmin | 1,024 elements, finite/NaN | 2,901.2 | 1,079.1 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,170.9 | 435.4 | 2.69× faster |
| count nonzero | 3 elements | 269.5 | 100.2 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,153.5 | 1,543.0 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 923.2 | 342.9 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.7 | 431.7 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.3 | 420.3 | 2.70× faster |
| Output reuse: sign | 512 × 3, float64 | 1,567.7 | 581.3 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,172.2 | 434.6 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 640.6 | 237.5 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,821.0 | 8,815.5 | 2.70× faster |
| Output reuse: radians | 8 × 3, float64 | 342.9 | 126.7 | 2.71× faster |
| bitwise xor | 1,024 elements | 643.4 | 237.5 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 941.5 | 347.4 | 2.71× faster |
| nanmax | 1,024 elements, finite/NaN | 2,955.0 | 1,089.9 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 933.6 | 344.2 | 2.71× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,076.9 | 396.6 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,759.6 | 648.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,151.8 | 423.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,337.0 | 9,313.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 929.0 | 341.3 | 2.72× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,691.0 | 621.0 | 2.72× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,436.3 | 527.4 | 2.72× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,350.2 | 13,708.8 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 941.7 | 345.5 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,338.0 | 9,651.0 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 965.0 | 353.5 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,252.0 | 9,614.5 | 2.73× faster |
| Output reuse: vecdot | 8 × 3, float64 | 783.5 | 286.7 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 928.5 | 339.1 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 943.6 | 344.4 | 2.74× faster |
| fliplr | 1,024 elements | 353.7 | 129.0 | 2.74× faster |
| in-place right shift | 1,024 elements | 1,368.5 | 499.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,405.0 | 2,335.0 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,871.1 | 1,410.5 | 2.74× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,591.8 | 944.0 | 2.75× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 897.2 | 326.6 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,099.0 | 1,492.0 | 2.75× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,000.5 | 364.1 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,619.5 | 2,045.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,769.5 | 8,283.5 | 2.75× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,001.1 | 1,454.8 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,139.8 | 414.4 | 2.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.6 | 124.1 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,313.7 | 1,565.5 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,876.5 | 1,406.2 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 946.2 | 343.1 | 2.76× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,107.8 | 2,939.4 | 2.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.8 | 137.9 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,125.0 | 1,492.1 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,371.0 | 1,217.0 | 2.77× faster |
| integer abs | 3 elements, int64 | 342.7 | 123.7 | 2.77× faster |
| integer absolute | 3 elements, int64 | 343.1 | 123.8 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,860.5 | 9,318.5 | 2.78× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 898.9 | 323.8 | 2.78× faster |
| sign | 3 elements | 353.4 | 127.3 | 2.78× faster |
| integer operator.equal | 1,024 elements, int64 | 646.4 | 232.8 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,146.8 | 1,493.1 | 2.78× faster |
| invert | 1,024 elements | 539.7 | 194.3 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,162.0 | 1,498.0 | 2.78× faster |
| dot | 1,024 elements | 653.3 | 234.9 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,225.8 | 440.3 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,579.0 | 1,643.2 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,361.0 | 8,741.5 | 2.79× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,717.3 | 8,147.6 | 2.79× faster |
| minimum | 1,024 elements | 723.1 | 259.3 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,186.8 | 1,501.1 | 2.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 733.0 | 262.8 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,626.0 | 9,180.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,206.3 | 432.1 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,781.9 | 995.7 | 2.79× faster |
| Array protocol: pickle | 3 int64 elements | 4,132.4 | 1,478.3 | 2.80× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,818.9 | 16,382.6 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 939.6 | 335.9 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,396.0 | 1,571.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,410.0 | 1,218.5 | 2.80× faster |
| maximum | 1,024 elements | 732.7 | 261.7 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,330.6 | 1,545.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.9 | 963.4 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,254.0 | 7,937.0 | 2.80× faster |
| integer true divide | 3 elements, int64 | 836.7 | 298.3 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,289.1 | 1,528.1 | 2.81× faster |
| integer divide | 3 elements, int64 | 834.5 | 297.3 | 2.81× faster |
| add | 1,024 elements | 729.3 | 259.4 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,204.3 | 1,494.1 | 2.81× faster |
| maximum | 3 elements | 396.5 | 140.7 | 2.82× faster |
| minimum | 3 elements | 395.3 | 140.2 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,191.0 | 1,485.9 | 2.82× faster |
| divide | 3 elements | 369.4 | 130.9 | 2.82× faster |
| Arguments: bincount weights | 512 elements | 1,013.2 | 358.9 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,032.5 | 9,218.0 | 2.82× faster |
| true divide | 3 elements | 369.3 | 130.7 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,648.5 | 8,717.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,449.0 | 2,280.0 | 2.83× faster |
| fmax | 3 elements | 589.6 | 208.4 | 2.83× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,016.9 | 712.4 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,399.0 | 2,259.5 | 2.83× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,320.7 | 13,155.4 | 2.84× faster |
| left shift | 1,024 elements | 688.5 | 242.6 | 2.84× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 22,391.2 | 7,889.7 | 2.84× faster |
| nonzero | 3 elements | 557.7 | 196.3 | 2.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 695.9 | 244.8 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,402.0 | 2,252.0 | 2.84× faster |
| integer positive | 3 elements, int64 | 345.2 | 121.4 | 2.84× faster |
| bincount | 3 elements | 410.1 | 144.2 | 2.84× faster |
| operator.xor | 1,024 elements | 687.0 | 241.3 | 2.85× faster |
| positive | 3 elements | 345.7 | 121.4 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 676.6 | 237.6 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,193.7 | 418.8 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,158.2 | 406.2 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,504.0 | 1,228.0 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 676.6 | 236.9 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,281.4 | 1,498.5 | 2.86× faster |
| arange | 3 elements | 353.9 | 123.8 | 2.86× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,513.4 | 13,122.6 | 2.86× faster |
| intp | scalar 1,024 | 311.6 | 109.0 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 934.2 | 326.5 | 2.86× faster |
| fliplr | 3 elements | 354.5 | 123.8 | 2.86× faster |
| interp.unordered | 3 elements | 929.5 | 324.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,385.0 | 1,181.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,252.5 | 1,481.5 | 2.87× faster |
| operator.matmul | 1,024 elements | 894.4 | 311.3 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,859.5 | 8,304.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,186.0 | 8,756.0 | 2.88× faster |
| right shift | 1,024 elements | 803.5 | 279.0 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,159.8 | 402.6 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 678.7 | 235.5 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 935.7 | 324.6 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 939.5 | 325.8 | 2.88× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,506.4 | 522.3 | 2.88× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,298.4 | 7,036.5 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,983.5 | 8,309.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 408.4 | 2.89× faster |
| hypot | 1,024 elements | 9,096.4 | 3,147.5 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,170.1 | 404.5 | 2.89× faster |
| arange | 1,024 elements | 681.1 | 235.2 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,244.5 | 2,847.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,049.0 | 8,298.5 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.9 | 413.9 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 940.3 | 323.9 | 2.90× faster |
| unravel index | 3 elements | 894.8 | 308.2 | 2.90× faster |
| sqrt | 3 elements | 335.4 | 115.5 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 946.1 | 325.5 | 2.91× faster |
| interp | 3 elements | 929.2 | 319.3 | 2.91× faster |
| Arguments: take clip | 512 × 3, float64 | 2,484.2 | 853.2 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,080.4 | 1,401.3 | 2.91× faster |
| logical xor | 1,024 elements | 1,620.7 | 556.4 | 2.91× faster |
| round.decimals | 3 elements | 2,459.1 | 844.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,061.0 | 1,736.5 | 2.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,771.9 | 1,292.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,954.5 | 1,696.5 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,089.9 | 1,399.9 | 2.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,972.0 | 1,358.0 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 688.3 | 235.1 | 2.93× faster |
| bitwise invert | 1,024 elements | 565.4 | 193.1 | 2.93× faster |
| integer operator.not equal | 1,024 elements, int64 | 683.8 | 233.0 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 373.9 | 127.4 | 2.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,149.5 | 4,478.5 | 2.94× faster |
| ones | 1,024 elements | 1,098.1 | 373.8 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,041.6 | 354.5 | 2.94× faster |
| bitwise not | 1,024 elements | 566.0 | 192.6 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 954.0 | 324.6 | 2.94× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,063.2 | 361.7 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,192.6 | 405.7 | 2.94× faster |
| around.decimals | 3 elements | 2,488.2 | 845.9 | 2.94× faster |
| inner | 1,024 elements | 851.1 | 289.3 | 2.94× faster |
| squared length | 128 values, packed bool | 245.5 | 83.4 | 2.94× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,451.0 | 5,241.7 | 2.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,704.0 | 6,005.4 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,978.5 | 1,349.5 | 2.95× faster |
| integer operator.invert | 3 elements, int64 | 361.5 | 122.6 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,749.7 | 6,018.7 | 2.95× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 733.7 | 248.7 | 2.95× faster |
| argmin | 1,024 elements | 1,193.0 | 404.1 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,054.7 | 357.1 | 2.95× faster |
| sign | 1,024 elements | 1,201.7 | 406.5 | 2.96× faster |
| diff | 1,024 elements | 2,565.3 | 867.0 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 352.7 | 119.1 | 2.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,001.0 | 2,699.5 | 2.96× faster |
| broadcast arrays | 3 elements | 1,051.1 | 354.6 | 2.96× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,175.5 | 396.0 | 2.97× faster |
| integer maximum | 3 elements, int64 | 387.9 | 130.6 | 2.97× faster |
| floor divide | 3 elements | 406.8 | 136.9 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,381.0 | 7,857.5 | 2.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,987.0 | 1,675.5 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,172.6 | 393.9 | 2.98× faster |
| integer minimum | 3 elements, int64 | 387.3 | 129.9 | 2.98× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,054.9 | 1,024.6 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,058.8 | 355.0 | 2.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.9 | 1,396.7 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,642.5 | 1,555.0 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,456.9 | 487.2 | 2.99× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,713.0 | 1,574.4 | 2.99× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 895.2 | 298.8 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,225.0 | 408.7 | 3.00× faster |
| bitwise and | 1,024 elements | 670.4 | 223.1 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,040.1 | 345.9 | 3.01× faster |
| 2D vector absolute value | pre-existing rows | 353.5 | 117.5 | 3.01× faster |
| around.decimals | 1,024 elements | 3,808.7 | 1,264.9 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,060.0 | 351.8 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,075.8 | 357.0 | 3.01× faster |
| ix  | 1,024 elements | 1,906.7 | 632.6 | 3.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,262.4 | 1,413.9 | 3.01× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,052.7 | 349.1 | 3.02× faster |
| integer positive | 1,024 elements, int64 | 587.8 | 194.7 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,825.3 | 935.7 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,192.8 | 394.8 | 3.02× faster |
| negative | 3 elements | 357.2 | 118.2 | 3.02× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,847.1 | 610.3 | 3.03× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,448.6 | 478.5 | 3.03× faster |
| ptp | 1,024 elements | 2,535.4 | 837.3 | 3.03× faster |
| broadcast arrays | 1,024 elements | 1,082.6 | 357.0 | 3.03× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.0 | 111.1 | 3.03× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,160.1 | 2,358.8 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,032.5 | 340.1 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,295.4 | 1,414.7 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,125.5 | 1,687.5 | 3.04× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,490.0 | 1,807.2 | 3.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,187.0 | 4,340.0 | 3.04× faster |
| Output reuse: sign | 8 × 3, float64 | 347.0 | 114.2 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,519.7 | 1,158.0 | 3.04× faster |
| logical xor | 3 elements | 385.8 | 126.9 | 3.04× faster |
| absolute | 3 elements | 355.0 | 116.7 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,552.5 | 1,496.0 | 3.04× faster |
| ix  | 3 elements | 1,866.2 | 613.0 | 3.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,101.9 | 361.8 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,086.1 | 356.6 | 3.05× faster |
| random.randint | 1,024 elements | 11,806.8 | 3,875.8 | 3.05× faster |
| logical not | 1,024 elements | 1,076.5 | 353.3 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,254.1 | 1,395.2 | 3.05× faster |
| distance | 1,024 elements | 2,313.3 | 756.9 | 3.06× faster |
| abs | 3 elements | 355.2 | 116.2 | 3.06× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,243.0 | 406.3 | 3.06× faster |
| round.decimals | 1,024 elements | 3,837.6 | 1,253.7 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,915.5 | 952.2 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,526.3 | 1,151.6 | 3.06× faster |
| in-place floor divide | 3 elements | 972.5 | 317.5 | 3.06× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,012.2 | 329.8 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,299.0 | 2,052.0 | 3.07× faster |
| operator.left shift | 1,024 elements | 720.9 | 234.5 | 3.07× faster |
| Array protocol: contains | 1,024 int64 elements | 1,769.9 | 575.6 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.1 | 1,158.4 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,037.2 | 337.2 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 622.0 | 202.2 | 3.08× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 479.3 | 155.8 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,188.7 | 386.2 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,052.4 | 341.8 | 3.08× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 481.9 | 156.3 | 3.08× faster |
| logical not | 3 elements | 347.5 | 112.7 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,607.0 | 2,142.0 | 3.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 772.9 | 250.2 | 3.09× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 712.7 | 230.7 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,576.1 | 1,156.7 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,979.5 | 1,284.5 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,971.0 | 1,281.5 | 3.10× faster |
| vecdot | 1,024 elements | 844.2 | 272.4 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,178.2 | 380.0 | 3.10× faster |
| operator.right shift | 1,024 elements | 840.6 | 271.0 | 3.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,594.6 | 4,381.7 | 3.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,800.0 | 4,762.7 | 3.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,585.3 | 1,151.9 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,289.3 | 1,374.0 | 3.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,873.5 | 1,239.0 | 3.13× faster |
| Output reuse: sqrt | 8 × 3, float64 | 317.4 | 101.5 | 3.13× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,062.0 | 339.6 | 3.13× faster |
| integer power | 3 elements, int64 | 379.2 | 121.2 | 3.13× faster |
| Output reuse: floor | 8 × 3, float64 | 329.5 | 105.2 | 3.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,143.1 | 1,003.3 | 3.13× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,861.1 | 7,616.3 | 3.13× faster |
| squared length | 1,024 elements | 728.1 | 232.4 | 3.13× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,124.4 | 358.8 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,048.6 | 334.4 | 3.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,177.5 | 375.5 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,959.0 | 1,580.5 | 3.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,124.6 | 358.4 | 3.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,906.0 | 1,242.5 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,035.5 | 964.2 | 3.15× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.8 | 102.2 | 3.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,944.7 | 935.1 | 3.15× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.4 | 104.6 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,866.5 | 1,545.0 | 3.15× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,391.7 | 8,378.5 | 3.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,813.5 | 1,210.5 | 3.15× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,097.6 | 348.1 | 3.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,316.8 | 417.5 | 3.15× faster |
| column stack | 3 elements | 1,783.6 | 564.4 | 3.16× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,668.0 | 1,160.5 | 3.16× faster |
| linspace: dtype=bool | 512 samples | 6,168.8 | 1,950.5 | 3.16× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 498.7 | 157.6 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,156.5 | 365.2 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,154.1 | 363.8 | 3.17× faster |
| integer operator.invert | 1,024 elements, int64 | 602.5 | 189.9 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,086.4 | 5,687.4 | 3.18× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,891.5 | 4,681.0 | 3.18× faster |
| bool | scalar 3 | 276.6 | 86.8 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 369.9 | 115.9 | 3.19× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 39,680.3 | 12,431.3 | 3.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,861.0 | 1,522.5 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,701.3 | 1,158.3 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,439.3 | 1,701.9 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,119.5 | 350.1 | 3.20× faster |
| integer operator.absolute | 3 elements, int64 | 365.8 | 114.3 | 3.20× faster |
| logical or | 3 elements | 397.5 | 124.2 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,132.1 | 353.7 | 3.20× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 719.1 | 224.5 | 3.20× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,620.8 | 818.2 | 3.20× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,555.0 | 4,856.0 | 3.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,168.2 | 5,670.2 | 3.20× faster |
| integer operator.positive | 3 elements, int64 | 364.7 | 113.7 | 3.21× faster |
| Output reuse: clip | 512 × 3, float64 | 2,620.3 | 816.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,141.4 | 978.2 | 3.21× faster |
| 2D vector unary plus | pre-existing rows | 371.0 | 115.5 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,472.8 | 1,703.5 | 3.21× faster |
| sort | 3 elements, non-monotonic | 879.5 | 273.7 | 3.21× faster |
| random.rand | 3 elements | 558.2 | 173.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,228.1 | 381.5 | 3.22× faster |
| Output reuse: rint | 8 × 3, float64 | 316.9 | 98.2 | 3.23× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,863.8 | 2,433.6 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,154.3 | 357.2 | 3.23× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,316.0 | 407.2 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,167.7 | 1,287.8 | 3.24× faster |
| bool | scalar 1,024 | 304.4 | 94.0 | 3.24× faster |
| fmin.different | 3 elements | 405.9 | 125.3 | 3.24× faster |
| integer operator.positive | 1,024 elements, int64 | 613.8 | 189.4 | 3.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,630.0 | 1,428.0 | 3.24× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.0 | 103.3 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,880.5 | 1,193.0 | 3.25× faster |
| integer not equal | 3 elements, int64 | 379.1 | 116.5 | 3.25× faster |
| isposinf | 1,024 elements | 2,362.0 | 724.9 | 3.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,099.0 | 950.8 | 3.26× faster |
| integer less equal | 3 elements, int64 | 376.2 | 115.4 | 3.26× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,052.3 | 628.8 | 3.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,503.9 | 460.7 | 3.26× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,232.8 | 1,296.1 | 3.27× faster |
| in-place power | 3 elements | 485.0 | 148.5 | 3.27× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,483.0 | 453.7 | 3.27× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,038.0 | 623.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,891.0 | 1,189.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,196.2 | 365.5 | 3.27× faster |
| vstack | 1,024 elements | 2,543.9 | 777.1 | 3.27× faster |
| integer equal | 3 elements, int64 | 380.1 | 116.1 | 3.27× faster |
| flatnonzero | 3 elements | 940.6 | 287.3 | 3.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.6 | 102.5 | 3.27× faster |
| Output reuse: invert | 8 × 3, int64 | 319.0 | 97.4 | 3.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,345.6 | 1,021.0 | 3.28× faster |
| integer operator.true divide | 3 elements, int64 | 877.9 | 267.8 | 3.28× faster |
| integer greater | 3 elements, int64 | 381.6 | 116.4 | 3.28× faster |
| integer pow | 3 elements, int64 | 395.7 | 120.7 | 3.28× faster |
| Array method: prod | 3 elements | 709.5 | 216.0 | 3.28× faster |
| integer greater equal | 3 elements, int64 | 381.7 | 116.2 | 3.28× faster |
| diag | 3 elements | 1,134.4 | 344.6 | 3.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 303.8 | 92.2 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,474.4 | 1,660.3 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,122.7 | 340.4 | 3.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,287.2 | 5,542.4 | 3.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,142.3 | 346.2 | 3.30× faster |
| Array method: sum | 1,024 elements | 755.9 | 228.9 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 681.9 | 206.3 | 3.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,855.8 | 561.0 | 3.31× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,704.5 | 1,119.5 | 3.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,624.4 | 1,396.7 | 3.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 305.9 | 92.2 | 3.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 658.3 | 198.1 | 3.32× faster |
| eye | 2 × 2 | 1,069.9 | 321.8 | 3.32× faster |
| Arguments: unique equal nan | 512 elements | 11,008.3 | 3,310.4 | 3.33× faster |
| isneginf | 1,024 elements | 1,921.5 | 576.7 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.2 | 355.1 | 3.33× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 918.1 | 275.5 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 977.3 | 293.2 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 539.3 | 161.6 | 3.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,551.5 | 4,654.5 | 3.34× faster |
| cumsum | 1,024 elements | 3,963.7 | 1,186.2 | 3.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,513.8 | 452.3 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,550.1 | 461.1 | 3.36× faster |
| bitwise xor | 3 elements | 379.1 | 112.7 | 3.36× faster |
| bitwise or | 3 elements | 378.2 | 112.4 | 3.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,135.6 | 337.4 | 3.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,626.6 | 7,613.3 | 3.37× faster |
| mod | 3 elements | 401.5 | 119.2 | 3.37× faster |
| Output reuse: abs | 8 × 3, float64 | 331.8 | 98.5 | 3.37× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,140.5 | 4,491.5 | 3.37× faster |
| linspace: dtype=int64 | 512 samples | 6,979.7 | 2,070.1 | 3.37× faster |
| Output reuse: negative | 8 × 3, float64 | 339.1 | 100.4 | 3.38× faster |
| remainder | 3 elements | 404.0 | 119.3 | 3.39× faster |
| linspace: dtype=float64 | 512 samples | 5,519.3 | 1,628.9 | 3.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,382.4 | 7,785.5 | 3.39× faster |
| bitwise and | 3 elements | 377.4 | 111.3 | 3.39× faster |
| less equal | 3 elements | 390.3 | 115.1 | 3.39× faster |
| diag | 32 elements | 1,502.4 | 443.0 | 3.39× faster |
| 3D vector negation | pre-existing rows | 376.0 | 110.8 | 3.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.1 | 1,061.8 | 3.39× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,618.0 | 1,064.8 | 3.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 298.1 | 87.7 | 3.40× faster |
| less | 3 elements | 390.3 | 114.7 | 3.40× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,986.2 | 17,610.5 | 3.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,806.3 | 530.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,857.5 | 1,130.0 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,087.9 | 318.5 | 3.42× faster |
| integer add | 3 elements, int64 | 376.3 | 110.1 | 3.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,960.4 | 865.4 | 3.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,070.7 | 7,618.0 | 3.42× faster |
| integer less | 3 elements, int64 | 399.7 | 116.7 | 3.43× faster |
| greater | 3 elements | 392.0 | 114.4 | 3.43× faster |
| Array protocol: iter | 1,024 int64 elements | 28,493.7 | 8,313.9 | 3.43× faster |
| Output reuse: positive | 8 × 3, float64 | 329.5 | 96.1 | 3.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,169.2 | 340.8 | 3.43× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 301.6 | 87.9 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,868.2 | 544.1 | 3.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 527.5 | 153.6 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,682.0 | 1,363.0 | 3.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 528.3 | 153.7 | 3.44× faster |
| 2D vector negation | pre-existing rows | 379.6 | 110.4 | 3.44× faster |
| integer multiply | 3 elements, int64 | 384.0 | 111.6 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,122.0 | 1,197.5 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,704.5 | 1,075.8 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,236.0 | 1,230.0 | 3.44× faster |
| not equal | 3 elements | 396.8 | 114.6 | 3.46× faster |
| equal | 3 elements | 402.8 | 116.3 | 3.46× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 30,962.9 | 8,936.7 | 3.46× faster |
| rollaxis | 16 × 64 | 624.1 | 179.4 | 3.48× faster |
| Array method: min | 3 elements | 537.8 | 154.3 | 3.49× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,962.0 | 8,021.5 | 3.49× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,936.2 | 5,424.8 | 3.49× faster |
| right shift | 3 elements | 375.1 | 107.1 | 3.50× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 76,256.2 | 21,750.4 | 3.51× faster |
| Array method: max | 3 elements | 547.0 | 155.9 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,529.0 | 1,289.5 | 3.51× faster |
| linalg.norm | 1,024 elements | 1,121.8 | 319.3 | 3.51× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,927.2 | 547.4 | 3.52× faster |
| cross | 1,024 × 3 | 22,736.5 | 6,455.3 | 3.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,545.5 | 1,290.5 | 3.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,529.5 | 1,285.5 | 3.52× faster |
| in-place left shift | 1,024 elements | 1,219.5 | 346.0 | 3.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,695.5 | 1,331.5 | 3.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.5 | 1,073.6 | 3.53× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 307.9 | 87.0 | 3.54× faster |
| full | 1,024 elements | 1,076.2 | 303.7 | 3.54× faster |
| Output reuse: fabs | 8 × 3, float64 | 342.5 | 96.6 | 3.55× faster |
| copy | 3 elements | 496.3 | 139.9 | 3.55× faster |
| Array method: prod | 1,024 elements | 1,786.8 | 503.6 | 3.55× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 310.5 | 87.5 | 3.55× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,063.0 | 21,690.4 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,465.3 | 5,477.0 | 3.55× faster |
| stack | 1,024 elements | 2,551.9 | 716.6 | 3.56× faster |
| trace | 32 × 32 | 1,039.6 | 291.8 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,603.0 | 1,291.5 | 3.56× faster |
| greater equal | 3 elements | 407.2 | 114.1 | 3.57× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,405.0 | 393.0 | 3.58× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,562.9 | 1,554.5 | 3.58× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,548.3 | 710.3 | 3.59× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,021.3 | 284.2 | 3.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,934.0 | 1,369.5 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,717.0 | 3,529.0 | 3.60× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,215.3 | 337.2 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,733.0 | 3,253.5 | 3.61× faster |
| array equiv | 1,024 elements | 2,157.7 | 598.3 | 3.61× faster |
| array equal | 1,024 elements | 1,842.7 | 510.5 | 3.61× faster |
| left shift | 3 elements | 383.0 | 106.1 | 3.61× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,402.5 | 388.5 | 3.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,414.8 | 1,499.6 | 3.61× faster |
| hstack | 1,024 elements | 1,903.5 | 527.1 | 3.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,326.0 | 1,751.0 | 3.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,436.0 | 1,501.9 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,412.8 | 1,219.0 | 3.62× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,806.5 | 12,369.1 | 3.62× faster |
| eye | 32 × 32 | 1,533.3 | 423.2 | 3.62× faster |
| integer subtract | 3 elements, int64 | 389.4 | 107.4 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,987.0 | 3,577.5 | 3.63× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 833.6 | 229.5 | 3.63× faster |
| Arguments: take clip | 8 × 3, float64 | 1,010.7 | 278.1 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,263.5 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,059.0 | 1,389.0 | 3.64× faster |
| rollaxis | 1 × 3 | 627.7 | 172.2 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,453.8 | 1,495.3 | 3.65× faster |
| in-place power | 1,024 elements | 870.0 | 238.5 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,439.8 | 1,490.8 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,094.5 | 1,392.5 | 3.66× faster |
| Output reuse: round | 512 × 3, float64 | 1,370.2 | 374.5 | 3.66× faster |
| int64 | scalar 3 | 303.8 | 83.0 | 3.66× faster |
| full like | 1,024 elements | 1,265.9 | 345.8 | 3.66× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,146.7 | 858.7 | 3.66× faster |
| ones like | 1,024 elements | 1,522.6 | 415.5 | 3.66× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,195.5 | 8,227.8 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,955.0 | 1,350.0 | 3.67× faster |
| int64 | scalar 1,024 | 303.8 | 82.6 | 3.68× faster |
| intp | scalar 3 | 304.0 | 82.6 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,790.5 | 3,201.5 | 3.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,678.5 | 1,270.0 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,831.5 | 1,040.0 | 3.68× faster |
| count nonzero | 128 values, packed bool | 245.6 | 66.6 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,961.5 | 3,514.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,868.0 | 1,319.0 | 3.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,063.7 | 288.2 | 3.69× faster |
| linspace: endpoint=False | 512 samples | 4,651.1 | 1,259.8 | 3.69× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,879.4 | 2,134.1 | 3.69× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,348.1 | 364.8 | 3.70× faster |
| integer operator.equal | 3 elements, int64 | 405.8 | 109.3 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,960.0 | 3,487.5 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,238.5 | 3,291.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,630.5 | 1,245.0 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,185.0 | 318.6 | 3.72× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,860.0 | 16,893.9 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,980.0 | 3,218.0 | 3.72× faster |
| integer operator.not equal | 3 elements, int64 | 404.0 | 108.4 | 3.73× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,497.5 | 401.5 | 3.73× faster |
| diff | 3 elements | 1,925.5 | 516.1 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,019.5 | 3,220.5 | 3.73× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,355.0 | 362.6 | 3.74× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,317.6 | 16,673.4 | 3.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,587.5 | 1,224.5 | 3.75× faster |
| linspace: retstep=True | 512 samples | 5,149.3 | 1,372.5 | 3.75× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,797.7 | 9,241.2 | 3.77× faster |
| integer operator.greater | 3 elements, int64 | 408.2 | 108.4 | 3.77× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,391.6 | 369.5 | 3.77× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,211.5 | 321.5 | 3.77× faster |
| copy | 1,024 elements | 808.5 | 214.5 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,387.4 | 1,162.5 | 3.77× faster |
| integer operator.greater equal | 3 elements, int64 | 409.7 | 108.4 | 3.78× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,148.4 | 568.2 | 3.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,404.4 | 1,163.7 | 3.78× faster |
| argwhere | 1,024 elements | 5,171.1 | 1,366.2 | 3.79× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,232.8 | 851.9 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,416.4 | 1,163.1 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,174.3 | 309.2 | 3.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,325.1 | 1,401.6 | 3.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,922.0 | 1,293.5 | 3.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,725.5 | 978.5 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,572.5 | 5,139.2 | 3.81× faster |
| integer operator.less equal | 3 elements, int64 | 416.8 | 109.4 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,419.1 | 1,159.7 | 3.81× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,925.0 | 1,554.0 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,434.1 | 1,162.2 | 3.82× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,245.4 | 325.6 | 3.82× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,056.7 | 275.6 | 3.83× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,316.5 | 343.0 | 3.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,448.7 | 1,157.7 | 3.84× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 750.5 | 195.2 | 3.84× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,077.7 | 279.8 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,526.0 | 1,691.5 | 3.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,405.5 | 1,400.3 | 3.86× faster |
| trace | 1 × 3 | 1,048.2 | 271.2 | 3.87× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,520.0 | 393.0 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,143.5 | 2,873.0 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,033.5 | 3,101.5 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,321.5 | 2,912.0 | 3.89× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 20,142.4 | 5,180.1 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,256.5 | 2,894.0 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,212.5 | 3,127.5 | 3.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,228.0 | 314.2 | 3.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,926.3 | 492.1 | 3.91× faster |
| integer operator.less | 3 elements, int64 | 426.7 | 109.0 | 3.91× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,772.9 | 1,474.4 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,934.1 | 493.9 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 817.5 | 208.3 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,928.5 | 3,548.0 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,437.0 | 3,167.5 | 3.93× faster |
| Output reuse: fmin | 8 × 3, float64 | 616.9 | 157.0 | 3.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.1 | 322.9 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,711.5 | 3,488.5 | 3.93× faster |
| 2D vector addition | indexed row, tuple as right operand | 837.2 | 212.9 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,766.5 | 3,497.5 | 3.94× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,528.1 | 641.3 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,446.0 | 3,153.0 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 814.8 | 206.2 | 3.95× faster |
| amin | 1,024 elements | 1,515.9 | 383.6 | 3.95× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,291.5 | 326.5 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,591.5 | 2,929.0 | 3.96× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 42,872.0 | 10,815.3 | 3.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,830.0 | 1,218.4 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 813.1 | 205.1 | 3.96× faster |
| operator.xor | 3 elements | 407.5 | 102.6 | 3.97× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,228.9 | 1,313.2 | 3.98× faster |
| Output reuse: argmin | 8 × 3, float64 | 858.4 | 215.5 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,217.0 | 2,814.0 | 3.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,859.2 | 1,217.7 | 3.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,821.5 | 3,461.5 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,112.0 | 1,280.0 | 3.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,579.0 | 1,647.0 | 3.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,639.0 | 1,411.5 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,354.0 | 3,082.5 | 4.01× faster |
| Output reuse: fmax | 8 × 3, float64 | 606.9 | 151.4 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,595.1 | 1,394.6 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 826.6 | 206.0 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.9 | 302.7 | 4.02× faster |
| operator.right shift | 3 elements | 406.6 | 101.2 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,662.0 | 2,902.5 | 4.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.5 | 1,232.0 | 4.02× faster |
| integer operator.bitwise or | 3 elements, int64 | 406.2 | 101.0 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,192.0 | 1,288.0 | 4.03× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,486.6 | 12,012.3 | 4.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,879.8 | 960.7 | 4.04× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,216.6 | 300.9 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 834.7 | 206.4 | 4.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,068.0 | 1,249.0 | 4.06× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,926.6 | 474.8 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 835.4 | 205.8 | 4.06× faster |
| squared length | 128 values, stepped bool | 280.2 | 69.0 | 4.06× faster |
| Array method: any | 3 elements | 1,268.4 | 312.1 | 4.06× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,201.9 | 541.5 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,238.8 | 304.6 | 4.07× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,289.5 | 808.5 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,430.0 | 1,579.0 | 4.07× faster |
| vstack | 3 elements | 1,960.8 | 481.4 | 4.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,706.5 | 5,321.0 | 4.08× faster |
| outer | 1,024 elements | 12,401.2 | 3,031.1 | 4.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,143.0 | 1,255.5 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,258.0 | 307.1 | 4.10× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,273.0 | 310.4 | 4.10× faster |
| array equiv | 3 elements | 1,662.1 | 403.8 | 4.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,626.6 | 880.7 | 4.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 868.7 | 210.8 | 4.12× faster |
| integer operator.subtract | 3 elements, int64 | 404.6 | 98.1 | 4.12× faster |
| integer operator.add | 3 elements, int64 | 413.3 | 100.2 | 4.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,634.4 | 880.8 | 4.13× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 825.4 | 200.0 | 4.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,189.8 | 772.9 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 925.8 | 224.1 | 4.13× faster |
| degrees | 1,024 elements | 1,743.8 | 421.9 | 4.13× faster |
| rad2deg | 1,024 elements | 1,746.0 | 422.2 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 932.3 | 225.3 | 4.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,323.0 | 1,044.0 | 4.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 953.2 | 229.6 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 871.9 | 210.0 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,173.0 | 3,170.5 | 4.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,236.2 | 297.5 | 4.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,893.7 | 696.2 | 4.16× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,557.0 | 374.5 | 4.16× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 956.0 | 229.8 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 865.8 | 208.1 | 4.16× faster |
| Arguments: fromiter count | 512 Python integers | 10,351.0 | 2,486.4 | 4.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 425.1 | 102.1 | 4.16× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,404.3 | 817.3 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,027.5 | 1,206.0 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 859.4 | 206.1 | 4.17× faster |
| clip | 1,024 elements | 2,370.9 | 568.5 | 4.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,147.5 | 1,474.0 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 863.8 | 207.1 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 865.2 | 207.4 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,478.0 | 594.0 | 4.17× faster |
| Arguments: searchsorted right | 8 elements | 935.4 | 224.1 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 871.7 | 208.7 | 4.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,184.5 | 1,480.5 | 4.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 893.5 | 213.7 | 4.18× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 523.9 | 124.9 | 4.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,729.0 | 5,180.0 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.9 | 287.2 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,171.1 | 279.0 | 4.20× faster |
| integer operator.multiply | 3 elements, int64 | 414.8 | 98.8 | 4.20× faster |
| operator.left shift | 3 elements | 414.9 | 98.8 | 4.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,604.0 | 857.9 | 4.20× faster |
| Array protocol: iter | 3 int64 elements | 579.8 | 137.9 | 4.20× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 632,057.5 | 150,320.7 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,542.7 | 1,554.8 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,100.5 | 5,014.0 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,695.5 | 5,155.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 939.8 | 223.2 | 4.21× faster |
| Output reuse: sum | 512 × 3, float64 | 9,028.2 | 2,140.7 | 4.22× faster |
| logical or | 1,024 elements | 1,632.2 | 387.0 | 4.22× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,751.5 | 6,330.2 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,831.5 | 5,165.0 | 4.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,954.7 | 698.8 | 4.23× faster |
| array equal | 3 elements | 1,396.2 | 330.2 | 4.23× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,427.5 | 574.0 | 4.23× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,598.0 | 614.0 | 4.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,685.0 | 870.6 | 4.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,223.5 | 1,232.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,762.5 | 1,829.0 | 4.24× faster |
| linalg.det | 32 × 32 | 9,618.7 | 2,264.9 | 4.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,397.0 | 2,914.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,497.5 | 587.0 | 4.25× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,422.1 | 334.2 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,498.0 | 587.0 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,339.5 | 3,133.5 | 4.26× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,348.5 | 551.2 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,157.9 | 271.4 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,225.4 | 6,379.3 | 4.27× faster |
| determinant | 32 × 32 | 9,655.2 | 2,259.2 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,546.5 | 595.0 | 4.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,248.1 | 1,226.1 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,845.0 | 5,333.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,616.0 | 610.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,492.5 | 581.5 | 4.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,180.3 | 508.4 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,471.5 | 3,140.5 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,458.0 | 573.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,167.7 | 271.9 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,590.5 | 603.0 | 4.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,169.0 | 272.1 | 4.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,128.5 | 495.1 | 4.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,385.5 | 3,111.5 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.2 | 284.3 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,455.0 | 570.5 | 4.30× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 7,198.1 | 1,671.9 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,644.5 | 614.0 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,172.6 | 271.7 | 4.32× faster |
| fromiter | 1,024 elements | 19,955.4 | 4,621.0 | 4.32× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,305.3 | 1,227.5 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,112.0 | 488.6 | 4.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,712.9 | 396.1 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,225.5 | 977.0 | 4.32× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,121.4 | 721.6 | 4.33× faster |
| divmod | 3 elements | 956.8 | 221.0 | 4.33× faster |
| ravel multi index | 3 elements | 1,123.2 | 259.3 | 4.33× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 871.6 | 201.0 | 4.34× faster |
| Output reuse: copysign | 8 × 3, float64 | 584.9 | 134.8 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,456.5 | 565.5 | 4.34× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,116.3 | 256.8 | 4.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 278.1 | 4.35× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,278.3 | 1,673.8 | 4.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 586.4 | 134.6 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,540.0 | 583.0 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,218.6 | 279.7 | 4.36× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,384.0 | 1,923.8 | 4.36× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,359.1 | 17,507.1 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,647.0 | 5,189.5 | 4.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,861.5 | 5,000.0 | 4.37× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,199.9 | 274.1 | 4.38× faster |
| in-place bitwise or | 1,024 elements | 1,205.5 | 275.0 | 4.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,251.0 | 1,196.5 | 4.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 880.4 | 200.6 | 4.39× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,997.6 | 1,137.5 | 4.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 946.8 | 215.5 | 4.39× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,162.2 | 492.0 | 4.39× faster |
| positive | 1,024 elements | 819.7 | 186.2 | 4.40× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,114.1 | 17,511.6 | 4.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,431.6 | 324.7 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,942.5 | 439.9 | 4.42× faster |
| interp | 1,024 elements | 7,459.3 | 1,687.8 | 4.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,581.0 | 1,714.0 | 4.42× faster |
| Output reuse: positive | 512 × 3, float64 | 952.3 | 215.2 | 4.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,478.4 | 1,237.7 | 4.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,771.1 | 1,077.3 | 4.43× faster |
| Output reuse: maximum | 8 × 3, float64 | 590.8 | 133.3 | 4.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,200.0 | 270.6 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,219.0 | 274.8 | 4.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,836.3 | 413.0 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 951.7 | 213.8 | 4.45× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,714.9 | 385.1 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,521.0 | 566.0 | 4.45× faster |
| identity | 2 × 2 | 1,570.8 | 352.6 | 4.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,763.0 | 843.6 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 582.0 | 4.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,941.5 | 880.5 | 4.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,226.3 | 273.9 | 4.48× faster |
| identity | 32 × 32 | 2,027.0 | 452.7 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,516.5 | 561.5 | 4.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,414.7 | 538.3 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,854.7 | 1,081.2 | 4.49× faster |
| vecdot | 3 elements | 716.5 | 159.5 | 4.49× faster |
| full | 3 elements | 746.1 | 166.0 | 4.49× faster |
| amax | 1,024 elements | 1,514.4 | 336.7 | 4.50× faster |
| take | 1,024 elements | 2,409.4 | 535.3 | 4.50× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,206.2 | 711.8 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,919.5 | 869.0 | 4.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,746.0 | 1,272.5 | 4.52× faster |
| broadcast shapes | 3 elements | 1,120.3 | 247.9 | 4.52× faster |
| Arguments: index range | 512 × 3, float64 | 27,110.6 | 5,980.2 | 4.53× faster |
| broadcast shapes | 1,024 elements | 1,126.2 | 248.4 | 4.53× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 822.5 | 181.4 | 4.53× faster |
| full like | 3 elements | 949.5 | 208.7 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,061.8 | 233.0 | 4.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,077.5 | 894.5 | 4.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,744.5 | 821.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,705.5 | 592.5 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,544.0 | 337.7 | 4.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 979.9 | 214.3 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,067.2 | 233.3 | 4.57× faster |
| fabs | 1,024 elements | 1,819.0 | 396.9 | 4.58× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,413.0 | 744.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,064.7 | 232.1 | 4.59× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,192.0 | 2,221.5 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,745.5 | 1,252.0 | 4.59× faster |
| where | 3 elements | 786.2 | 171.1 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,779.0 | 604.5 | 4.60× faster |
| moveaxis | 1 × 3 | 2,114.1 | 459.7 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,138.5 | 889.5 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,543.0 | 546.5 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,073.4 | 230.4 | 4.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,008.0 | 1,716.5 | 4.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,053.4 | 2,581.4 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,440.5 | 522.5 | 4.67× faster |
| Output reuse: less | 8 × 3, float64 | 576.6 | 123.3 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,680.5 | 4,421.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,413.5 | 515.0 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,063.0 | 226.8 | 4.69× faster |
| moveaxis | 16 × 64 | 2,100.6 | 447.9 | 4.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,975.8 | 847.4 | 4.69× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,357.7 | 715.6 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,067.2 | 226.7 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,461.0 | 4,556.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,057.7 | 224.4 | 4.71× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,083.3 | 2,770.6 | 4.72× faster |
| Output reuse: equal | 8 × 3, float64 | 564.5 | 119.5 | 4.72× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,761.1 | 2,064.7 | 4.73× faster |
| around | 1,024 elements | 1,492.7 | 315.7 | 4.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,903.5 | 4,418.5 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,455.5 | 518.0 | 4.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,059.5 | 856.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,475.0 | 521.0 | 4.75× faster |
| count nonzero | 1,024 elements | 783.1 | 164.8 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,950.0 | 831.0 | 4.75× faster |
| 2D vector addition | existing row, tuple as right operand | 681.3 | 143.3 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,525.0 | 531.0 | 4.76× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,676.9 | 5,817.7 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,467.9 | 1,149.2 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,486.5 | 522.0 | 4.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,419.5 | 1,767.0 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,067.7 | 223.9 | 4.77× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,455.6 | 724.3 | 4.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,189.3 | 877.4 | 4.77× faster |
| matmul | 3 elements | 765.9 | 160.3 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,159.3 | 242.4 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,524.1 | 1,153.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,723.0 | 568.0 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,462.0 | 513.5 | 4.79× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,482.9 | 726.3 | 4.80× faster |
| in-place bitwise and | 1,024 elements | 1,199.0 | 250.0 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,412.5 | 4,464.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,444.5 | 509.5 | 4.80× faster |
| interp.unordered | 1,024 elements | 61,370.3 | 12,789.6 | 4.80× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,415.5 | 294.0 | 4.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,879.5 | 1,219.4 | 4.82× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,484.0 | 514.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,783.5 | 1,196.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,517.0 | 1,139.5 | 4.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,220.7 | 870.9 | 4.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,823.0 | 4,502.5 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,608.0 | 537.5 | 4.85× faster |
| round | 1,024 elements | 1,320.4 | 272.1 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,572.5 | 529.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,655.5 | 546.0 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 703.3 | 144.6 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,090.6 | 224.0 | 4.87× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,397.8 | 13,427.3 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,489.5 | 511.0 | 4.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 589.5 | 121.0 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,144.7 | 234.9 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,643.5 | 542.0 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,154.6 | 441.1 | 4.88× faster |
| in-place bitwise xor | 1,024 elements | 1,224.0 | 250.5 | 4.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,219.2 | 863.4 | 4.89× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,149.1 | 235.1 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 983.5 | 201.1 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,350.0 | 1,093.5 | 4.89× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,533.0 | 517.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,561.0 | 1,136.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,434.0 | 495.5 | 4.91× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,632.0 | 535.5 | 4.92× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,578.5 | 3,779.4 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 667.7 | 135.7 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,497.0 | 506.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,482.5 | 503.0 | 4.94× faster |
| integer pow | 1,024 elements, int64 | 2,386.4 | 483.4 | 4.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,505.0 | 507.0 | 4.94× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,719.2 | 1,962.0 | 4.95× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,555.5 | 515.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,680.5 | 1,145.0 | 4.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,234.5 | 4,481.5 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,505.0 | 1,109.5 | 4.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,183.0 | 4,468.5 | 4.96× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,637.5 | 531.0 | 4.97× faster |
| Output reuse: not equal | 8 × 3, float64 | 604.9 | 121.7 | 4.97× faster |
| 3D vector addition | existing row, tuple as right operand | 716.3 | 144.1 | 4.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,957.9 | 796.2 | 4.97× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 520.5 | 104.6 | 4.98× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,467.0 | 495.5 | 4.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,655.5 | 4,545.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,773.0 | 556.0 | 4.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 679.8 | 136.2 | 4.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 683.9 | 137.0 | 4.99× faster |
| bincount | 1,024 elements | 1,346.3 | 269.6 | 4.99× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,231.5 | 847.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,674.5 | 535.0 | 5.00× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,470.0 | 1,493.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,415.5 | 1,081.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,678.5 | 1,134.0 | 5.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 679.4 | 135.4 | 5.02× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,521.5 | 502.5 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,791.0 | 1,153.0 | 5.02× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,592.0 | 516.0 | 5.02× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 58,286.4 | 11,603.2 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,593.5 | 516.0 | 5.03× faster |
| Array protocol: repr | 1,024 int64 elements | 30,262.1 | 6,019.1 | 5.03× faster |
| Array method: any | 1,024 elements | 1,599.6 | 318.0 | 5.03× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,448.0 | 485.0 | 5.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,501.0 | 495.5 | 5.05× faster |
| 2D vector addition | existing row, tuple as left operand | 701.6 | 139.0 | 5.05× faster |
| array | 1,024 elements | 30,148.7 | 5,970.9 | 5.05× faster |
| integer power | 1,024 elements, int64 | 2,403.6 | 475.3 | 5.06× faster |
| repeat | 1,024 elements | 2,994.3 | 591.3 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,451.5 | 484.0 | 5.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,490.6 | 1,083.9 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,478.0 | 1,080.5 | 5.07× faster |
| Output reuse: greater | 8 × 3, float64 | 602.4 | 118.6 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,582.0 | 1,098.0 | 5.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 687.3 | 135.0 | 5.09× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,023.5 | 1,574.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,430.5 | 1,065.0 | 5.10× faster |
| stack | 3 elements | 1,846.0 | 361.8 | 5.10× faster |
| Output reuse: stack | 8 × 3, float64 | 2,210.4 | 432.9 | 5.11× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,425.8 | 8,496.2 | 5.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,684.0 | 524.0 | 5.12× faster |
| meshgrid | two 32-element vectors | 12,100.6 | 2,361.9 | 5.12× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 62,889.3 | 12,271.8 | 5.12× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,458.4 | 2,234.1 | 5.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,783.6 | 541.2 | 5.14× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,518.5 | 14,292.7 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,495.3 | 678.8 | 5.15× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 668.9 | 129.8 | 5.15× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,987.2 | 773.4 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,612.5 | 506.0 | 5.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,966.0 | 766.0 | 5.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,770.0 | 920.0 | 5.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,015.4 | 773.6 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,781.5 | 535.5 | 5.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 717.9 | 138.1 | 5.20× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,594.7 | 1,076.1 | 5.20× faster |
| repeat | 3 elements | 986.8 | 189.8 | 5.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 713.9 | 137.2 | 5.20× faster |
| indices | 32 × 32 | 3,296.3 | 632.9 | 5.21× faster |
| flatnonzero | 1,024 elements | 3,445.4 | 660.5 | 5.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,288.5 | 1,780.5 | 5.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,995.0 | 956.0 | 5.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,791.5 | 916.0 | 5.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 714.7 | 136.6 | 5.23× faster |
| Output reuse: greater equal | 8 × 3, float64 | 608.0 | 116.1 | 5.24× faster |
| integer operator.matmul | 3 elements, int64 | 731.3 | 139.4 | 5.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,153.2 | 410.4 | 5.25× faster |
| 3D vector addition | existing row, tuple as left operand | 736.7 | 140.2 | 5.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,414.9 | 1,219.4 | 5.26× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,193.2 | 226.7 | 5.26× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,671.0 | 507.0 | 5.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 721.0 | 136.6 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,853.5 | 919.5 | 5.28× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,870.1 | 4,141.5 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,726.0 | 516.0 | 5.28× faster |
| broadcast to | 3 elements | 2,164.5 | 409.7 | 5.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,105.5 | 1,723.0 | 5.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,214.9 | 229.8 | 5.29× faster |
| broadcast to | 1,024 elements | 2,175.7 | 410.2 | 5.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,670.5 | 876.5 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,216.6 | 228.0 | 5.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,978.0 | 1,119.0 | 5.34× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,449.5 | 1,394.2 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,226.6 | 229.2 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,603.5 | 485.5 | 5.36× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,473.4 | 1,578.3 | 5.37× faster |
| nonzero | 1,024 elements | 3,020.5 | 562.5 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,996.5 | 1,114.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,468.0 | 1,014.5 | 5.39× faster |
| zeros like: dtype=bool | 8 elements | 1,076.2 | 199.6 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,718.0 | 1,060.5 | 5.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,228.2 | 227.7 | 5.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 705.3 | 130.4 | 5.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,626.6 | 4,731.2 | 5.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,901.5 | 1,088.0 | 5.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,760.0 | 1,609.7 | 5.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,649.4 | 853.8 | 5.45× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,333.8 | 1,529.8 | 5.45× faster |
| in-place left shift | 3 elements | 899.5 | 165.0 | 5.45× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 618.8 | 113.5 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,534.5 | 1,014.5 | 5.46× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,008.2 | 368.1 | 5.46× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 619.0 | 113.4 | 5.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,880.5 | 4,732.9 | 5.47× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,163.7 | 212.8 | 5.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,619.0 | 477.0 | 5.49× faster |
| take | 3 elements | 941.8 | 171.2 | 5.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,535.8 | 2,278.4 | 5.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,459.5 | 1,171.0 | 5.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,753.4 | 1,402.2 | 5.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,868.1 | 878.0 | 5.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,719.7 | 490.5 | 5.54× faster |
| Output reuse: mean | 512 × 3, float64 | 11,429.5 | 2,061.0 | 5.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,973.0 | 1,077.0 | 5.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,371.8 | 1,689.6 | 5.55× faster |
| Output reuse: radians | 512 × 3, float64 | 2,360.7 | 423.8 | 5.57× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 662.7 | 118.9 | 5.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,611.9 | 826.5 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,601.5 | 466.0 | 5.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.7 | 590.7 | 5.59× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,498.0 | 446.5 | 5.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,731.5 | 845.5 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,602.0 | 464.0 | 5.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,414.6 | 608.5 | 5.61× faster |
| Array method: mean | 1,024 elements | 2,489.7 | 443.5 | 5.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,549.5 | 454.0 | 5.62× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 667.9 | 118.9 | 5.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,655.5 | 472.5 | 5.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,913.4 | 873.1 | 5.63× faster |
| expand dims | 1,024 elements | 1,301.0 | 231.1 | 5.63× faster |
| zeros like: dtype=bool | 512 elements | 1,127.2 | 200.1 | 5.63× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,569.0 | 456.0 | 5.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,524.5 | 448.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,525.0 | 448.0 | 5.64× faster |
| deg2rad | 1,024 elements | 1,749.4 | 310.1 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,652.0 | 470.0 | 5.64× faster |
| radians | 1,024 elements | 1,746.2 | 309.0 | 5.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,336.5 | 943.0 | 5.66× faster |
| prod | 1,024 elements | 2,495.5 | 440.6 | 5.66× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 828.5 | 146.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,948.4 | 343.2 | 5.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,602.0 | 458.0 | 5.68× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,505.5 | 441.0 | 5.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,988.8 | 349.2 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,086.0 | 893.0 | 5.70× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,393.5 | 1,297.7 | 5.70× faster |
| expand dims | 3 elements | 1,316.2 | 231.0 | 5.70× faster |
| outer | 3 elements | 1,952.5 | 342.5 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,495.0 | 437.5 | 5.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,863.0 | 852.5 | 5.70× faster |
| Arguments: index range | 8 × 3, float64 | 2,251.2 | 394.6 | 5.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,490.5 | 436.5 | 5.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,610.5 | 456.5 | 5.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,352.0 | 410.7 | 5.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,706.0 | 821.5 | 5.73× faster |
| Arguments: interp period | 8 elements | 9,320.1 | 1,624.9 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,517.5 | 438.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,640.5 | 458.5 | 5.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 673.1 | 116.8 | 5.76× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,453.0 | 425.5 | 5.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 655.1 | 113.6 | 5.77× faster |
| zeros like: dtype=int | 8 elements | 1,085.2 | 187.7 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,063.5 | 875.5 | 5.78× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,643.8 | 454.5 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,471.0 | 424.5 | 5.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,444.5 | 419.5 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,518.0 | 432.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,513.5 | 430.0 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,432.0 | 416.0 | 5.85× faster |
| argsort | 3 elements, non-monotonic | 1,204.6 | 204.7 | 5.88× faster |
| zeros like: dtype=float | 8 elements | 1,094.0 | 185.6 | 5.89× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,631.0 | 446.0 | 5.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,911.5 | 661.5 | 5.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.5 | 481.5 | 5.92× faster |
| searchsorted | 3 elements | 988.2 | 166.6 | 5.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,661.0 | 448.0 | 5.94× faster |
| around | 3 elements | 1,002.7 | 168.6 | 5.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,433.5 | 913.5 | 5.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,617.5 | 439.0 | 5.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,439.0 | 408.5 | 5.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,463.5 | 412.5 | 5.97× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,525.0 | 422.7 | 5.97× faster |
| zeros like: dtype=int | 512 elements | 1,295.8 | 216.9 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,310.6 | 721.4 | 5.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,634.0 | 440.5 | 5.98× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,866.9 | 813.7 | 5.98× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,980.9 | 831.6 | 5.99× faster |
| Array method: sum | 3 elements | 533.1 | 89.0 | 5.99× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,621.5 | 937.5 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,453.5 | 409.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,268.5 | 711.5 | 6.00× faster |
| zeros like: dtype=float | 512 elements | 1,298.0 | 215.8 | 6.01× faster |
| Output reuse: stack | 512 × 3, float64 | 6,992.0 | 1,162.2 | 6.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,457.0 | 408.0 | 6.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,211.2 | 201.1 | 6.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,533.6 | 419.8 | 6.04× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,282.0 | 26,872.1 | 6.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,426.5 | 1,064.0 | 6.04× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,474.0 | 409.5 | 6.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,668.8 | 607.2 | 6.04× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,362.7 | 721.8 | 6.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,301.5 | 1,041.0 | 6.05× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 805.5 | 133.0 | 6.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,365.5 | 390.5 | 6.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 426.0 | 6.06× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,215.4 | 199.9 | 6.08× faster |
| Output reuse: left shift | 8 × 3, int64 | 673.2 | 110.7 | 6.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,502.5 | 411.0 | 6.09× faster |
| unique: return index | 512 elements | 14,754.1 | 2,422.6 | 6.09× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,447.5 | 401.5 | 6.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,869.5 | 634.5 | 6.10× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 824.5 | 135.0 | 6.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,651.0 | 434.0 | 6.11× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,808.9 | 1,931.1 | 6.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,746.4 | 1,100.6 | 6.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,746.7 | 1,100.2 | 6.13× faster |
| isclose | 1,024 elements | 17,824.4 | 2,893.6 | 6.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,323.2 | 701.2 | 6.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,412.5 | 390.5 | 6.18× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,532.5 | 409.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,871.0 | 783.0 | 6.22× faster |
| in-place bitwise xor | 3 elements | 886.5 | 142.0 | 6.24× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,641.0 | 422.0 | 6.26× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,629.5 | 418.0 | 6.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.5 | 413.0 | 6.30× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,182.1 | 346.2 | 6.30× faster |
| in-place bitwise and | 3 elements | 895.5 | 142.0 | 6.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,396.5 | 380.0 | 6.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,896.5 | 1,093.5 | 6.31× faster |
| sum | 1,024 elements | 1,563.7 | 247.9 | 6.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,855.8 | 451.8 | 6.32× faster |
| operator.matmul | 3 elements | 817.7 | 129.3 | 6.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,133.5 | 811.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,408.5 | 380.0 | 6.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,333.0 | 1,314.5 | 6.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,615.5 | 1,357.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,108.5 | 804.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,887.5 | 769.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,296.0 | 1,304.0 | 6.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,606.5 | 409.5 | 6.37× faster |
| inner | 3 elements | 741.7 | 116.5 | 6.37× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 691.6 | 108.3 | 6.39× faster |
| in-place right shift | 3 elements | 920.5 | 144.0 | 6.39× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,632.9 | 566.8 | 6.41× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,419.1 | 532.6 | 6.42× faster |
| meshgrid | two 3-element vectors | 10,861.6 | 1,691.6 | 6.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,729.5 | 1,358.5 | 6.43× faster |
| split | 1,024 elements | 6,609.5 | 1,024.5 | 6.45× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,711.5 | 420.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,701.5 | 1,346.0 | 6.46× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,567.5 | 397.0 | 6.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,329.0 | 2,060.9 | 6.47× faster |
| 2D vector cross product | pre-existing rows | 444.0 | 68.6 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,719.0 | 1,347.0 | 6.47× faster |
| interp.periodic | 3 elements | 9,500.2 | 1,463.1 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,462.0 | 1,300.5 | 6.51× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,899.0 | 1,518.9 | 6.52× faster |
| array split | 1,024 elements | 6,037.3 | 924.6 | 6.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,958.2 | 299.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,842.0 | 586.0 | 6.56× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,745.6 | 265.9 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,325.5 | 1,263.0 | 6.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,558.5 | 388.0 | 6.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,015.5 | 1,063.5 | 6.60× faster |
| hstack | 3 elements | 1,217.2 | 183.4 | 6.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,674.5 | 704.2 | 6.64× faster |
| Array method: mean | 3 elements | 1,954.3 | 294.4 | 6.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,808.1 | 422.3 | 6.65× faster |
| in-place bitwise or | 3 elements | 938.0 | 141.0 | 6.65× faster |
| in-place mod | 3 elements | 925.0 | 139.0 | 6.65× faster |
| argmax | 3 elements | 973.5 | 145.9 | 6.67× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,899.6 | 433.0 | 6.70× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,386.7 | 207.0 | 6.70× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,574.6 | 10,086.6 | 6.70× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,914.8 | 434.8 | 6.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,238.0 | 333.5 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,009.0 | 597.0 | 6.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,920.5 | 1,029.0 | 6.73× faster |
| ptp | 3 elements | 2,100.7 | 310.6 | 6.76× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,733.1 | 255.3 | 6.79× faster |
| split | 3 elements | 5,899.9 | 866.1 | 6.81× faster |
| round | 3 elements | 927.1 | 136.0 | 6.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,546.4 | 518.0 | 6.85× faster |
| argmin | 3 elements | 984.7 | 143.3 | 6.87× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,591.6 | 667.7 | 6.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,645.3 | 10,115.7 | 6.88× faster |
| remainder | 1,024 elements | 8,110.0 | 1,172.9 | 6.91× faster |
| mod | 1,024 elements | 8,112.8 | 1,172.9 | 6.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,026.0 | 581.5 | 6.92× faster |
| Output reuse: std | 512 × 3, float64 | 29,493.3 | 4,253.8 | 6.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,615.5 | 520.0 | 6.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,950.5 | 567.0 | 6.97× faster |
| array split | 3 elements | 5,370.3 | 770.3 | 6.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,095.5 | 727.5 | 7.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,273.1 | 609.3 | 7.01× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,447.8 | 205.6 | 7.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,750.0 | 2,515.0 | 7.06× faster |
| linspace | 1,024 elements | 5,304.3 | 749.8 | 7.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,267.0 | 320.0 | 7.08× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,209.6 | 735.2 | 7.09× faster |
| zeros like | 1,024 elements | 1,238.3 | 174.6 | 7.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,489.5 | 351.0 | 7.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,173.0 | 725.0 | 7.14× faster |
| tile | 1,024 elements | 3,039.7 | 425.6 | 7.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,694.2 | 8,612.9 | 7.16× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,686.5 | 654.0 | 7.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,211.5 | 308.5 | 7.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,250.8 | 868.6 | 7.20× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,221.4 | 3,778.7 | 7.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,988.5 | 413.0 | 7.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,622.3 | 497.1 | 7.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,295.0 | 314.5 | 7.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,232.5 | 305.5 | 7.31× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,648.5 | 497.7 | 7.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,227.0 | 303.5 | 7.34× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,956.7 | 4,081.8 | 7.34× faster |
| indices | 2 × 2 | 2,324.3 | 316.6 | 7.34× faster |
| Arguments: std correction | 512 × 3, float64 | 29,944.7 | 4,056.4 | 7.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,582.5 | 1,567.5 | 7.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,429.0 | 328.5 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,050.5 | 412.5 | 7.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,767.1 | 238.2 | 7.42× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,747.5 | 8,456.6 | 7.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,736.4 | 1,042.0 | 7.42× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,459.7 | 4,100.0 | 7.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,993.5 | 671.5 | 7.44× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,010.1 | 270.2 | 7.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,366.5 | 318.0 | 7.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,011.0 | 404.5 | 7.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,595.0 | 616.5 | 7.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,794.4 | 1,043.5 | 7.47× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,555.6 | 207.8 | 7.49× faster |
| ones like | 3 elements | 1,187.9 | 157.9 | 7.52× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,430.0 | 721.5 | 7.53× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,355.5 | 312.5 | 7.54× faster |
| allclose | 1,024 elements | 19,719.4 | 2,614.0 | 7.54× faster |
| ravel multi index | 1,024 elements | 6,109.9 | 809.6 | 7.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,882.0 | 381.0 | 7.56× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,975.5 | 2,627.9 | 7.60× faster |
| Output reuse: var | 512 × 3, float64 | 28,522.1 | 3,734.4 | 7.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,636.0 | 344.5 | 7.65× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,622.0 | 341.5 | 7.68× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,744.5 | 2,828.0 | 7.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,772.0 | 360.0 | 7.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,648.5 | 343.5 | 7.71× faster |
| random.uniform | 3 elements | 1,764.6 | 228.7 | 7.72× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,286.0 | 296.0 | 7.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,478.5 | 320.5 | 7.73× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 716.0 | 92.4 | 7.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,507.7 | 581.6 | 7.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,476.0 | 319.0 | 7.76× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 721.7 | 92.9 | 7.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,584.8 | 1,615.3 | 7.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,268.5 | 291.0 | 7.80× faster |
| squared length | 16,384 values, stepped bool | 5,892.9 | 753.5 | 7.82× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 721.7 | 92.0 | 7.84× faster |
| cumsum | 3 elements | 1,434.9 | 182.8 | 7.85× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 732.8 | 93.1 | 7.87× faster |
| 3D vector dot product | pre-existing rows | 551.5 | 70.0 | 7.88× faster |
| clip | 3 elements | 1,778.0 | 225.6 | 7.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,019.0 | 382.5 | 7.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 731.3 | 92.6 | 7.90× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,047.3 | 258.7 | 7.91× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,414.8 | 557.1 | 7.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,128.5 | 394.0 | 7.94× faster |
| 2D vector dot product | pre-existing rows | 547.8 | 68.9 | 7.95× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,505.0 | 315.0 | 7.95× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 741.1 | 92.9 | 7.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,551.5 | 319.5 | 7.99× faster |
| Output reuse: amin | 512 × 3, float64 | 18,873.5 | 2,356.7 | 8.01× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 47,416.9 | 5,911.9 | 8.02× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,901.0 | 361.5 | 8.02× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,429.8 | 177.9 | 8.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 854.7 | 106.2 | 8.05× faster |
| dot | 3 elements | 553.9 | 68.6 | 8.07× faster |
| Arguments: var correction | 512 × 3, float64 | 28,846.1 | 3,568.7 | 8.08× faster |
| var | 1,024 elements | 10,863.2 | 1,342.3 | 8.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,365.4 | 538.6 | 8.11× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,348.6 | 3,617.7 | 8.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,677.5 | 575.0 | 8.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,822.5 | 591.0 | 8.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,978.5 | 365.0 | 8.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,526.5 | 309.5 | 8.16× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,956.8 | 3,534.5 | 8.19× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 292,922.5 | 35,684.7 | 8.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,118.5 | 379.5 | 8.22× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,805.0 | 219.4 | 8.23× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,007.8 | 970.7 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,095.0 | 375.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,540.5 | 307.5 | 8.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,920.0 | 352.5 | 8.28× faster |
| Output reuse: round | 8 × 3, float64 | 894.4 | 107.0 | 8.36× faster |
| ones | 3 elements | 812.8 | 97.2 | 8.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,982.2 | 2,381.6 | 8.39× faster |
| std | 1,024 elements | 11,742.6 | 1,394.3 | 8.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,412.5 | 286.0 | 8.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,546.5 | 301.5 | 8.45× faster |
| Output reuse: amax | 512 × 3, float64 | 18,919.6 | 2,232.8 | 8.47× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,574.8 | 2,422.7 | 8.49× faster |
| diagflat | 32 elements | 4,534.8 | 533.6 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,179.0 | 374.0 | 8.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,515.3 | 413.2 | 8.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,397.5 | 281.5 | 8.52× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,555.0 | 299.5 | 8.53× faster |
| operator.divmod | 1,024 elements | 10,213.3 | 1,191.0 | 8.58× faster |
| Output reuse: sum | 8 × 3, float64 | 1,869.0 | 217.7 | 8.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.5 | 279.5 | 8.59× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,379.5 | 277.0 | 8.59× faster |
| linspace: dtype=int64 | 8 samples | 5,597.4 | 651.3 | 8.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,180.0 | 253.5 | 8.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,949.1 | 226.6 | 8.60× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,151.0 | 366.0 | 8.61× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 27,001.5 | 3,134.5 | 8.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,675.0 | 309.0 | 8.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,989.0 | 576.0 | 8.66× faster |
| zeros like | 3 elements | 945.4 | 108.6 | 8.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,540.0 | 291.5 | 8.71× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,504.5 | 172.5 | 8.72× faster |
| 2D vector squared length | pre-existing rows | 596.4 | 68.2 | 8.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,070.5 | 3,209.0 | 8.75× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,892.1 | 1,016.1 | 8.75× faster |
| isneginf | 3 elements | 1,342.8 | 153.3 | 8.76× faster |
| integer divmod | 1,024 elements, int64 | 10,209.7 | 1,165.2 | 8.76× faster |
| 3D vector squared length | pre-existing rows | 590.5 | 67.2 | 8.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,463.7 | 166.2 | 8.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,954.0 | 561.5 | 8.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,007.0 | 566.7 | 8.84× faster |
| linalg.det | 3 × 3 | 2,334.5 | 264.1 | 8.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,253.0 | 254.5 | 8.85× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,535.6 | 398.8 | 8.87× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,123.8 | 238.7 | 8.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,829.0 | 317.5 | 8.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,379.6 | 2,839.4 | 8.94× faster |
| determinant | 3 × 3 | 2,363.4 | 264.2 | 8.95× faster |
| mean | 1,024 elements | 2,778.0 | 310.4 | 8.95× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,328.5 | 258.0 | 9.03× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,296.4 | 253.6 | 9.06× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,297.0 | 253.5 | 9.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,015.5 | 331.0 | 9.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,331.5 | 3,101.5 | 9.13× faster |
| squared length | 3 elements | 591.1 | 64.6 | 9.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,612.5 | 611.5 | 9.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,297.0 | 357.0 | 9.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,386.0 | 258.0 | 9.25× faster |
| diagflat | 3 elements | 4,018.8 | 433.2 | 9.28× faster |
| linspace: dtype=float64 | 8 samples | 4,822.0 | 517.3 | 9.32× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,635.0 | 282.5 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,439.0 | 260.0 | 9.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,440.5 | 260.0 | 9.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,419.0 | 1,640.2 | 9.40× faster |
| cumprod | 3 elements | 1,273.9 | 135.2 | 9.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,291.3 | 242.6 | 9.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,676.2 | 177.3 | 9.45× faster |
| linspace: dtype=bool | 8 samples | 5,150.2 | 544.2 | 9.46× faster |
| Output reuse: prod | 512 × 3, float64 | 8,813.3 | 931.2 | 9.46× faster |
| Output reuse: prod | 8 × 3, float64 | 1,781.1 | 187.6 | 9.49× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 652.0 | 68.4 | 9.53× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,068.5 | 216.8 | 9.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,481.0 | 887.5 | 9.56× faster |
| unique: return index | 8 elements | 4,810.7 | 503.1 | 9.56× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 652.6 | 68.2 | 9.57× faster |
| Output reuse: amin | 8 × 3, float64 | 2,057.4 | 214.5 | 9.59× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,448.0 | 254.0 | 9.64× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,655.4 | 275.5 | 9.64× faster |
| Output reuse: amax | 8 × 3, float64 | 2,055.4 | 213.0 | 9.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,669.6 | 276.6 | 9.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,473.5 | 567.0 | 9.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,346.0 | 242.0 | 9.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,850.5 | 190.8 | 9.70× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,063.4 | 520.3 | 9.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,668.6 | 170.6 | 9.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,421.0 | 3,095.5 | 9.83× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,301.4 | 233.6 | 9.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,116.8 | 1,519.8 | 9.95× faster |
| linspace: endpoint=False | 8 samples | 3,919.9 | 392.8 | 9.98× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,446.5 | 144.5 | 10.01× faster |
| prod | 3 elements | 1,373.7 | 137.1 | 10.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,164.4 | 1,512.8 | 10.02× faster |
| Output reuse: all | 8 × 3, float64 | 1,937.2 | 191.3 | 10.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,137.3 | 506.7 | 10.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,859.3 | 183.3 | 10.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,812.1 | 1,459.5 | 10.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,804.5 | 1,456.6 | 10.16× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,588.7 | 253.9 | 10.20× faster |
| Output reuse: all | 512 × 3, float64 | 8,540.1 | 836.2 | 10.21× faster |
| Arguments: unique options | 512 elements | 31,147.1 | 3,041.7 | 10.24× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,059.4 | 298.2 | 10.26× faster |
| Array method: all | 3 elements | 968.4 | 93.9 | 10.31× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,876.5 | 3,078.6 | 10.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,639.4 | 254.3 | 10.38× faster |
| any | 3 elements | 2,000.1 | 192.5 | 10.39× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,737.6 | 551.8 | 10.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,305.0 | 317.0 | 10.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,895.4 | 181.5 | 10.44× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,969.4 | 464.8 | 10.69× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,123.2 | 195.8 | 10.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,604.0 | 146.9 | 10.92× faster |
| isposinf | 3 elements | 1,691.9 | 154.3 | 10.97× faster |
| linspace: retstep=True | 8 samples | 4,602.0 | 418.3 | 11.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,857.5 | 349.0 | 11.05× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,194.9 | 1,631.1 | 11.15× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,468.6 | 221.3 | 11.15× faster |
| unravel index | 1,024 elements | 15,618.9 | 1,391.0 | 11.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,847.5 | 342.2 | 11.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,141.7 | 1,329.1 | 11.39× faster |
| Output reuse: clip | 8 × 3, float64 | 1,917.7 | 167.8 | 11.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,153.8 | 799.5 | 11.45× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,836.7 | 247.2 | 11.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,507.5 | 1,087.5 | 11.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,974.5 | 1,120.0 | 11.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,779.5 | 1,091.5 | 11.71× faster |
| any | 1,024 elements | 2,327.6 | 198.2 | 11.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,566.0 | 1,055.0 | 11.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,560.5 | 1,134.5 | 11.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,232.3 | 102.8 | 11.99× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,841.6 | 235.0 | 12.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,817.5 | 397.0 | 12.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,598.0 | 378.5 | 12.15× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,748.5 | 2,243.0 | 12.37× faster |
| integer remainder | 1,024 elements, int64 | 8,413.2 | 679.7 | 12.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,815.0 | 2,401.5 | 12.42× faster |
| 3D vector length (norm) | pre-existing rows | 1,038.4 | 83.4 | 12.45× faster |
| integer mod | 1,024 elements, int64 | 8,415.3 | 673.4 | 12.50× faster |
| 2D vector length (norm) | pre-existing rows | 1,033.9 | 82.4 | 12.55× faster |
| sum | 3 elements | 1,285.7 | 102.2 | 12.58× faster |
| linalg.norm | 3 elements | 1,026.2 | 80.4 | 12.76× faster |
| random.seed | seed value | 1,384.5 | 108.4 | 12.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,927.5 | 1,078.5 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,724.0 | 1,053.0 | 13.03× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,758.5 | 211.5 | 13.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,806.0 | 1,058.5 | 13.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,575.5 | 348.5 | 13.13× faster |
| amax | 3 elements | 1,317.5 | 100.3 | 13.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,601.5 | 4,611.8 | 13.14× faster |
| integer floor divide | 1,024 elements, int64 | 8,398.3 | 638.7 | 13.15× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,539.0 | 646.8 | 13.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,415.2 | 635.0 | 13.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,664.0 | 4,564.8 | 13.29× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,958.7 | 222.1 | 13.32× faster |
| amin | 3 elements | 1,336.1 | 100.2 | 13.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,616.8 | 1,546.1 | 13.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,834.7 | 512.3 | 13.34× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,772.4 | 132.7 | 13.36× faster |
| unique: axis=0, return counts | 512 × 2 | 195,760.6 | 14,615.8 | 13.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,876.7 | 1,184.2 | 13.41× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,597.1 | 20,241.4 | 13.42× faster |
| 3D vector distance | pre-existing rows | 1,537.2 | 113.8 | 13.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,593.7 | 4,555.8 | 13.52× faster |
| roll | 1,024 elements | 6,835.4 | 504.3 | 13.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,101.6 | 4,645.5 | 13.58× faster |
| argwhere | 3 elements | 1,957.8 | 143.9 | 13.61× faster |
| distance | 3 elements | 1,551.2 | 114.0 | 13.61× faster |
| mean | 3 elements | 2,318.3 | 170.0 | 13.64× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,721.3 | 4,521.2 | 13.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,986.9 | 218.7 | 13.66× faster |
| 2D vector distance | pre-existing rows | 1,549.6 | 113.4 | 13.66× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,230.6 | 4,605.5 | 13.73× faster |
| tile | 3 elements | 2,519.2 | 182.3 | 13.82× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,025.8 | 218.8 | 13.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,668.5 | 337.5 | 13.83× faster |
| operator.floordiv | 1,024 elements | 8,511.0 | 612.7 | 13.89× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,695.6 | 910.1 | 13.95× faster |
| unique: axis=0, return index | 512 × 2 | 205,115.7 | 14,591.5 | 14.06× faster |
| squared distance | 3 elements | 1,019.6 | 72.3 | 14.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,161.2 | 4,596.3 | 14.18× faster |
| 3D vector squared distance | pre-existing rows | 1,028.5 | 72.4 | 14.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,123.4 | 1,412.7 | 14.24× faster |
| nansum | 1,024 elements, finite/NaN | 7,872.2 | 548.8 | 14.34× faster |
| 2D vector squared distance | pre-existing rows | 1,019.6 | 71.0 | 14.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,611.5 | 4,558.7 | 14.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,500.0 | 1,421.7 | 14.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,839.0 | 819.5 | 14.45× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,161.1 | 4,363.1 | 14.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,983.0 | 340.5 | 14.63× faster |
| Output reuse: any | 512 × 3, float64 | 7,565.5 | 514.1 | 14.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,109.0 | 822.5 | 14.72× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,933.0 | 1,555.7 | 14.74× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,969.0 | 2,437.6 | 15.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,765.2 | 14,982.3 | 15.20× faster |
| all | 3 elements | 1,728.4 | 113.6 | 15.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,583.7 | 169.8 | 15.22× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 179,441.3 | 11,769.8 | 15.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,825.0 | 772.0 | 15.32× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,591.0 | 103.4 | 15.39× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,026.5 | 1,870.5 | 15.52× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,629.8 | 4,399.8 | 15.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,267.5 | 785.5 | 15.62× faster |
| normalize | 3 elements | 1,759.1 | 112.5 | 15.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,928.5 | 1,845.0 | 15.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,837.5 | 307.5 | 15.73× faster |
| 3D vector normalization | pre-existing rows | 1,775.0 | 112.5 | 15.78× faster |
| random.randint | 3 elements | 4,386.3 | 277.7 | 15.80× faster |
| 2D vector normalization | pre-existing rows | 1,798.8 | 112.9 | 15.93× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,219.2 | 1,379.4 | 16.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,814.0 | 358.0 | 16.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,005.0 | 799.5 | 16.27× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,191.3 | 4,293.4 | 16.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,927.0 | 362.5 | 16.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,447.0 | 807.0 | 16.66× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,190.7 | 190.6 | 16.74× faster |
| roll | 3 elements | 6,219.6 | 367.1 | 16.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,138.0 | 771.0 | 17.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,265.0 | 775.5 | 17.11× faster |
| linspace | 3 elements | 4,168.8 | 243.2 | 17.14× faster |
| sum | 128 values, packed bool | 2,195.2 | 122.2 | 17.96× faster |
| Output reuse: mean | 8 × 3, float64 | 3,985.0 | 220.9 | 18.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,652.0 | 313.0 | 18.06× faster |
| unique | 1,024 elements | 10,050.1 | 552.6 | 18.19× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,409.7 | 297.1 | 18.21× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,804.0 | 4,250.6 | 18.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,658.0 | 199.8 | 18.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,103.3 | 769.6 | 18.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,832.0 | 318.0 | 18.34× faster |
| nanmax | 3 elements, finite/NaN | 2,544.9 | 138.0 | 18.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,657.4 | 197.6 | 18.51× faster |
| unique: return counts | 8 elements | 8,555.1 | 462.0 | 18.52× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,334.2 | 284.9 | 18.72× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,842.8 | 149.8 | 18.98× faster |
| Output reuse: var | 8 × 3, float64 | 9,727.0 | 511.2 | 19.03× faster |
| nanmin | 3 elements, finite/NaN | 2,593.8 | 135.3 | 19.17× faster |
| isclose | 16 × 16, strided float64, broadcast column | 20,313.0 | 1,056.7 | 19.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,864.5 | 197.9 | 19.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,005.0 | 562.5 | 19.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,079.6 | 3,012.9 | 19.61× faster |
| Arguments: unique equal nan | 8 elements | 8,172.5 | 405.3 | 20.16× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,479.5 | 269.2 | 20.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,979.0 | 533.5 | 20.58× faster |
| isclose | 16 × 16, strided int64, broadcast column | 21,602.5 | 1,045.5 | 20.66× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,285.0 | 1,159.5 | 20.94× faster |
| Array protocol: contains | 3 int64 elements | 1,427.5 | 67.9 | 21.02× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,334.6 | 2,887.0 | 21.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,068.0 | 1,164.0 | 21.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,968.8 | 2,874.6 | 21.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,847.0 | 548.5 | 21.60× faster |
| Output reuse: std | 8 × 3, float64 | 10,323.4 | 473.5 | 21.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,176.0 | 2,831.4 | 22.31× faster |
| sum | 16,384 values, packed bool | 9,908.4 | 442.1 | 22.41× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,826.0 | 2,817.3 | 22.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,942.8 | 217.0 | 22.78× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,102.0 | 440.6 | 22.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,734.5 | 509.0 | 23.05× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,726.8 | 1,491.5 | 23.28× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,106.0 | 759.4 | 23.84× faster |
| Arguments: var correction | 8 × 3, float64 | 10,056.5 | 409.6 | 24.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,706.1 | 410.4 | 26.09× faster |
| Arguments: unique options | 8 elements | 17,823.7 | 674.9 | 26.41× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,069.3 | 2,190.5 | 26.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,840.0 | 2,171.1 | 26.64× faster |
| in-place mod | 1,024 elements | 9,122.5 | 340.0 | 26.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,870.8 | 364.5 | 27.08× faster |
| Arguments: std correction | 8 × 3, float64 | 10,368.4 | 376.7 | 27.52× faster |
| nansum | 3 elements, finite/NaN | 3,897.7 | 140.3 | 27.78× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,161.7 | 2,094.3 | 28.25× faster |
| isclose | 3 elements | 13,804.7 | 482.9 | 28.59× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,519.6 | 364.6 | 28.85× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,192.5 | 452.5 | 29.15× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,720.5 | 433.0 | 29.38× faster |
| unique: return counts | 512 elements | 11,968.3 | 393.5 | 30.41× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,444.5 | 460.5 | 31.37× faster |
| unique | 3 elements | 7,201.0 | 228.0 | 31.58× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,934.0 | 464.0 | 32.19× faster |
| allclose | 3 elements | 15,488.4 | 345.9 | 44.78× faster |
| std | 3 elements | 9,711.7 | 201.3 | 48.24× faster |
| unique: axis=0, return index | 8 × 2 | 32,552.8 | 612.7 | 53.13× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 123,704.4 | 2,320.0 | 53.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,841.3 | 770.5 | 54.30× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,028.7 | 891.3 | 57.25× faster |
| var | 3 elements | 9,077.8 | 155.9 | 58.23× faster |
| unique: axis=0, return counts | 8 × 2 | 38,913.3 | 665.9 | 58.44× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 32,197.4 | 250.0 | 128.79× faster |
| 3D vector cross product | pre-existing rows | 14,669.1 | 113.4 | 129.36× faster |
| cross | 3 elements | 15,167.2 | 113.2 | 133.99× faster |
| Array protocol: repr | 3 int64 elements | 19,754.1 | 102.6 | 192.54× faster |
| coplanar | 4 points | 20,547.2 | 71.0 | 289.40× faster |
| coplanar | 1,024 points | 1,165,636.9 | 1,703.1 | 684.42× faster |
| get vector math | Python setting | — | 57.4 | — |
| set vector math | Python setting | — | 55.4 | — |
| vector math | Python setting | — | 1,119.1 | — |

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
