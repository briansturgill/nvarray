# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-17 20:45 MST on **imac.local**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2282/2291**
Output reuse at or above 2.0× NumPy: **210/272**
Median nvarray vs NumPy: **3.58× faster** · Average nvarray vs NumPy: **5.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 58.6 | 61.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.6 | 60.6 | 1.03× slower |
| pow **NumPy wins** | 1,024 elements | 7,679.1 | 7,784.6 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,678.1 | 7,783.4 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.6 | 59.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.2 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,229.5 | 13,250.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,778.9 | 9,715.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 11,708.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,574.5 | 6,503.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 13,208.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,833.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,125.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,418.4 | 10,270.3 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 12,500.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,271.0 | 21,875.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 11,818.5 | 11,588.4 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,483.9 | 6,349.4 | 1.02× faster |
| arcsinh | 1,024 elements | 7,135.5 | 6,971.0 | 1.02× faster |
| arcsin | 1,024 elements | 4,432.1 | 4,319.7 | 1.03× faster |
| arctan2 | 1,024 elements | 6,872.0 | 6,697.1 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 13,208.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,053.7 | 5,891.8 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,084.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 11,709.0 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,321.8 | 5,132.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 10,000.0 | 1.04× faster |
| log1p | 1,024 elements | 4,504.3 | 4,340.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 218.1 | 209.8 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 9,979.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 9,208.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.5 | 1.05× faster |
| arccos | 1,024 elements | 4,174.1 | 3,986.4 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,661.1 | 5,391.6 | 1.05× faster |
| Array method: reshape | 1,024 elements | 142.7 | 135.9 | 1.05× faster |
| tan | 1,024 elements | 3,561.0 | 3,382.2 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,209.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 203.8 | 191.3 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,562.5 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 8,833.5 | 1.07× faster |
| sinh | 1,024 elements | 3,439.1 | 3,222.5 | 1.07× faster |
| arctan | 1,024 elements | 3,917.6 | 3,662.4 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,842.1 | 3,585.7 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,049.2 | 4,690.2 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,613.0 | 4,253.1 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,568.8 | 4,209.8 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 6,833.0 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,563.9 | 4,189.6 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.5 | 1.09× faster |
| log10 | 1,024 elements | 3,513.0 | 3,213.9 | 1.09× faster |
| exp | 1,024 elements | 2,709.9 | 2,474.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,474.3 | 4,059.5 | 1.10× faster |
| log2 | 1,024 elements | 3,251.6 | 2,949.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,500.0 | 1.10× faster |
| log | 1,024 elements | 3,193.6 | 2,892.6 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,216.3 | 11,036.7 | 1.11× faster |
| Array method: tolist | 3 elements | 110.8 | 100.1 | 1.11× faster |
| expm1 | 1,024 elements | 3,179.0 | 2,862.4 | 1.11× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,552.4 | 3,180.9 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,647.6 | 3,250.2 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,487.5 | 46,554.1 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,905.9 | 58,402.2 | 1.13× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,246.4 | 5,499.3 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 104.2 | 91.6 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,588.5 | 51,278.0 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.0 | 6,562.5 | 1.14× faster |
| sin | 1,024 elements | 2,770.9 | 2,424.3 | 1.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| sin out | 512 elements | 1,735.4 | 1,504.1 | 1.15× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,720.1 | 5,815.7 | 1.16× faster |
| cos | 1,024 elements | 2,850.2 | 2,466.5 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 89.5 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 500.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,345.1 | 37,914.3 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,223.0 | 1,036.9 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,541.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 153.2 | 129.2 | 1.19× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,084.2 | 16,026.6 | 1.19× faster |
| Array method: transpose | 3 elements | 155.0 | 130.0 | 1.19× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,649.0 | 3,030.2 | 1.20× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 106,084.1 | 87,423.9 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 98.3 | 80.4 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 106,588.4 | 87,115.5 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,602.0 | 10,934.6 | 1.24× faster |
| Array method: reshape | 3 elements | 142.8 | 114.7 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 99.8 | 80.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 89.5 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,790.6 | 10,877.6 | 1.27× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,554.3 | 2,801.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.5 | 1.27× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,601.0 | 2,799.0 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 173.8 | 134.5 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,500.8 | 4,133.6 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 362.1 | 271.5 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 697.8 | 522.3 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 106.7 | 79.4 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.7 | 101.1 | 1.35× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,668.2 | 4,182.3 | 1.36× faster |
| Array method: ravel | 3 elements | 97.2 | 71.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,618.8 | 7,731.1 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,826.6 | 4,196.1 | 1.39× faster |
| zeros | 1,024 elements | 238.7 | 171.7 | 1.39× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,790.5 | 7,732.9 | 1.40× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,259.9 | 5,912.3 | 1.40× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,854.7 | 4,187.8 | 1.40× faster |
| float64 | scalar 3 | 86.4 | 61.8 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,475.3 | 1,055.1 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 833.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.6 | 61.6 | 1.41× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,916.9 | 4,203.3 | 1.41× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,974.5 | 4,236.0 | 1.41× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,429.9 | 5,966.7 | 1.41× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,403.1 | 5,927.7 | 1.42× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 293.2 | 206.2 | 1.42× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,939.2 | 4,138.0 | 1.44× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,968.3 | 4,152.9 | 1.44× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,554.2 | 5,915.5 | 1.45× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,679.2 | 5,960.3 | 1.46× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,679.3 | 5,953.3 | 1.46× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,018.7 | 4,128.1 | 1.46× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,598.2 | 5,887.6 | 1.46× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,705.9 | 5,956.8 | 1.46× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,673.0 | 5,933.0 | 1.46× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,704.2 | 5,953.4 | 1.46× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,999.6 | 4,103.4 | 1.46× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 293.6 | 200.8 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,641.1 | 5,896.2 | 1.47× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,553.7 | 2,424.4 | 1.47× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,646.7 | 5,891.5 | 1.47× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,730.6 | 5,946.8 | 1.47× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 312.5 | 1.47× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,694.3 | 5,905.0 | 1.47× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 272.0 | 184.5 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,625.7 | 1,099.3 | 1.48× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,749.9 | 5,886.5 | 1.49× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,775.5 | 5,902.6 | 1.49× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,789.4 | 5,900.0 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 583.0 | 1.50× faster |
| nvarray | 1,024 elements | 238.5 | 158.1 | 1.51× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,371.6 | 904.8 | 1.52× faster |
| sqrt | 1,024 elements | 595.0 | 392.1 | 1.52× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 280.2 | 183.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,625.3 | 1,063.8 | 1.53× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 542.0 | 1.54× faster |
| iterable | 3 elements | 90.7 | 58.9 | 1.54× faster |
| iterable | 1,024 elements | 90.3 | 58.5 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,976.1 | 1,276.7 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,941.7 | 1,236.3 | 1.57× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 264.3 | 167.8 | 1.58× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,443.4 | 7,856.9 | 1.58× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,135.6 | 3,235.7 | 1.59× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 271.6 | 169.5 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 264.4 | 163.4 | 1.62× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 257.9 | 159.1 | 1.62× faster |
| maximum | 1,024 elements | 495.8 | 305.7 | 1.62× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 264.0 | 162.2 | 1.63× faster |
| sqrt out | 512 elements | 420.9 | 258.3 | 1.63× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,241.8 | 3,210.4 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| minimum | 1,024 elements | 495.6 | 300.6 | 1.65× faster |
| nvarray | 3 elements | 122.6 | 73.9 | 1.66× faster |
| empty | 1,024 elements | 142.4 | 85.6 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 500.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 625.0 | 1.67× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,063.5 | 6,619.6 | 1.67× faster |
| zeros | 3 elements | 122.0 | 72.0 | 1.69× faster |
| empty | 3 elements | 116.8 | 68.7 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 416.0 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,325.8 | 778.3 | 1.70× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 294.0 | 171.8 | 1.71× faster |
| sin out | 8 elements | 258.4 | 150.0 | 1.72× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 458.0 | 1.73× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,533.7 | 3,195.9 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,432.6 | 1,402.5 | 1.73× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 992.9 | 566.5 | 1.75× faster |
| Array method: copy | 1,024 elements | 339.3 | 192.9 | 1.76× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 519.1 | 294.6 | 1.76× faster |
| frombuffer.writable | 3 elements | 147.2 | 83.3 | 1.77× faster |
| Array method: flatten | 1,024 elements | 342.5 | 193.8 | 1.77× faster |
| arcsinh | 3 elements | 252.7 | 142.1 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 149.0 | 83.2 | 1.79× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,655.8 | 6,923.1 | 1.83× faster |
| concatenate | 1,024 elements | 690.0 | 377.0 | 1.83× faster |
| bitwise and | 1,024 elements | 452.9 | 245.9 | 1.84× faster |
| bitwise or | 1,024 elements | 453.3 | 246.0 | 1.84× faster |
| bitwise xor | 1,024 elements | 453.9 | 246.1 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,166.0 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,082.6 | 1,120.3 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 383.2 | 205.1 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 804.2 | 429.2 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 804.2 | 429.2 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 372.6 | 198.4 | 1.88× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 59,801.9 | 31,710.9 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,334.3 | 1,236.3 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,511.1 | 2,911.3 | 1.89× faster |
| arcsin | 3 elements | 243.1 | 128.1 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,167.0 | 1.91× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 384.1 | 200.8 | 1.91× faster |
| add | 1,024 elements | 455.7 | 238.2 | 1.91× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 97,254.9 | 50,640.5 | 1.92× faster |
| sinh | 3 elements | 241.9 | 125.9 | 1.92× faster |
| divide | 1,024 elements | 483.6 | 251.5 | 1.92× faster |
| true divide | 1,024 elements | 483.5 | 251.4 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 618.9 | 321.0 | 1.93× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 382.6 | 198.3 | 1.93× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 386.5 | 200.1 | 1.93× faster |
| arctan | 3 elements | 242.8 | 125.7 | 1.93× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 385.7 | 199.3 | 1.94× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 259.3 | 133.9 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 459.9 | 236.8 | 1.94× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 460.1 | 236.8 | 1.94× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 730.6 | 375.5 | 1.95× faster |
| right shift | 1,024 elements | 495.4 | 254.4 | 1.95× faster |
| subtract | 1,024 elements | 454.7 | 233.4 | 1.95× faster |
| integer operator.power | 3 elements, int64 | 262.7 | 134.8 | 1.95× faster |
| expm1 | 3 elements | 240.6 | 123.4 | 1.95× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 260.5 | 133.6 | 1.95× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 376.6 | 193.1 | 1.95× faster |
| operator.xor | 1,024 elements | 471.2 | 241.5 | 1.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 585.4 | 300.0 | 1.95× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.5 | 149.6 | 1.96× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,527.0 | 2,825.8 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 825.4 | 422.0 | 1.96× faster |
| size | 3 elements | 142.7 | 72.9 | 1.96× faster |
| log1p | 3 elements | 244.3 | 124.8 | 1.96× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.8 | 148.9 | 1.96× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 272.2 | 138.5 | 1.97× faster |
| size | 1,024 elements | 142.7 | 72.6 | 1.97× faster |
| ndim | 1,024 elements | 117.8 | 59.6 | 1.98× faster |
| log10 | 3 elements | 241.6 | 122.2 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 405.4 | 204.9 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,083.0 | 1.98× faster |
| log | 3 elements | 240.6 | 121.3 | 1.98× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 759.7 | 382.9 | 1.98× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 367.5 | 1.99× faster |
| ndim | 3 elements | 118.1 | 59.4 | 1.99× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 760.9 | 382.7 | 1.99× faster |
| square | 1,024 elements | 407.5 | 204.6 | 1.99× faster |
| exp | 3 elements | 239.5 | 120.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 334.0 | 2.00× faster |
| left shift | 1,024 elements | 467.1 | 233.8 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 870.6 | 435.4 | 2.00× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,538.5 | 2,769.3 | 2.00× faster |
| in-place power | 3 elements | 250.0 | 125.0 | 2.00× faster |
| log2 | 3 elements | 242.9 | 121.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 874.4 | 436.3 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 302.0 | 150.0 | 2.01× faster |
| arctan2 | 3 elements | 265.4 | 131.7 | 2.02× faster |
| Output reuse: ceil | 512 × 3, float64 | 383.5 | 189.2 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,572.6 | 773.6 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 480.7 | 236.0 | 2.04× faster |
| operator.right shift | 1,024 elements | 513.1 | 251.9 | 2.04× faster |
| where(condition): 2d | 512 × 2 | 4,433.3 | 2,175.0 | 2.04× faster |
| rint | 1,024 elements | 405.3 | 198.5 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 706.5 | 346.0 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 866.1 | 423.3 | 2.05× faster |
| Output reuse: sign | 512 × 3, float64 | 969.2 | 473.5 | 2.05× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 831.9 | 406.3 | 2.05× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 319.0 | 155.5 | 2.05× faster |
| Array method: flatten | 3 elements | 173.7 | 84.4 | 2.06× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,343.6 | 1,135.7 | 2.06× faster |
| Array method: copy | 3 elements | 169.7 | 82.2 | 2.06× faster |
| Arguments: empty like shape | 8 × 3, float64 | 263.7 | 127.7 | 2.06× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 314,684.4 | 151,890.2 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 288.9 | 139.2 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,084.0 | 2.08× faster |
| frombuffer | 3 elements | 166.9 | 80.4 | 2.08× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 318.5 | 153.2 | 2.08× faster |
| arccos | 3 elements | 235.6 | 113.3 | 2.08× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 357.6 | 171.9 | 2.08× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 286.7 | 137.8 | 2.08× faster |
| frombuffer | 1,024 elements | 167.9 | 80.5 | 2.09× faster |
| operator.left shift | 1,024 elements | 484.0 | 232.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,582.8 | 757.0 | 2.09× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 316.1 | 151.0 | 2.09× faster |
| nanmax | 1,024 elements, finite/NaN | 1,654.4 | 789.0 | 2.10× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 324.9 | 154.9 | 2.10× faster |
| bitwise invert | 1,024 elements | 404.4 | 192.7 | 2.10× faster |
| nanmin | 1,024 elements, finite/NaN | 1,658.1 | 788.4 | 2.10× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 319.0 | 151.6 | 2.10× faster |
| divmod | 1,024 elements | 5,260.9 | 2,498.3 | 2.11× faster |
| integer add | 1,024 elements, int64 | 448.2 | 212.7 | 2.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,489.5 | 1,655.4 | 2.11× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 288.3 | 136.7 | 2.11× faster |
| multiply | 1,024 elements | 455.4 | 215.9 | 2.11× faster |
| invert | 1,024 elements | 398.9 | 189.0 | 2.11× faster |
| cos | 3 elements | 235.8 | 111.7 | 2.11× faster |
| sqrt out | 8 elements | 237.5 | 112.5 | 2.11× faster |
| integer negative | 1,024 elements, int64 | 416.4 | 196.9 | 2.11× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 294.2 | 139.1 | 2.12× faster |
| tan | 3 elements | 236.2 | 111.6 | 2.12× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 286.9 | 135.3 | 2.12× faster |
| integer absolute | 1,024 elements, int64 | 406.3 | 191.3 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 405.6 | 190.9 | 2.12× faster |
| reshape | 1,024 elements | 411.2 | 193.3 | 2.13× faster |
| bitwise not | 1,024 elements | 402.5 | 189.1 | 2.13× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 784.3 | 367.8 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 541.1 | 253.5 | 2.13× faster |
| ceil | 1,024 elements | 401.7 | 188.0 | 2.14× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 322.9 | 151.1 | 2.14× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,105.9 | 1,448.4 | 2.14× faster |
| trunc | 1,024 elements | 413.2 | 192.6 | 2.15× faster |
| integer positive | 1,024 elements, int64 | 405.4 | 188.9 | 2.15× faster |
| sin | 3 elements | 234.7 | 109.2 | 2.15× faster |
| empty like | 3 elements | 181.7 | 84.5 | 2.15× faster |
| Array protocol: unpickle | 3 int64 elements | 1,865.1 | 866.4 | 2.15× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,064.2 | 6,526.2 | 2.16× faster |
| integer subtract | 1,024 elements, int64 | 447.2 | 207.5 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 723.8 | 334.6 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 917.6 | 423.8 | 2.17× faster |
| Arguments: transpose axes | 512 × 3, float64 | 325.0 | 150.0 | 2.17× faster |
| arange | 1,024 elements | 426.4 | 196.5 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 703.4 | 323.9 | 2.17× faster |
| Output reuse: sum | 512 × 3, float64 | 4,061.0 | 1,868.9 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 722.1 | 332.1 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 793.9 | 364.7 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 539.3 | 247.5 | 2.18× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 137.5 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 540.2 | 247.3 | 2.18× faster |
| negative | 1,024 elements | 408.9 | 186.8 | 2.19× faster |
| isnan | 1,024 elements | 385.3 | 175.6 | 2.19× faster |
| Array method: astype | 3 elements | 213.3 | 97.2 | 2.19× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 325.5 | 148.3 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 957.7 | 435.7 | 2.20× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 331.4 | 150.6 | 2.20× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 353.2 | 160.3 | 2.20× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 324.7 | 147.3 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 310.4 | 140.8 | 2.20× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 97,944.4 | 44,391.1 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,417.0 | 2.21× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,844.9 | 10,792.8 | 2.21× faster |
| floor | 1,024 elements | 404.8 | 183.2 | 2.21× faster |
| isinf | 1,024 elements | 387.5 | 175.2 | 2.21× faster |
| abs | 1,024 elements | 416.9 | 188.2 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 203.4 | 91.8 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,417.0 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.3 | 1,208.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,333.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 727.7 | 326.8 | 2.23× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 326.1 | 146.4 | 2.23× faster |
| copy | 1,024 elements | 439.4 | 197.2 | 2.23× faster |
| integer maximum | 1,024 elements, int64 | 506.8 | 227.4 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 746.7 | 335.0 | 2.23× faster |
| integer minimum | 1,024 elements, int64 | 507.0 | 227.2 | 2.23× faster |
| absolute | 1,024 elements | 419.0 | 187.6 | 2.23× faster |
| integer operator.subtract | 1,024 elements, int64 | 455.2 | 203.7 | 2.23× faster |
| integer floor divide | 1,024 elements, int64 | 1,598.6 | 715.3 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.0 | 4,229.5 | 2.24× faster |
| random.rand | 1,024 elements | 3,771.1 | 1,685.8 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,417.0 | 4,208.0 | 2.24× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,116.7 | 945.8 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 508.0 | 226.9 | 2.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 219.6 | 98.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,292.0 | 2.24× faster |
| Column-major output: add | 16 × 8, int64, transposed | 352.0 | 156.8 | 2.24× faster |
| Output reuse: isfinite | 512 × 3, float64 | 353.4 | 157.3 | 2.25× faster |
| fmin | 1,024 elements | 511.8 | 227.7 | 2.25× faster |
| integer less | 1,024 elements, int64 | 429.9 | 191.2 | 2.25× faster |
| Column-major output: add | 16 × 8, float64, transposed | 357.5 | 158.9 | 2.25× faster |
| integer equal | 1,024 elements, int64 | 430.7 | 191.4 | 2.25× faster |
| fmax | 1,024 elements | 512.4 | 227.7 | 2.25× faster |
| integer less equal | 1,024 elements, int64 | 431.1 | 191.2 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 287.0 | 127.2 | 2.26× faster |
| Output reuse: floor divide | 8 × 3, float64 | 467.8 | 207.3 | 2.26× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 358.7 | 158.9 | 2.26× faster |
| shape | 1,024 elements | 131.9 | 58.4 | 2.26× faster |
| concatenate | 3 elements | 392.2 | 173.6 | 2.26× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 359.0 | 158.9 | 2.26× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 358.2 | 158.3 | 2.26× faster |
| integer greater equal | 1,024 elements, int64 | 434.5 | 191.8 | 2.27× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 359.4 | 158.6 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 433.5 | 191.2 | 2.27× faster |
| power | 3 elements | 270.8 | 119.4 | 2.27× faster |
| integer operator.positive | 1,024 elements, int64 | 410.8 | 181.1 | 2.27× faster |
| shape | 3 elements | 132.1 | 58.2 | 2.27× faster |
| pow | 3 elements | 270.6 | 119.2 | 2.27× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 359.7 | 158.4 | 2.27× faster |
| integer operator.multiply | 1,024 elements, int64 | 733.6 | 322.8 | 2.27× faster |
| operator.floordiv | 1,024 elements | 1,625.4 | 712.0 | 2.28× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 354.4 | 155.2 | 2.28× faster |
| Output reuse: remainder | 8 × 3, float64 | 467.8 | 204.6 | 2.29× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 362.0 | 158.1 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 694.7 | 303.1 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 913.6 | 398.4 | 2.29× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 361.8 | 157.6 | 2.30× faster |
| where(condition): 1d | 8 elements | 258.4 | 112.5 | 2.30× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 363.5 | 158.2 | 2.30× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 338.2 | 147.0 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 717.4 | 311.8 | 2.30× faster |
| copysign | 3 elements | 262.7 | 114.1 | 2.30× faster |
| integer not equal | 1,024 elements, int64 | 440.3 | 191.2 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 966.3 | 419.6 | 2.30× faster |
| atleast 1d | 1,024 elements | 159.6 | 69.3 | 2.30× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 377.5 | 163.9 | 2.30× faster |
| atleast 1d | 3 elements | 159.3 | 69.1 | 2.31× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 388.2 | 168.3 | 2.31× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 365.0 | 158.2 | 2.31× faster |
| integer remainder | 3 elements, int64 | 254.4 | 110.2 | 2.31× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 187.5 | 2.31× faster |
| integer operator.absolute | 1,024 elements, int64 | 410.6 | 177.1 | 2.32× faster |
| integer operator.negative | 1,024 elements, int64 | 413.3 | 178.1 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 404.2 | 174.1 | 2.32× faster |
| integer operator.add | 1,024 elements, int64 | 471.7 | 203.1 | 2.32× faster |
| Arguments: tobytes order | 8 × 3, float64 | 242.3 | 104.2 | 2.33× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 369.5 | 158.9 | 2.33× faster |
| operator.divmod | 1,024 elements | 2,249.0 | 967.1 | 2.33× faster |
| integer mod | 3 elements, int64 | 254.7 | 109.2 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 375.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,250.0 | 2.33× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,619.8 | 4,978.7 | 2.33× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,553.4 | 4,944.4 | 2.34× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 358.0 | 153.2 | 2.34× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,511.0 | 4,921.9 | 2.34× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 796.4 | 340.5 | 2.34× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 932.8 | 398.7 | 2.34× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 359.5 | 153.5 | 2.34× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 360.8 | 154.0 | 2.34× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,593.3 | 4,947.7 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 729.2 | 310.9 | 2.35× faster |
| Arguments: reshape copy | 512 × 3, float64 | 904.2 | 385.4 | 2.35× faster |
| Array method: max | 1,024 elements | 466.6 | 198.8 | 2.35× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,613.4 | 4,947.5 | 2.35× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,032.9 | 2,994.9 | 2.35× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,567.5 | 4,924.5 | 2.35× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 359.9 | 153.2 | 2.35× faster |
| Array method: min | 1,024 elements | 466.8 | 198.7 | 2.35× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 542.3 | 230.8 | 2.35× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 359.1 | 152.8 | 2.35× faster |
| Column-major output: less | 16 × 8, float64, transposed | 359.7 | 153.0 | 2.35× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,606.3 | 4,935.6 | 2.35× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,568.9 | 4,918.0 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 786.5 | 334.3 | 2.35× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,583.9 | 4,923.7 | 2.35× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,569.4 | 4,914.9 | 2.35× faster |
| Output reuse: radians | 8 × 3, float64 | 219.5 | 93.1 | 2.36× faster |
| Output reuse: isinf | 512 × 3, float64 | 367.6 | 155.9 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 737.1 | 312.5 | 2.36× faster |
| rad2deg | 3 elements | 230.5 | 97.7 | 2.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 439.6 | 186.3 | 2.36× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,673.2 | 6,640.8 | 2.36× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 368.2 | 156.0 | 2.36× faster |
| integer operator.equal | 1,024 elements, int64 | 440.2 | 186.5 | 2.36× faster |
| Output reuse: signbit | 512 × 3, float64 | 324.1 | 137.3 | 2.36× faster |
| integer operator.less | 1,024 elements, int64 | 439.9 | 186.3 | 2.36× faster |
| Arguments: bincount weights | 8 elements | 330.6 | 140.0 | 2.36× faster |
| isfinite | 1,024 elements | 375.5 | 159.0 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 597.3 | 252.9 | 2.36× faster |
| count nonzero | 16,384 values, packed bool | 740.8 | 313.6 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 719.4 | 304.5 | 2.36× faster |
| Column-major output: square | 16 × 8, float64, transposed | 327.6 | 138.6 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 719.1 | 304.0 | 2.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 367.0 | 155.1 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,250.0 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 613.9 | 259.4 | 2.37× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,588.6 | 4,895.4 | 2.37× faster |
| Output reuse: divmod | 8 × 3, float64 | 754.5 | 318.7 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 442.5 | 186.9 | 2.37× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,616.0 | 4,903.7 | 2.37× faster |
| fmin.different | 1,024 elements | 493.1 | 208.1 | 2.37× faster |
| Arguments: fromiter count | 8 Python integers | 421.1 | 177.7 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 614.3 | 259.1 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 762.7 | 321.6 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 538.4 | 226.8 | 2.37× faster |
| squared length | 16,384 values, packed bool | 741.7 | 312.2 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 743.2 | 312.8 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 442.8 | 186.3 | 2.38× faster |
| array | 3 elements | 221.1 | 93.0 | 2.38× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 326.8 | 137.4 | 2.38× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.5 | 165.7 | 2.39× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 335.2 | 140.2 | 2.39× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 328.3 | 137.3 | 2.39× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 329.4 | 137.6 | 2.39× faster |
| integer divmod | 1,024 elements, int64 | 2,239.0 | 935.1 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,181.0 | 910.8 | 2.39× faster |
| fromiter | 3 elements | 355.2 | 148.1 | 2.40× faster |
| interp.periodic | 1,024 elements | 22,241.8 | 9,266.6 | 2.40× faster |
| isinf | 3 elements | 241.8 | 100.6 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 448.4 | 186.3 | 2.41× faster |
| isnan | 3 elements | 239.8 | 99.6 | 2.41× faster |
| isfinite | 3 elements | 240.4 | 99.8 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 483.3 | 200.6 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 724.0 | 300.5 | 2.41× faster |
| signbit | 1,024 elements | 356.1 | 147.7 | 2.41× faster |
| Arguments: interp period | 512 elements | 9,291.6 | 3,850.0 | 2.41× faster |
| signbit | 3 elements | 232.3 | 96.2 | 2.41× faster |
| reshape | 3 elements | 412.8 | 170.9 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 633.0 | 262.0 | 2.42× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,837.5 | 21,009.9 | 2.42× faster |
| integer floor divide | 3 elements, int64 | 254.6 | 105.2 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 256.2 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.7 | 256.2 | 2.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 412.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 1,917.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,916.0 | 2.44× faster |
| degrees | 3 elements | 230.0 | 94.4 | 2.44× faster |
| normalize | 1,024 elements | 1,459.7 | 598.7 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,958.0 | 3,666.0 | 2.44× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,724.2 | 21,160.9 | 2.44× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,012.1 | 6,132.8 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 622.4 | 253.9 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 614.9 | 250.7 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,129.1 | 9,022.1 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,666.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,604.5 | 3,500.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 709.3 | 288.1 | 2.46× faster |
| deg2rad | 3 elements | 230.1 | 93.3 | 2.47× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 324.9 | 131.7 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 493.2 | 199.9 | 2.47× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,046.9 | 6,501.0 | 2.47× faster |
| operator.divmod | 3 elements | 623.0 | 252.2 | 2.47× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,127.5 | 6,521.9 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 692.4 | 279.9 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 668.5 | 270.2 | 2.47× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 401.1 | 162.1 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 630.9 | 254.9 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 733.9 | 296.5 | 2.48× faster |
| radians | 3 elements | 230.3 | 93.0 | 2.48× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 693.0 | 279.8 | 2.48× faster |
| unravel index | 3 elements | 470.0 | 189.7 | 2.48× faster |
| transpose | 1 × 3 | 239.4 | 96.5 | 2.48× faster |
| copysign | 1,024 elements | 707.3 | 285.0 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 639.5 | 257.3 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 662.1 | 266.3 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 662.9 | 266.3 | 2.49× faster |
| empty like | 1,024 elements | 210.4 | 84.5 | 2.49× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,791.5 | 5,136.8 | 2.49× faster |
| where(condition): 1d | 512 elements | 1,089.6 | 437.5 | 2.49× faster |
| transpose | 16 × 64 | 239.5 | 96.1 | 2.49× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 690.5 | 277.0 | 2.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,988.8 | 796.9 | 2.50× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,391.5 | 557.3 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 349.6 | 140.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 353.2 | 141.3 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 630.0 | 252.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 693.4 | 277.2 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 777.5 | 310.5 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 353.2 | 141.0 | 2.50× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,821.1 | 6,712.5 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 733.7 | 292.5 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.7 | 251.0 | 2.51× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,084.2 | 6,010.3 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,687.5 | 3,458.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,916.5 | 3,937.5 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,937.5 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,162.9 | 858.7 | 2.52× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 390,802.5 | 155,056.8 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 779.5 | 308.9 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 713.7 | 282.7 | 2.52× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,479.2 | 6,124.2 | 2.53× faster |
| integer divmod | 3 elements, int64 | 611.1 | 241.6 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,163.2 | 852.5 | 2.54× faster |
| bincount | 3 elements | 240.3 | 94.7 | 2.54× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,416.5 | 3,708.0 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,450.0 | 570.8 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,164.1 | 851.9 | 2.54× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 250.5 | 98.6 | 2.54× faster |
| bitwise not | 3 elements | 232.0 | 91.3 | 2.54× faster |
| Array protocol: pickle | 3 int64 elements | 2,840.4 | 1,117.0 | 2.54× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,040.8 | 6,700.1 | 2.54× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 396.4 | 155.7 | 2.55× faster |
| logical and | 3 elements | 261.0 | 102.5 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 790.9 | 310.5 | 2.55× faster |
| column stack | 1,024 elements | 1,866.9 | 732.7 | 2.55× faster |
| integer abs | 3 elements, int64 | 233.4 | 91.6 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 792.5 | 310.9 | 2.55× faster |
| bitwise invert | 3 elements | 233.0 | 91.4 | 2.55× faster |
| round.decimals | 1,024 elements | 2,002.0 | 784.9 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.2 | 224.6 | 2.55× faster |
| invert | 3 elements | 232.5 | 91.1 | 2.55× faster |
| square | 3 elements | 239.2 | 93.7 | 2.55× faster |
| squared distance | 1,024 elements | 973.0 | 381.1 | 2.55× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,105.8 | 6,699.3 | 2.55× faster |
| minimum | 3 elements | 261.2 | 102.1 | 2.56× faster |
| around.decimals | 1,024 elements | 2,005.5 | 783.6 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,999.7 | 781.3 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 523.7 | 204.3 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 544.5 | 212.3 | 2.56× faster |
| maximum | 3 elements | 260.6 | 101.5 | 2.57× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,417.0 | 3,667.0 | 2.57× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,447.1 | 1,731.5 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 582.4 | 226.7 | 2.57× faster |
| count nonzero | 3 elements | 164.5 | 64.0 | 2.57× faster |
| hypot | 3 elements | 259.1 | 100.7 | 2.57× faster |
| integer absolute | 3 elements, int64 | 233.4 | 90.7 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,207.2 | 856.8 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.5 | 856.8 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 550.8 | 213.6 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 528.0 | 204.2 | 2.59× faster |
| 2D vector component-wise division | pre-existing rows | 262.2 | 101.4 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 719.7 | 278.3 | 2.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,027.0 | 5,808.3 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 631.5 | 243.7 | 2.59× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,894.4 | 730.8 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,621.7 | 625.5 | 2.59× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,243.7 | 5,875.0 | 2.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,052.1 | 5,791.7 | 2.60× faster |
| atleast 2d | 1,024 elements | 308.5 | 118.7 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 681.2 | 262.0 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 682.3 | 261.7 | 2.61× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 242.4 | 92.9 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,416.5 | 4,375.0 | 2.61× faster |
| atleast 2d | 3 elements | 307.4 | 117.8 | 2.61× faster |
| squared length | 128 values, packed bool | 152.4 | 58.4 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 523.5 | 200.6 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 676.4 | 259.1 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 673.8 | 258.0 | 2.61× faster |
| linalg.norm | 1,024 elements | 811.7 | 310.5 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,437.5 | 4,375.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 524.6 | 200.6 | 2.62× faster |
| isscalar | 1,024 elements | 472.9 | 180.8 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.3 | 218.4 | 2.62× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,602.0 | 612.4 | 2.62× faster |
| sign | 3 elements | 236.8 | 90.5 | 2.62× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,832.9 | 1,082.0 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 583.2 | 222.7 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.5 | 257.8 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.6 | 218.9 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 667.5 | 254.6 | 2.62× faster |
| result type | 1,024 elements | 134.5 | 51.3 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 697.3 | 265.9 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.0 | 254.6 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.6 | 219.7 | 2.63× faster |
| sign | 1,024 elements | 978.9 | 371.9 | 2.63× faster |
| integer negative | 3 elements, int64 | 231.9 | 88.1 | 2.63× faster |
| result type | 3 elements | 134.8 | 51.2 | 2.63× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,272.9 | 483.3 | 2.63× faster |
| absolute | 3 elements | 235.3 | 89.3 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.5 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.1 | 217.1 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 699.1 | 264.8 | 2.64× faster |
| rint | 3 elements | 237.1 | 89.8 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.5 | 86.5 | 2.64× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 252.4 | 95.5 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.0 | 4,333.0 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 583.0 | 220.4 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.9 | 219.9 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,479.0 | 4,333.0 | 2.65× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 794.0 | 299.4 | 2.65× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 252.5 | 95.2 | 2.65× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 384.1 | 144.6 | 2.66× faster |
| unravel index | 1,024 elements | 1,883.4 | 708.9 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 745.6 | 280.6 | 2.66× faster |
| 3D vector absolute value | pre-existing rows | 233.5 | 87.8 | 2.66× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 15,976.9 | 6,001.1 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 742.2 | 278.6 | 2.66× faster |
| diag | 32 elements | 874.7 | 328.3 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.5 | 216.5 | 2.67× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 649.6 | 243.5 | 2.67× faster |
| integer operator.remainder | 3 elements, int64 | 265.0 | 99.3 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 629.4 | 235.8 | 2.67× faster |
| isscalar | 3 elements | 476.9 | 178.6 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 583.7 | 218.4 | 2.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.6 | 129.2 | 2.67× faster |
| vstack | 1,024 elements | 1,456.7 | 544.3 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 581.5 | 217.0 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.9 | 214.5 | 2.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 391.7 | 2.68× faster |
| searchsorted | 1,024 elements | 7,974.0 | 2,974.4 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,729.5 | 4,375.0 | 2.68× faster |
| Output reuse: floor | 8 × 3, float64 | 205.4 | 76.6 | 2.68× faster |
| 2D vector absolute value | pre-existing rows | 231.2 | 86.2 | 2.68× faster |
| integer maximum | 3 elements, int64 | 255.2 | 95.1 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 702.5 | 261.7 | 2.68× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,911.5 | 4,437.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 791.0 | 2.69× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,910.7 | 4,428.0 | 2.69× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 687.8 | 255.7 | 2.69× faster |
| integer operator.power | 1,024 elements, int64 | 1,803.4 | 670.4 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,541.0 | 3,917.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 701.8 | 260.7 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 682.9 | 253.6 | 2.69× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,338.8 | 7,180.1 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 709.6 | 263.3 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.9 | 250.7 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.0 | 865.2 | 2.70× faster |
| integer minimum | 3 elements, int64 | 255.2 | 94.6 | 2.70× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 569.0 | 210.7 | 2.70× faster |
| Output reuse: mean | 512 × 3, float64 | 5,056.1 | 1,870.2 | 2.70× faster |
| abs | 3 elements | 235.7 | 87.1 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 708.8 | 261.9 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,791.5 | 4,354.5 | 2.71× faster |
| integer mod | 1,024 elements, int64 | 1,834.0 | 676.9 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,166.5 | 3,750.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 726.4 | 267.9 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,834.2 | 676.3 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,117.7 | 780.6 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.1 | 248.7 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 701.7 | 258.3 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,622.2 | 596.8 | 2.72× faster |
| sqrt | 3 elements | 227.8 | 83.7 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.6 | 230.8 | 2.72× faster |
| fabs | 3 elements | 237.5 | 87.2 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.6 | 230.3 | 2.73× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 384.6 | 141.1 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 595.5 | 218.4 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,521.0 | 4,958.5 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 630.2 | 231.1 | 2.73× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.1 | 212.6 | 2.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 698.6 | 255.9 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 626.3 | 229.3 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 585.0 | 214.0 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 585.6 | 214.2 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 792.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,303.9 | 1,207.7 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 747.7 | 273.1 | 2.74× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,057.1 | 1,116.6 | 2.74× faster |
| squeeze | 1 × 3 | 195.5 | 71.3 | 2.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.0 | 208.2 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.6 | 231.1 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,792.0 | 4,291.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,520.5 | 4,917.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 601.9 | 218.8 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.8 | 228.2 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,145.5 | 3,687.5 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,958.0 | 3,250.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,208.0 | 4,791.5 | 2.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,816.7 | 658.8 | 2.76× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,516.7 | 550.0 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 595.1 | 215.8 | 2.76× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 544.9 | 197.3 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,145.5 | 4,750.0 | 2.77× faster |
| flip | 3 elements | 263.4 | 95.0 | 2.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,750.0 | 3,875.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 4,250.0 | 2.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 597.2 | 215.2 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 316.6 | 2.78× faster |
| nonzero | 3 elements | 333.3 | 120.0 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 586.9 | 211.3 | 2.78× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 581.7 | 209.3 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 704.4 | 253.4 | 2.78× faster |
| flip | 1,024 elements | 264.1 | 94.9 | 2.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 2,972.3 | 1,067.3 | 2.78× faster |
| trunc | 3 elements | 239.5 | 86.0 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,036.4 | 730.4 | 2.79× faster |
| diagonal | 1 × 3 | 395.8 | 141.8 | 2.79× faster |
| diagonal | 32 × 32 | 395.6 | 141.7 | 2.79× faster |
| ix  | 1,024 elements | 1,292.5 | 462.8 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.3 | 204.4 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 607.7 | 217.4 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.5 | 2.80× faster |
| negative | 3 elements | 234.6 | 83.9 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.0 | 227.7 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.8 | 226.4 | 2.80× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,860.3 | 3,158.9 | 2.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 3,208.5 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.7 | 226.9 | 2.81× faster |
| operator.floordiv | 3 elements | 273.0 | 97.2 | 2.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,958.2 | 696.3 | 2.81× faster |
| integer pow | 1,024 elements, int64 | 1,815.6 | 645.0 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.8 | 225.3 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.9 | 224.8 | 2.82× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 652.5 | 231.3 | 2.82× faster |
| fmin | 3 elements | 272.0 | 96.4 | 2.82× faster |
| Arguments: reshape copy | 8 × 3, float64 | 663.8 | 235.2 | 2.82× faster |
| Output reuse: concatenate | 8 × 3, float64 | 518.8 | 183.8 | 2.82× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 564.2 | 199.6 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.3 | 882.3 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,496.1 | 882.8 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.8 | 882.5 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.9 | 882.8 | 2.83× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,144.3 | 404.4 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,496.4 | 882.2 | 2.83× faster |
| fmax | 3 elements | 272.9 | 96.4 | 2.83× faster |
| integer power | 1,024 elements, int64 | 1,816.6 | 641.1 | 2.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 250.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,019.2 | 711.9 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 707.5 | 249.4 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,376.1 | 1,188.6 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 585.1 | 205.7 | 2.84× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,667.0 | 3,042.0 | 2.85× faster |
| Array method: astype | 1,024 elements | 652.7 | 229.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 751.1 | 263.0 | 2.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.9 | 82.5 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,381.0 | 1,180.0 | 2.87× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,042.2 | 3,504.2 | 2.87× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,043.6 | 3,497.4 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,688.0 | 3,021.0 | 2.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 607.9 | 211.3 | 2.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 583.5 | 202.8 | 2.88× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 582.0 | 202.2 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 737.5 | 256.2 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,016.4 | 700.4 | 2.88× faster |
| column stack | 3 elements | 1,086.1 | 376.9 | 2.88× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 855.7 | 296.9 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,386.6 | 1,172.9 | 2.89× faster |
| logical not | 3 elements | 234.5 | 81.2 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 712.9 | 246.6 | 2.89× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 582.7 | 201.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,968.7 | 680.7 | 2.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 715.8 | 247.4 | 2.89× faster |
| arange | 3 elements | 260.2 | 89.9 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.5 | 791.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 791.0 | 2.90× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,741.4 | 3,696.8 | 2.91× faster |
| Array method: sum | 1,024 elements | 572.1 | 196.8 | 2.91× faster |
| logical xor | 3 elements | 256.7 | 88.3 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 708.0 | 243.5 | 2.91× faster |
| positive | 3 elements | 234.1 | 80.5 | 2.91× faster |
| bool | scalar 1,024 | 165.3 | 56.8 | 2.91× faster |
| Output reuse: left shift | 512 × 3, int64 | 584.4 | 200.8 | 2.91× faster |
| Output reuse: right shift | 512 × 3, int64 | 581.6 | 199.7 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,325.0 | 1,141.6 | 2.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 526.3 | 180.6 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 716.6 | 245.8 | 2.92× faster |
| integer positive | 3 elements, int64 | 234.2 | 80.2 | 2.92× faster |
| bool | scalar 3 | 165.0 | 56.5 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 427.9 | 146.5 | 2.92× faster |
| 3D vector component-wise division | pre-existing rows | 268.2 | 91.7 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 737.6 | 251.6 | 2.93× faster |
| fliplr | 3 elements | 229.3 | 78.2 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.2 | 81.9 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,272.5 | 774.7 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,442.0 | 1,173.1 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,208.0 | 4,500.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,948.4 | 663.1 | 2.94× faster |
| ix  | 3 elements | 1,296.0 | 440.3 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,776.7 | 942.7 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 792.0 | 2.95× faster |
| fliplr | 1,024 elements | 230.2 | 78.1 | 2.95× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.0 | 235.4 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.0 | 791.0 | 2.95× faster |
| around.decimals | 3 elements | 1,459.8 | 494.9 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 759.3 | 257.2 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,601.7 | 881.0 | 2.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.0 | 235.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,291.5 | 4,500.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.8 | 879.6 | 2.95× faster |
| round.decimals | 3 elements | 1,460.4 | 494.2 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.0 | 230.3 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.3 | 878.9 | 2.96× faster |
| matmul | 1,024 elements | 652.5 | 220.4 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.4 | 878.3 | 2.96× faster |
| random.uniform | 1,024 elements | 5,105.1 | 1,724.2 | 2.96× faster |
| floor | 3 elements | 234.0 | 79.0 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 879.1 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 235.7 | 79.5 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,899.8 | 2,664.2 | 2.97× faster |
| Output reuse: clip | 512 × 3, float64 | 2,134.6 | 719.6 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.0 | 228.8 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,625.0 | 4,583.5 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 724.3 | 243.5 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 693.0 | 232.1 | 2.99× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,816.7 | 5,628.6 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,839.8 | 950.2 | 2.99× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 1,833.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,834.0 | 4,292.0 | 2.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 704.1 | 235.4 | 2.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 704.1 | 235.4 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,916.0 | 4,312.5 | 3.00× faster |
| true divide | 3 elements | 251.0 | 83.8 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,879.9 | 5,635.4 | 3.00× faster |
| add | 3 elements | 257.9 | 86.1 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 238.8 | 79.6 | 3.00× faster |
| in-place power | 1,024 elements | 750.0 | 250.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 791.5 | 3.00× faster |
| dot | 1,024 elements | 506.1 | 168.6 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,645.5 | 4,542.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| divide | 3 elements | 251.3 | 83.5 | 3.01× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 595.0 | 197.7 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,187.0 | 4,375.0 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.6 | 225.9 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.7 | 229.2 | 3.02× faster |
| Arguments: searchsorted right | 512 elements | 654.2 | 216.7 | 3.02× faster |
| Output reuse: minimum | 512 × 3, float64 | 906.0 | 300.1 | 3.02× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,258.0 | 1,410.2 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 688.2 | 227.9 | 3.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,289.4 | 758.1 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.8 | 224.9 | 3.02× faster |
| logical or | 3 elements | 261.8 | 86.6 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.1 | 225.6 | 3.02× faster |
| Output reuse: maximum | 512 × 3, float64 | 907.4 | 299.9 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.2 | 228.2 | 3.03× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,716.0 | 3,207.5 | 3.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,583.7 | 852.9 | 3.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.6 | 852.9 | 3.03× faster |
| Output reuse: abs | 8 × 3, float64 | 206.5 | 68.1 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,595.1 | 855.1 | 3.03× faster |
| broadcast arrays | 1,024 elements | 739.1 | 243.5 | 3.04× faster |
| linalg.det | 32 × 32 | 4,837.8 | 1,593.7 | 3.04× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 598.4 | 197.1 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.3 | 224.3 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.4 | 227.2 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,187.5 | 4,333.0 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.8 | 228.5 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 712.0 | 233.8 | 3.05× faster |
| diag | 3 elements | 633.0 | 207.8 | 3.05× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 927.1 | 304.1 | 3.05× faster |
| Output reuse: negative | 8 × 3, float64 | 206.7 | 67.8 | 3.05× faster |
| determinant | 32 × 32 | 4,862.4 | 1,594.3 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 792.0 | 3.05× faster |
| subtract | 3 elements | 256.9 | 84.1 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,185.1 | 714.7 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,594.4 | 848.3 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 453.0 | 148.1 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 453.0 | 148.1 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,959.5 | 640.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.9 | 849.0 | 3.06× faster |
| multiply | 3 elements | 257.8 | 84.1 | 3.07× faster |
| ceil | 3 elements | 233.9 | 76.3 | 3.07× faster |
| Output reuse: logical not | 8 × 3, float64 | 211.6 | 69.0 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,791.0 | 3.07× faster |
| hstack | 1,024 elements | 1,133.3 | 368.7 | 3.07× faster |
| broadcast arrays | 3 elements | 745.3 | 242.3 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 792.0 | 3.08× faster |
| integer operator.absolute | 3 elements, int64 | 239.3 | 77.6 | 3.08× faster |
| diff | 1,024 elements | 1,321.4 | 428.5 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,562.5 | 1,479.5 | 3.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,787.5 | 579.2 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,482.9 | 802.9 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 792.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 792.0 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,485.2 | 799.5 | 3.11× faster |
| Output reuse: sign | 8 × 3, float64 | 213.3 | 68.6 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 329.7 | 105.8 | 3.12× faster |
| integer pow | 3 elements, int64 | 254.5 | 81.6 | 3.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,804.0 | 898.4 | 3.12× faster |
| integer power | 3 elements, int64 | 254.7 | 81.6 | 3.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,803.9 | 898.1 | 3.12× faster |
| floor divide | 3 elements | 266.7 | 85.4 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 722.3 | 231.1 | 3.13× faster |
| eye | 32 × 32 | 969.6 | 310.1 | 3.13× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,189.5 | 7,093.2 | 3.13× faster |
| Output reuse: nanmin | 512 × 3, float64 | 6,934.0 | 2,207.1 | 3.14× faster |
| integer add | 3 elements, int64 | 253.8 | 80.7 | 3.14× faster |
| Output reuse: invert | 8 × 3, int64 | 201.8 | 64.1 | 3.15× faster |
| inner | 1,024 elements | 611.4 | 193.5 | 3.16× faster |
| frombuffer.offset | 3 elements | 329.0 | 104.1 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 744.1 | 235.0 | 3.17× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 937.5 | 295.8 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 729.3 | 229.8 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 952.1 | 300.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 583.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 792.0 | 3.18× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,352.9 | 4,823.6 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 721.7 | 226.7 | 3.18× faster |
| hypot | 1,024 elements | 2,275.4 | 714.4 | 3.19× faster |
| distance | 1,024 elements | 1,304.3 | 409.3 | 3.19× faster |
| integer operator.positive | 3 elements, int64 | 238.1 | 74.7 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,445.5 | 766.8 | 3.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,459.0 | 770.5 | 3.19× faster |
| sort | 3 elements, non-monotonic | 526.8 | 165.0 | 3.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 351.2 | 109.9 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,317.1 | 723.6 | 3.20× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,862.6 | 3,390.9 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 3,562.5 | 3.20× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,005.4 | 2,809.6 | 3.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,417.0 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,394.6 | 434.7 | 3.21× faster |
| random.rand | 3 elements | 359.0 | 111.8 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,396.0 | 4,166.5 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 964.6 | 300.0 | 3.22× faster |
| integer less | 3 elements, int64 | 256.3 | 79.7 | 3.22× faster |
| integer not equal | 3 elements, int64 | 255.3 | 79.3 | 3.22× faster |
| Arguments: unique equal nan | 512 elements | 7,358.3 | 2,285.4 | 3.22× faster |
| integer less equal | 3 elements, int64 | 257.3 | 79.9 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,059.6 | 2,811.5 | 3.22× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 630.7 | 195.6 | 3.22× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,926.7 | 3,388.1 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 736.5 | 228.2 | 3.23× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 589.1 | 182.3 | 3.23× faster |
| integer equal | 3 elements, int64 | 255.6 | 79.0 | 3.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,385.5 | 1,045.8 | 3.24× faster |
| integer greater equal | 3 elements, int64 | 256.4 | 79.0 | 3.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,029.2 | 316.7 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,679.2 | 824.1 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.3 | 824.7 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.9 | 825.4 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,682.3 | 824.9 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,792.0 | 3,625.0 | 3.25× faster |
| array | 1,024 elements | 20,039.8 | 6,159.3 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,330.0 | 6,554.7 | 3.25× faster |
| positive | 1,024 elements | 632.6 | 194.3 | 3.26× faster |
| integer greater | 3 elements, int64 | 256.3 | 78.7 | 3.26× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 614.2 | 188.5 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,375.0 | 4,104.0 | 3.26× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,388.1 | 6,559.7 | 3.26× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 979.1 | 300.0 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,437.5 | 3,500.0 | 3.27× faster |
| 3D vector negation | pre-existing rows | 242.7 | 74.2 | 3.27× faster |
| integer multiply | 3 elements, int64 | 254.5 | 77.8 | 3.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 381.2 | 116.5 | 3.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 381.3 | 116.5 | 3.27× faster |
| cumprod | 1,024 elements | 4,389.1 | 1,341.0 | 3.27× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,016.1 | 920.8 | 3.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,394.5 | 425.0 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 690.1 | 210.3 | 3.28× faster |
| less | 3 elements | 263.2 | 80.2 | 3.28× faster |
| squared length | 1,024 elements | 521.7 | 158.9 | 3.28× faster |
| 2D vector unary plus | pre-existing rows | 245.3 | 74.7 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.0 | 816.1 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,712.7 | 825.8 | 3.28× faster |
| copy | 3 elements | 278.3 | 84.7 | 3.29× faster |
| fmin.different | 3 elements | 253.1 | 77.0 | 3.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,520.5 | 3,500.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 917.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 14,079.6 | 4,271.8 | 3.30× faster |
| not equal | 3 elements | 263.4 | 79.9 | 3.30× faster |
| bitwise xor | 3 elements | 259.5 | 78.7 | 3.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,541.5 | 3,500.0 | 3.30× faster |
| logical and | 1,024 elements | 1,057.9 | 320.8 | 3.30× faster |
| Output reuse: fmin | 8 × 3, float64 | 350.8 | 106.3 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,718.1 | 823.6 | 3.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 377.6 | 114.4 | 3.30× faster |
| integer subtract | 3 elements, int64 | 253.1 | 76.6 | 3.30× faster |
| equal | 3 elements | 262.7 | 79.5 | 3.30× faster |
| bitwise or | 3 elements | 259.5 | 78.5 | 3.31× faster |
| 3D vector unary plus | pre-existing rows | 247.2 | 74.7 | 3.31× faster |
| Output reuse: square | 8 × 3, float64 | 205.3 | 62.0 | 3.31× faster |
| Output reuse: sqrt | 8 × 3, float64 | 199.4 | 60.2 | 3.31× faster |
| less equal | 3 elements | 263.1 | 79.4 | 3.31× faster |
| bitwise and | 3 elements | 261.2 | 78.8 | 3.31× faster |
| greater equal | 3 elements | 263.7 | 79.4 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,085.0 | 326.4 | 3.32× faster |
| stack | 1,024 elements | 1,569.5 | 471.9 | 3.33× faster |
| greater | 3 elements | 263.3 | 79.1 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 834.0 | 250.0 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 3,896.0 | 3.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,182.5 | 953.2 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,938.0 | 3,875.0 | 3.34× faster |
| 2D vector negation | pre-existing rows | 247.7 | 74.1 | 3.34× faster |
| full | 1,024 elements | 636.5 | 190.4 | 3.34× faster |
| count nonzero | 1,024 elements | 502.6 | 150.3 | 3.34× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 33,489.3 | 10,005.4 | 3.35× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 938.0 | 280.1 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,209.0 | 958.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 895.5 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,141.8 | 637.2 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 917.0 | 3.36× faster |
| flatnonzero | 3 elements | 573.3 | 170.5 | 3.36× faster |
| remainder | 3 elements | 267.7 | 79.6 | 3.36× faster |
| right shift | 3 elements | 257.1 | 76.4 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,791.5 | 3,500.0 | 3.37× faster |
| Output reuse: fabs | 8 × 3, float64 | 222.4 | 66.0 | 3.37× faster |
| mod | 3 elements | 268.3 | 79.6 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,958.0 | 3,542.0 | 3.38× faster |
| Array method: prod | 3 elements | 437.4 | 129.1 | 3.39× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 209.0 | 3.39× faster |
| Output reuse: divide | 8 × 3, float64 | 338.9 | 99.9 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 3,500.0 | 3.39× faster |
| Output reuse: isinf | 8 × 3, float64 | 207.4 | 61.1 | 3.39× faster |
| vecdot | 1,024 elements | 630.8 | 185.4 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,859.7 | 2,602.9 | 3.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 207.0 | 60.8 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,857.1 | 2,600.4 | 3.41× faster |
| 3D vector component-wise multiplication | pre-existing rows | 271.9 | 79.8 | 3.41× faster |
| Array method: max | 3 elements | 373.8 | 109.6 | 3.41× faster |
| 3D vector subtraction | pre-existing rows | 267.4 | 78.3 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,890.1 | 2,597.5 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,892.4 | 2,598.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Array method: min | 3 elements | 374.8 | 109.3 | 3.43× faster |
| rollaxis | 16 × 64 | 390.2 | 113.7 | 3.43× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,034.1 | 2,048.2 | 3.43× faster |
| rollaxis | 1 × 3 | 389.0 | 113.2 | 3.44× faster |
| intp | scalar 1,024 | 194.2 | 56.5 | 3.44× faster |
| intp | scalar 3 | 195.1 | 56.6 | 3.45× faster |
| left shift | 3 elements | 261.0 | 75.6 | 3.45× faster |
| operator.matmul | 1,024 elements | 654.1 | 189.4 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 917.0 | 3.45× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 564.5 | 163.3 | 3.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,032.2 | 1,455.5 | 3.46× faster |
| eye | 2 × 2 | 674.8 | 194.7 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,765.1 | 2,817.4 | 3.47× faster |
| logical not | 1,024 elements | 633.9 | 182.8 | 3.47× faster |
| Output reuse: logical not | 512 × 3, float64 | 748.0 | 215.6 | 3.47× faster |
| int64 | scalar 1,024 | 192.1 | 55.3 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,646.0 | 1,625.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.5 | 875.0 | 3.48× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,019.3 | 1,728.7 | 3.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 207.9 | 59.7 | 3.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,292.0 | 3.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,532.3 | 2,447.5 | 3.49× faster |
| integer operator.less | 3 elements, int64 | 267.6 | 76.7 | 3.49× faster |
| not equal | 1,024 elements | 668.6 | 191.5 | 3.49× faster |
| 2D vector addition | pre-existing rows | 270.3 | 77.4 | 3.49× faster |
| 3D vector addition | pre-existing rows | 276.0 | 79.0 | 3.49× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,493.9 | 1,000.0 | 3.49× faster |
| integer operator.equal | 3 elements, int64 | 265.9 | 76.1 | 3.49× faster |
| less | 1,024 elements | 668.2 | 191.2 | 3.49× faster |
| greater | 1,024 elements | 668.9 | 191.4 | 3.49× faster |
| integer operator.not equal | 3 elements, int64 | 266.0 | 76.1 | 3.50× faster |
| equal | 1,024 elements | 668.4 | 191.2 | 3.50× faster |
| greater equal | 1,024 elements | 671.2 | 191.9 | 3.50× faster |
| less equal | 1,024 elements | 669.9 | 191.5 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 917.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,970.7 | 562.7 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,737.5 | 495.9 | 3.50× faster |
| integer operator.less equal | 3 elements, int64 | 267.9 | 76.4 | 3.51× faster |
| int64 | scalar 3 | 194.7 | 55.5 | 3.51× faster |
| vstack | 3 elements | 1,158.6 | 329.4 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,722.9 | 489.6 | 3.52× faster |
| integer operator.greater equal | 3 elements, int64 | 268.2 | 76.1 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,729.5 | 1,625.0 | 3.53× faster |
| 2D vector subtraction | pre-existing rows | 271.3 | 76.9 | 3.53× faster |
| diff | 3 elements | 1,128.2 | 319.7 | 3.53× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,021.4 | 1,139.0 | 3.53× faster |
| trace | 32 × 32 | 684.5 | 193.8 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,042.0 | 1,708.0 | 3.54× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,723.1 | 1,335.0 | 3.54× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.2 | 78.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 870.9 | 245.8 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 917.0 | 3.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,692.7 | 477.5 | 3.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,354.5 | 1,792.0 | 3.55× faster |
| Array method: prod | 1,024 elements | 1,750.9 | 493.5 | 3.55× faster |
| integer operator.greater | 3 elements, int64 | 268.6 | 75.7 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,062.5 | 1,708.0 | 3.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 200.6 | 56.4 | 3.56× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,752.7 | 492.2 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,083.5 | 1,708.0 | 3.56× faster |
| Output reuse: round | 512 × 3, float64 | 735.2 | 206.1 | 3.57× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,208.5 | 3.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,197.9 | 895.5 | 3.57× faster |
| full like | 1,024 elements | 747.9 | 209.0 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,359.1 | 938.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,667.0 | 1,583.0 | 3.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,209.6 | 895.8 | 3.58× faster |
| Output reuse: positive | 8 × 3, float64 | 210.7 | 58.8 | 3.58× faster |
| Output reuse: rint | 8 × 3, float64 | 199.1 | 55.4 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,145.5 | 1,709.0 | 3.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,365.1 | 934.9 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.7 | 693.7 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 931.2 | 258.4 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,708.5 | 1,583.5 | 3.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,165.5 | 599.9 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 542.0 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,940.9 | 536.1 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,503.7 | 690.6 | 3.63× faster |
| Array protocol: iter | 3 int64 elements | 427.6 | 117.9 | 3.63× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,118.7 | 308.4 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,508.1 | 690.1 | 3.63× faster |
| Output reuse: add | 8 × 3, float64 | 346.0 | 95.1 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 583.0 | 3.64× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,823.2 | 3,505.3 | 3.66× faster |
| logical xor | 1,024 elements | 971.1 | 265.2 | 3.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,655.8 | 997.7 | 3.66× faster |
| Output reuse: ceil | 8 × 3, float64 | 205.2 | 56.0 | 3.66× faster |
| Output reuse: positive | 512 × 3, float64 | 732.7 | 199.9 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| where | 1,024 elements | 1,047.4 | 285.4 | 3.67× faster |
| Array method: any | 3 elements | 725.5 | 197.6 | 3.67× faster |
| integer operator.add | 3 elements, int64 | 272.6 | 74.1 | 3.68× faster |
| operator.right shift | 3 elements | 275.2 | 74.8 | 3.68× faster |
| integer operator.multiply | 3 elements, int64 | 272.5 | 73.9 | 3.69× faster |
| integer operator.subtract | 3 elements, int64 | 269.0 | 72.9 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,154.1 | 583.4 | 3.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,233.3 | 6,556.2 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,591.1 | 2,322.3 | 3.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.8 | 600.0 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,549.5 | 2,308.9 | 3.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,266.6 | 6,545.8 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,250.0 | 1,416.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,353.0 | 1,173.2 | 3.71× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,222.4 | 14,332.7 | 3.71× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.4 | 73.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,270.5 | 1,416.0 | 3.72× faster |
| identity | 32 × 32 | 1,209.3 | 324.3 | 3.73× faster |
| Arguments: index tuple | 8 × 3, float64 | 917.4 | 246.0 | 3.73× faster |
| array equiv | 3 elements | 914.3 | 244.9 | 3.73× faster |
| operator.left shift | 3 elements | 277.6 | 74.2 | 3.74× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,432.3 | 382.7 | 3.74× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.5 | 72.8 | 3.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 812.5 | 3.74× faster |
| Output reuse: amax | 512 × 3, float64 | 6,452.8 | 1,721.1 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,266.7 | 337.5 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,791.5 | 1,541.0 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,729.5 | 3.76× faster |
| operator.xor | 3 elements | 278.9 | 74.2 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,568.2 | 948.6 | 3.76× faster |
| count nonzero | 128 values, packed bool | 152.7 | 40.5 | 3.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 653.2 | 173.2 | 3.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,825.0 | 483.3 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,669.8 | 3,880.6 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.5 | 688.5 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.5 | 1,542.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 792.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,479.0 | 1,708.0 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,754.1 | 6,525.0 | 3.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 566.7 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,375.0 | 1,416.0 | 3.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 343.6 | 90.5 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,709.0 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,404.1 | 1,420.8 | 3.80× faster |
| Output reuse: trunc | 8 × 3, float64 | 205.1 | 53.9 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.0 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,391.7 | 1,416.7 | 3.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.2 | 880.2 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.1 | 879.6 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.5 | 878.9 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.6 | 878.6 | 3.81× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,824.1 | 1,527.6 | 3.81× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 552,177.0 | 144,735.4 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.9 | 724.1 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.0 | 1,500.0 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.4 | 877.4 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.0 | 1,417.0 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 212.5 | 3.82× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,858.3 | 6,497.9 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,645.8 | 1,212.5 | 3.83× faster |
| in-place floor divide | 3 elements | 479.5 | 125.0 | 3.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.1 | 699.2 | 3.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 792.0 | 3.84× faster |
| array equiv | 1,024 elements | 1,362.3 | 354.7 | 3.84× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,612.5 | 679.2 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,770.5 | 1,500.0 | 3.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 661.5 | 171.9 | 3.85× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 446.1 | 115.8 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 782.3 | 202.7 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 673.8 | 174.5 | 3.86× faster |
| Arguments: take clip | 8 × 3, float64 | 692.0 | 179.1 | 3.86× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,818.4 | 7,193.4 | 3.87× faster |
| logical or | 1,024 elements | 1,057.4 | 273.1 | 3.87× faster |
| Output reuse: subtract | 8 × 3, float64 | 345.6 | 89.2 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,459.0 | 1,667.0 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,675.6 | 948.2 | 3.88× faster |
| Output reuse: multiply | 8 × 3, float64 | 346.6 | 89.4 | 3.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,356.2 | 6,533.4 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,666.0 | 1,458.5 | 3.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,493.7 | 6,558.3 | 3.89× faster |
| array equal | 3 elements | 786.6 | 202.3 | 3.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 792.0 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,883.1 | 740.2 | 3.90× faster |
| Array method: all | 1,024 elements | 1,055.8 | 271.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,030.6 | 2,827.6 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,645.7 | 2,464.2 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,646.2 | 2,464.2 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.4 | 855.1 | 3.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,339.7 | 852.2 | 3.92× faster |
| integer true divide | 3 elements, int64 | 526.9 | 134.4 | 3.92× faster |
| integer divide | 3 elements, int64 | 526.0 | 134.1 | 3.92× faster |
| interp.unordered | 3 elements | 518.2 | 132.1 | 3.92× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,644.9 | 3,478.2 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.6 | 131.4 | 3.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.9 | 852.2 | 3.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,225.1 | 821.6 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,770.5 | 959.0 | 3.93× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,693.7 | 6,529.1 | 3.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,340.0 | 848.6 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,346.7 | 849.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 792.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 791.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 444.8 | 112.5 | 3.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,828.1 | 715.0 | 3.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,797.9 | 6,520.8 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.4 | 144.4 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.4 | 169.6 | 3.96× faster |
| array equal | 1,024 elements | 1,236.4 | 312.1 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 511.4 | 128.9 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 653.6 | 164.7 | 3.97× faster |
| Arguments: index range | 512 × 3, float64 | 16,518.7 | 4,162.5 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.7 | 168.9 | 3.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,146.0 | 792.0 | 3.97× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,582.1 | 398.2 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,541.5 | 3.97× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,360.2 | 341.7 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,999.3 | 1,002.9 | 3.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,290.7 | 825.2 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 524.1 | 131.4 | 3.99× faster |
| Output reuse: minimum | 8 × 3, float64 | 353.5 | 88.6 | 3.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,002.9 | 1,003.1 | 3.99× faster |
| ones | 1,024 elements | 704.4 | 176.5 | 3.99× faster |
| Output reuse: prod | 512 × 3, float64 | 3,694.0 | 925.0 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 459.0 | 4.00× faster |
| repeat | 1,024 elements | 1,240.2 | 310.2 | 4.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 542.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,167.0 | 1,542.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,125.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 562.5 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,852.6 | 2,962.4 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 458.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 458.0 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.0 | 132.1 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,016.8 | 1,002.9 | 4.01× faster |
| ravel multi index | 3 elements | 609.0 | 151.8 | 4.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,574.6 | 1,140.2 | 4.01× faster |
| trace | 1 × 3 | 680.8 | 169.5 | 4.02× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 584.6 | 145.5 | 4.02× faster |
| Output reuse: maximum | 8 × 3, float64 | 353.2 | 87.9 | 4.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,520.5 | 875.0 | 4.02× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,619.7 | 1,396.7 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.8 | 143.6 | 4.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.4 | 143.6 | 4.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,187.5 | 791.0 | 4.03× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 684.1 | 169.6 | 4.03× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 542.0 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,187.5 | 542.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,187.5 | 541.5 | 4.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 587.6 | 145.2 | 4.05× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,825.0 | 450.0 | 4.06× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 441.6 | 108.5 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,562.5 | 875.0 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 589.5 | 144.5 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,339.6 | 15,517.6 | 4.08× faster |
| in-place mod | 1,024 elements | 2,042.0 | 500.0 | 4.08× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 442.8 | 108.4 | 4.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,212.5 | 541.6 | 4.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,791.5 | 1,417.0 | 4.09× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.5 | 1,125.0 | 4.09× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 9,906.8 | 2,419.4 | 4.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.8 | 383.4 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,921.2 | 711.9 | 4.10× faster |
| Arguments: index range | 8 × 3, float64 | 1,213.1 | 295.6 | 4.10× faster |
| Output reuse: copysign | 512 × 3, float64 | 924.7 | 225.1 | 4.11× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 615.9 | 149.9 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,167.0 | 1,500.0 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,312.5 | 1,292.0 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,187.0 | 1,500.0 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 548.9 | 133.0 | 4.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 675.8 | 163.7 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 550.4 | 133.3 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.6 | 129.3 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 669.3 | 161.5 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.6 | 161.5 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 697.8 | 168.3 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 686.5 | 165.5 | 4.15× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 696.3 | 167.8 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 552.8 | 133.2 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,711.5 | 10,746.6 | 4.16× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 524.9 | 126.1 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 433.0 | 103.9 | 4.17× faster |
| Arguments: take wrap | 8 × 3, float64 | 708.9 | 169.6 | 4.18× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 183.6 | 43.9 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 1,125.0 | 4.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,097.9 | 262.3 | 4.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,585.9 | 1,095.1 | 4.19× faster |
| round | 1,024 elements | 758.2 | 181.0 | 4.19× faster |
| around | 1,024 elements | 808.1 | 192.9 | 4.19× faster |
| 2D vector addition | indexed row, tuple as right operand | 530.2 | 126.4 | 4.19× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,581.4 | 377.0 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,333.5 | 1,270.5 | 4.20× faster |
| cumsum | 1,024 elements | 4,394.5 | 1,046.5 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 529.6 | 126.1 | 4.20× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,340.5 | 318.7 | 4.21× faster |
| squared length | 128 values, stepped bool | 200.8 | 47.7 | 4.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 518.3 | 123.0 | 4.21× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 793.9 | 187.8 | 4.23× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,779.5 | 2,778.6 | 4.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 204.8 | 48.2 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 180.0 | 42.3 | 4.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,501.5 | 822.8 | 4.26× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 609.5 | 143.2 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 692.9 | 162.4 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 693.7 | 162.4 | 4.27× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 48,711.7 | 11,400.7 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 206.4 | 48.2 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 201.2 | 46.9 | 4.29× faster |
| identity | 2 × 2 | 909.1 | 211.7 | 4.29× faster |
| interp | 3 elements | 519.0 | 120.8 | 4.30× faster |
| argmax | 1,024 elements | 1,272.4 | 295.8 | 4.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,666.5 | 1,084.0 | 4.30× faster |
| meshgrid | two 32-element vectors | 6,591.9 | 1,527.0 | 4.32× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 550.2 | 127.3 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,520.5 | 583.0 | 4.32× faster |
| 3D vector addition | indexed row, tuple as right operand | 552.2 | 127.7 | 4.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,312.5 | 1,458.0 | 4.33× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,348.2 | 311.0 | 4.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,569.3 | 823.2 | 4.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,517.9 | 2,421.5 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 203.8 | 46.9 | 4.35× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 552.6 | 127.1 | 4.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,339.2 | 767.9 | 4.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,581.9 | 822.9 | 4.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,495.0 | 802.9 | 4.35× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 542.1 | 124.4 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,541.0 | 583.0 | 4.36× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,590.3 | 823.2 | 4.36× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,782.0 | 1,553.3 | 4.37× faster |
| in-place bitwise xor | 3 elements | 459.0 | 104.5 | 4.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 560.0 | 127.3 | 4.40× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,280.2 | 1,650.0 | 4.41× faster |
| Array method: mean | 1,024 elements | 1,377.9 | 311.9 | 4.42× faster |
| Output reuse: var | 512 × 3, float64 | 12,561.4 | 2,837.2 | 4.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,724.6 | 2,422.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.5 | 583.0 | 4.43× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,802.9 | 4,690.5 | 4.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 567.9 | 127.9 | 4.44× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 757.3 | 170.2 | 4.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,349.1 | 752.6 | 4.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,633.3 | 366.7 | 4.45× faster |
| floor divide | 1,024 elements | 5,153.0 | 1,156.4 | 4.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,263.5 | 732.3 | 4.46× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,381.3 | 2,100.3 | 4.47× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,684.8 | 600.6 | 4.47× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.8 | 362.5 | 4.47× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 319.7 | 71.5 | 4.47× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 38,758.0 | 8,666.4 | 4.47× faster |
| Array protocol: iter | 1,024 int64 elements | 20,725.4 | 4,633.5 | 4.47× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,602.7 | 358.2 | 4.47× faster |
| indices | 32 × 32 | 2,088.5 | 465.9 | 4.48× faster |
| integer operator.true divide | 3 elements, int64 | 546.8 | 121.8 | 4.49× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,706.8 | 824.2 | 4.50× faster |
| Output reuse: std | 512 × 3, float64 | 13,048.0 | 2,896.8 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 670.2 | 148.6 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 669.9 | 148.4 | 4.51× faster |
| Arguments: searchsorted right | 8 elements | 615.7 | 136.1 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 619.1 | 136.7 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 614.7 | 135.7 | 4.53× faster |
| Output reuse: not equal | 512 × 3, float64 | 898.9 | 198.4 | 4.53× faster |
| Arguments: full like shape | 8 × 3, float64 | 785.4 | 173.2 | 4.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,578.9 | 568.7 | 4.53× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 820.2 | 180.5 | 4.54× faster |
| divmod | 3 elements | 614.3 | 135.1 | 4.55× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,993.5 | 877.7 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 623.4 | 137.0 | 4.55× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,601.6 | 5,398.6 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 623.4 | 136.7 | 4.56× faster |
| Arguments: ones like shape | 8 × 3, float64 | 778.9 | 170.4 | 4.57× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 727.3 | 158.8 | 4.58× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,314.7 | 1,159.8 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,608.2 | 568.7 | 4.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,612.0 | 568.7 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 541.5 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 619.5 | 134.1 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 619.6 | 134.1 | 4.62× faster |
| ptp | 1,024 elements | 1,504.3 | 324.6 | 4.63× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,933.3 | 2,783.3 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,925.0 | 1,058.3 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 615.2 | 131.7 | 4.67× faster |
| Arguments: var correction | 512 × 3, float64 | 12,879.1 | 2,756.2 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 444.0 | 95.0 | 4.67× faster |
| 2D vector addition | existing row, tuple as left operand | 445.6 | 95.3 | 4.68× faster |
| ones like | 1,024 elements | 868.9 | 185.7 | 4.68× faster |
| 2D vector subtraction | existing row, tuple as left operand | 442.8 | 94.6 | 4.68× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,516.7 | 537.5 | 4.68× faster |
| vecdot | 3 elements | 479.2 | 102.3 | 4.68× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.4 | 95.7 | 4.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,139.6 | 456.1 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 614.7 | 131.0 | 4.69× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,343.9 | 1,138.3 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 614.9 | 130.9 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,542.0 | 541.0 | 4.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,720.8 | 1,429.1 | 4.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,866.7 | 2,733.4 | 4.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,047.0 | 858.9 | 4.71× faster |
| bincount | 1,024 elements | 1,528.7 | 324.1 | 4.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,410.8 | 722.7 | 4.72× faster |
| prod | 1,024 elements | 2,121.2 | 449.4 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 451.7 | 95.6 | 4.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.9 | 95.4 | 4.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,270.5 | 479.5 | 4.74× faster |
| full | 3 elements | 485.0 | 102.3 | 4.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 562.5 | 4.74× faster |
| Arguments: fromiter count | 512 Python integers | 5,995.8 | 1,264.5 | 4.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,204.1 | 464.6 | 4.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,036.6 | 850.6 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 166.5 | 4.75× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,437.5 | 2,825.0 | 4.76× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,327.1 | 2,800.0 | 4.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,077.1 | 856.3 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.6 | 92.3 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,403.8 | 713.5 | 4.77× faster |
| Arguments: std correction | 512 × 3, float64 | 13,358.3 | 2,800.0 | 4.77× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,833.0 | 2,898.1 | 4.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,515.6 | 736.3 | 4.77× faster |
| Output reuse: less | 512 × 3, float64 | 900.7 | 188.6 | 4.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,090.0 | 856.4 | 4.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,076.8 | 852.2 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.7 | 91.8 | 4.80× faster |
| matmul | 3 elements | 513.0 | 106.7 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 667.0 | 4.81× faster |
| broadcast shapes | 3 elements | 759.1 | 157.5 | 4.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,256.0 | 882.8 | 4.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,368.7 | 491.2 | 4.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 583.0 | 4.82× faster |
| moveaxis | 1 × 3 | 1,537.7 | 318.6 | 4.83× faster |
| broadcast shapes | 1,024 elements | 756.8 | 156.8 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 816.6 | 168.7 | 4.84× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 719.6 | 148.4 | 4.85× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,097.6 | 8,475.3 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 166.6 | 4.85× faster |
| moveaxis | 16 × 64 | 1,545.9 | 318.3 | 4.86× faster |
| full like | 3 elements | 592.6 | 122.0 | 4.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,783.3 | 983.3 | 4.86× faster |
| where | 3 elements | 521.0 | 107.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 722.2 | 148.3 | 4.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 500.0 | 4.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,422.7 | 2,137.4 | 4.88× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 18,865.5 | 3,863.3 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 520.5 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.5 | 97.1 | 4.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,314.1 | 881.8 | 4.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 897.2 | 183.3 | 4.89× faster |
| Output reuse: greater | 512 × 3, float64 | 900.7 | 183.6 | 4.91× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 629.5 | 128.3 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 467.2 | 95.2 | 4.91× faster |
| Output reuse: equal | 512 × 3, float64 | 898.1 | 183.0 | 4.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 916.5 | 4.91× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,311.5 | 267.0 | 4.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 458.0 | 4.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 900.7 | 183.3 | 4.91× faster |
| 3D vector addition | existing row, tuple as right operand | 475.3 | 96.7 | 4.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,458.0 | 500.0 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 473.7 | 96.3 | 4.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 1,667.0 | 4.92× faster |
| zeros like | 1,024 elements | 800.6 | 162.5 | 4.93× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 1,708.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.6 | 719.4 | 4.94× faster |
| argsort | 64 × 64, bool, strided axis 0 | 29,789.9 | 6,034.5 | 4.94× faster |
| Array method: sum | 3 elements | 378.2 | 76.6 | 4.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.3 | 94.0 | 4.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,240.9 | 251.1 | 4.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,122.9 | 429.2 | 4.95× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 677,957.6 | 136,894.8 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 916.5 | 4.96× faster |
| Arguments: bincount weights | 512 elements | 1,604.1 | 323.0 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 469.0 | 94.4 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 473.7 | 95.3 | 4.97× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,854.0 | 1,979.5 | 4.98× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,770.5 | 958.0 | 4.98× faster |
| fromiter | 1,024 elements | 11,797.5 | 2,368.6 | 4.98× faster |
| all | 1,024 elements | 1,454.7 | 291.4 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 566.9 | 112.9 | 5.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,640.6 | 724.0 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.8 | 93.0 | 5.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,958.0 | 1,979.5 | 5.03× faster |
| mod | 1,024 elements | 5,227.5 | 1,039.0 | 5.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 604.5 | 5.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,937.5 | 583.0 | 5.04× faster |
| remainder | 1,024 elements | 5,238.7 | 1,038.7 | 5.04× faster |
| stack | 3 elements | 1,221.0 | 241.2 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 312.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 312.5 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,599.0 | 1,892.3 | 5.07× faster |
| Output reuse: hypot | 8 × 3, float64 | 388.3 | 76.2 | 5.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,505.0 | 880.7 | 5.12× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 18,853.4 | 3,685.7 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 664.4 | 129.6 | 5.13× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.0 | 625.0 | 5.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,909.7 | 761.7 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,851.0 | 2,890.9 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 664.7 | 129.2 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 542.0 | 5.15× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 137.5 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 542.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,570.3 | 884.9 | 5.16× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,025.0 | 5,808.3 | 5.17× faster |
| repeat | 3 elements | 565.0 | 109.1 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 562.5 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,812.5 | 542.0 | 5.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,370.6 | 648.9 | 5.19× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,581.7 | 304.4 | 5.20× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 312.8 | 60.1 | 5.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,174.3 | 417.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,562.5 | 875.0 | 5.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 583.0 | 5.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 583.0 | 5.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,521.0 | 291.0 | 5.23× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,578.2 | 301.8 | 5.23× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,593.4 | 304.3 | 5.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,769.5 | 528.2 | 5.24× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,588.8 | 303.0 | 5.24× faster |
| sum | 1,024 elements | 1,039.3 | 198.1 | 5.25× faster |
| integer divide | 1,024 elements, int64 | 1,571.6 | 299.4 | 5.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,777.2 | 527.9 | 5.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,649.7 | 882.5 | 5.27× faster |
| Output reuse: stack | 8 × 3, float64 | 1,447.4 | 274.7 | 5.27× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| integer operator.matmul | 3 elements, int64 | 484.8 | 91.6 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,625.0 | 5,768.7 | 5.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,312.2 | 623.0 | 5.32× faster |
| clip | 1,024 elements | 1,881.0 | 353.6 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,333.5 | 437.5 | 5.33× faster |
| integer true divide | 1,024 elements, int64 | 1,576.9 | 295.2 | 5.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 584.0 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,791.0 | 5.35× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,008.3 | 6,162.5 | 5.36× faster |
| flatnonzero | 1,024 elements | 2,583.3 | 481.8 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| Output reuse: equal | 8 × 3, float64 | 357.4 | 66.4 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 270.5 | 5.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 270.5 | 5.39× faster |
| nonzero | 1,024 elements | 2,336.3 | 433.1 | 5.39× faster |
| Output reuse: not equal | 8 × 3, float64 | 357.4 | 66.2 | 5.40× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,283.0 | 1,533.4 | 5.40× faster |
| Output reuse: greater equal | 8 × 3, float64 | 358.7 | 66.2 | 5.42× faster |
| Output reuse: less equal | 8 × 3, float64 | 358.2 | 66.1 | 5.42× faster |
| 2D vector cross product | pre-existing rows | 302.4 | 55.8 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.5 | 292.0 | 5.42× faster |
| Output reuse: greater | 8 × 3, float64 | 359.0 | 66.2 | 5.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 653.8 | 120.4 | 5.43× faster |
| Output reuse: less | 8 × 3, float64 | 358.4 | 66.0 | 5.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 438.8 | 80.7 | 5.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,215.7 | 223.5 | 5.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,348.1 | 247.4 | 5.45× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,566.7 | 287.5 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 458.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 458.0 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 541.5 | 5.46× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,402.1 | 6,106.2 | 5.47× faster |
| random.randint | 1,024 elements | 8,389.4 | 1,531.9 | 5.48× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 544.5 | 99.2 | 5.49× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 436.5 | 79.4 | 5.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.0 | 833.5 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 438.8 | 79.8 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,552.6 | 281.7 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,285.3 | 956.1 | 5.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,800.0 | 506.3 | 5.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,770.5 | 500.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,541.0 | 458.5 | 5.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,447.4 | 261.0 | 5.55× faster |
| meshgrid | two 3-element vectors | 5,859.5 | 1,056.6 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 458.0 | 5.55× faster |
| amax | 1,024 elements | 912.5 | 164.4 | 5.55× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,336.7 | 961.4 | 5.55× faster |
| amin | 1,024 elements | 910.6 | 163.9 | 5.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.3 | 379.2 | 5.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 583.0 | 5.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 291.5 | 5.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,792.0 | 500.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 291.0 | 5.58× faster |
| interp.unordered | 1,024 elements | 52,039.5 | 9,309.5 | 5.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.1 | 366.7 | 5.60× faster |
| broadcast to | 1,024 elements | 1,390.3 | 248.4 | 5.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,453.5 | 259.6 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,637.3 | 649.6 | 5.60× faster |
| broadcast to | 3 elements | 1,383.4 | 246.9 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 416.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.0 | 416.0 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 542.0 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| argwhere | 1,024 elements | 3,763.7 | 669.5 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 133.3 | 5.63× faster |
| Array method: any | 1,024 elements | 1,120.9 | 199.2 | 5.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,875.0 | 5.64× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,258.4 | 400.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 125.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,218.8 | 741.5 | 5.69× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,666.7 | 643.8 | 5.70× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 125.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 416.0 | 5.71× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,164.6 | 554.2 | 5.71× faster |
| linspace: dtype=float64 | 512 samples | 2,985.4 | 520.9 | 5.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,197.6 | 732.4 | 5.73× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,601.9 | 802.1 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.8 | 581.4 | 5.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,033.3 | 350.0 | 5.81× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 329.4 | 56.6 | 5.82× faster |
| tile | 1,024 elements | 1,849.2 | 317.4 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 375.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,679.2 | 287.5 | 5.84× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,619.3 | 9,681.0 | 5.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 459.0 | 5.86× faster |
| rad2deg | 1,024 elements | 1,272.0 | 217.2 | 5.86× faster |
| array split | 1,024 elements | 3,460.4 | 590.3 | 5.86× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,132.4 | 534.0 | 5.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 458.0 | 5.87× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 328.8 | 56.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 500.0 | 5.88× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,814.5 | 308.3 | 5.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,331.1 | 225.6 | 5.90× faster |
| split | 1,024 elements | 3,797.9 | 643.1 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.0 | 458.0 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 458.0 | 5.91× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 423.5 | 71.6 | 5.91× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.0 | 250.0 | 5.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,209.3 | 204.4 | 5.92× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 423.1 | 71.5 | 5.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 411.7 | 69.4 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 667.0 | 5.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 409.7 | 68.9 | 5.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 973.3 | 163.6 | 5.95× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 975.1 | 163.7 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 6,447.5 | 1,081.9 | 5.96× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,488.2 | 2,263.0 | 5.96× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,199.9 | 201.0 | 5.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 412.4 | 69.0 | 5.98× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 83.5 | 5.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 459.0 | 5.99× faster |
| radians | 1,024 elements | 1,271.6 | 212.0 | 6.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,675.0 | 279.2 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| expand dims | 1,024 elements | 904.0 | 150.5 | 6.01× faster |
| searchsorted | 3 elements | 571.9 | 95.2 | 6.01× faster |
| operator.matmul | 3 elements | 500.7 | 83.3 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 438.5 | 72.9 | 6.02× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 434.9 | 72.3 | 6.02× faster |
| inner | 3 elements | 470.6 | 78.2 | 6.02× faster |
| degrees | 1,024 elements | 1,272.6 | 211.3 | 6.02× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,323.6 | 219.4 | 6.03× faster |
| expand dims | 3 elements | 909.9 | 150.8 | 6.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,974.9 | 657.6 | 6.04× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,981.2 | 1,154.1 | 6.05× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 933.3 | 154.1 | 6.06× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 438.1 | 72.3 | 6.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.6 | 275.0 | 6.06× faster |
| hstack | 3 elements | 817.9 | 134.8 | 6.07× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 438.8 | 72.3 | 6.07× faster |
| deg2rad | 1,024 elements | 1,272.2 | 209.1 | 6.08× faster |
| argsort | 3 elements, non-monotonic | 734.7 | 120.0 | 6.12× faster |
| Output reuse: stack | 512 × 3, float64 | 5,968.1 | 974.4 | 6.12× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 699.4 | 113.9 | 6.14× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,426.0 | 232.1 | 6.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,205.7 | 196.0 | 6.15× faster |
| around | 3 elements | 618.7 | 100.4 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 250.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 250.0 | 6.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.5 | 375.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| isneginf | 1,024 elements | 1,145.7 | 185.7 | 6.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,429.2 | 393.7 | 6.17× faster |
| Array method: mean | 3 elements | 1,189.8 | 192.7 | 6.17× faster |
| take | 3 elements | 600.8 | 97.3 | 6.17× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,348.3 | 4,589.7 | 6.18× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,314.8 | 374.0 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,925.1 | 956.7 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,925.8 | 956.4 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,301.9 | 209.8 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 880.0 | 141.8 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,644.1 | 11,689.8 | 6.21× faster |
| split | 3 elements | 3,307.9 | 531.1 | 6.23× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,709.7 | 434.0 | 6.24× faster |
| array split | 3 elements | 2,990.5 | 478.6 | 6.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 250.0 | 6.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,710.4 | 273.0 | 6.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 625.0 | 6.27× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,258.1 | 677.7 | 6.28× faster |
| argmax | 3 elements | 607.4 | 96.5 | 6.29× faster |
| argmin | 3 elements | 603.6 | 95.8 | 6.30× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,791.6 | 1,550.0 | 6.32× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.3 | 50.8 | 6.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 250.0 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 312.5 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 250.0 | 6.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 410.0 | 64.4 | 6.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,243.7 | 195.3 | 6.37× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,079.2 | 483.3 | 6.37× faster |
| Output reuse: right shift | 8 × 3, int64 | 411.1 | 64.5 | 6.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 209.0 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 209.0 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 209.0 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 209.0 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 208.5 | 6.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 208.0 | 6.41× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,044.0 | 161.3 | 6.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,480.8 | 536.7 | 6.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,486.6 | 536.6 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 250.0 | 6.50× faster |
| linspace: dtype=int64 | 512 samples | 3,745.8 | 575.0 | 6.51× faster |
| isclose | 1,024 elements | 9,587.5 | 1,469.3 | 6.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 840.0 | 127.9 | 6.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,187.5 | 333.0 | 6.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 838.9 | 127.6 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| diagflat | 32 elements | 2,486.9 | 376.1 | 6.61× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,670.9 | 1,158.3 | 6.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 459.0 | 6.63× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,468.0 | 1,277.0 | 6.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 857.1 | 129.1 | 6.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,120.8 | 770.8 | 6.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 860.0 | 129.1 | 6.66× faster |
| fabs | 1,024 elements | 1,270.1 | 190.4 | 6.67× faster |
| dot | 3 elements | 363.6 | 54.5 | 6.67× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,197.9 | 329.2 | 6.68× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 292.0 | 6.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,166.7 | 322.9 | 6.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,539.5 | 375.0 | 6.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 312.5 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.5 | 666.0 | 6.79× faster |
| mean | 1,024 elements | 1,552.8 | 228.6 | 6.79× faster |
| 3D vector dot product | pre-existing rows | 363.5 | 53.5 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,563.9 | 229.5 | 6.81× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,556.1 | 227.5 | 6.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 809.4 | 118.2 | 6.85× faster |
| ones | 3 elements | 538.8 | 78.4 | 6.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 830.4 | 120.8 | 6.87× faster |
| 2D vector dot product | pre-existing rows | 362.8 | 52.7 | 6.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 416.5 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,062.5 | 875.0 | 6.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,625.0 | 667.0 | 6.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,681.8 | 242.4 | 6.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,538.4 | 653.6 | 6.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,046.6 | 725.6 | 6.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,071.5 | 154.0 | 6.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 292.0 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 375.0 | 7.00× faster |
| round | 3 elements | 586.3 | 83.7 | 7.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,681.5 | 240.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,216.1 | 172.5 | 7.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 500.0 | 7.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 500.0 | 7.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,062.5 | 291.0 | 7.09× faster |
| Arguments: unique options | 512 elements | 19,831.2 | 2,793.7 | 7.10× faster |
| Arguments: take clip | 512 × 3, float64 | 4,383.4 | 616.7 | 7.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 375.0 | 7.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.0 | 250.0 | 7.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 625.0 | 7.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 625.0 | 7.20× faster |
| unique: return index | 8 elements | 2,610.4 | 362.5 | 7.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| squared length | 3 elements | 382.8 | 53.0 | 7.22× faster |
| ones like | 3 elements | 706.7 | 97.7 | 7.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,348.6 | 462.1 | 7.25× faster |
| Output reuse: all | 512 × 3, float64 | 4,351.5 | 598.7 | 7.27× faster |
| Output reuse: sum | 8 × 3, float64 | 1,092.6 | 150.2 | 7.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 209.0 | 7.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,440.8 | 472.7 | 7.28× faster |
| linspace: dtype=bool | 512 samples | 3,400.0 | 466.6 | 7.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,058.6 | 689.0 | 7.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 363.9 | 49.5 | 7.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,058.2 | 687.5 | 7.36× faster |
| 3D vector squared length | pre-existing rows | 383.7 | 52.0 | 7.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 399.1 | 54.0 | 7.39× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.4 | 54.0 | 7.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 208.0 | 7.41× faster |
| vector norm: ord=1, axis=0 | 8 elements | 929.1 | 125.0 | 7.43× faster |
| argmin | 1,024 elements | 1,276.9 | 170.5 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 417.0 | 7.49× faster |
| 2D vector squared length | pre-existing rows | 384.9 | 51.3 | 7.50× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 167,797.1 | 22,348.5 | 7.51× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 416.0 | 7.51× faster |
| outer | 3 elements | 1,057.7 | 140.3 | 7.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,448.6 | 457.0 | 7.55× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,123.3 | 148.6 | 7.56× faster |
| allclose | 1,024 elements | 10,597.8 | 1,399.6 | 7.57× faster |
| unique: return index | 512 elements | 13,652.1 | 1,800.0 | 7.58× faster |
| linspace: dtype=int64 | 8 samples | 2,975.0 | 391.7 | 7.60× faster |
| linspace: dtype=float64 | 8 samples | 2,575.0 | 337.5 | 7.63× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,829.2 | 1,550.0 | 7.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,533.9 | 724.0 | 7.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 552.4 | 72.0 | 7.67× faster |
| Array protocol: contains | 1,024 int64 elements | 1,151.9 | 149.7 | 7.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,557.3 | 720.9 | 7.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,515.9 | 585.1 | 7.72× faster |
| cumsum | 3 elements | 842.8 | 109.1 | 7.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.5 | 458.0 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 375.0 | 7.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 375.0 | 7.78× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 32,801.9 | 4,213.2 | 7.79× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,701.6 | 860.7 | 7.79× faster |
| Arguments: interp period | 8 elements | 5,303.0 | 679.4 | 7.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 250.0 | 7.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 250.0 | 7.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 250.0 | 7.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 541.0 | 7.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 167.0 | 7.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 375.0 | 7.89× faster |
| isposinf | 1,024 elements | 1,467.8 | 185.4 | 7.92× faster |
| Output reuse: prod | 8 × 3, float64 | 1,055.0 | 133.0 | 7.93× faster |
| random.uniform | 3 elements | 1,072.0 | 135.0 | 7.94× faster |
| Output reuse: amax | 8 × 3, float64 | 1,139.1 | 142.9 | 7.97× faster |
| Output reuse: round | 8 × 3, float64 | 556.5 | 69.8 | 7.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,443.6 | 180.6 | 7.99× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 566,593.2 | 70,741.4 | 8.01× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,729.5 | 1,459.0 | 8.04× faster |
| take | 1,024 elements | 2,907.7 | 360.1 | 8.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,020.5 | 250.0 | 8.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,458.3 | 304.1 | 8.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 520.5 | 8.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,014.6 | 2,595.8 | 8.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,068.3 | 254.1 | 8.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,452.1 | 300.0 | 8.17× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,193.8 | 145.8 | 8.19× faster |
| outer | 1,024 elements | 8,574.4 | 1,043.0 | 8.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,803.7 | 462.6 | 8.22× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,621.7 | 197.1 | 8.23× faster |
| var | 1,024 elements | 5,162.9 | 626.4 | 8.24× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,800.0 | 339.6 | 8.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 333.0 | 8.26× faster |
| linspace: endpoint=False | 512 samples | 2,618.8 | 316.6 | 8.27× faster |
| std | 1,024 elements | 5,430.0 | 655.6 | 8.28× faster |
| isneginf | 3 elements | 808.5 | 97.3 | 8.31× faster |
| squared distance | 3 elements | 636.0 | 76.3 | 8.34× faster |
| linspace: retstep=True | 512 samples | 2,816.6 | 337.5 | 8.35× faster |
| cross | 1,024 × 3 | 14,929.8 | 1,786.5 | 8.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 208.0 | 8.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 208.0 | 8.41× faster |
| 3D vector squared distance | pre-existing rows | 636.4 | 75.5 | 8.43× faster |
| linspace: dtype=bool | 8 samples | 2,741.7 | 325.0 | 8.44× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 293,042.8 | 34,722.0 | 8.44× faster |
| cumprod | 3 elements | 802.9 | 95.0 | 8.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 417.0 | 8.49× faster |
| indices | 2 × 2 | 1,517.4 | 178.6 | 8.50× faster |
| zeros like | 3 elements | 640.9 | 75.4 | 8.50× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,387.5 | 633.3 | 8.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,683.8 | 197.5 | 8.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,748.2 | 438.0 | 8.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 167.0 | 8.61× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,077.0 | 125.0 | 8.62× faster |
| 2D vector squared distance | pre-existing rows | 627.1 | 72.7 | 8.63× faster |
| Output reuse: amin | 8 × 3, float64 | 1,146.8 | 132.8 | 8.64× faster |
| diagflat | 3 elements | 2,194.4 | 253.7 | 8.65× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 393.2 | 45.1 | 8.72× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 392.7 | 45.0 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 167.0 | 8.74× faster |
| linspace: retstep=True | 8 samples | 2,406.2 | 275.0 | 8.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,687.5 | 1,333.5 | 8.76× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,718.6 | 650.1 | 8.80× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,012.7 | 115.0 | 8.81× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 208.0 | 8.81× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,931.4 | 1,463.0 | 8.84× faster |
| Output reuse: all | 8 × 3, float64 | 1,089.2 | 123.2 | 8.84× faster |
| Output reuse: any | 8 × 3, float64 | 1,089.6 | 123.2 | 8.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 946.7 | 106.9 | 8.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 333.5 | 8.87× faster |
| linspace: endpoint=False | 8 samples | 2,220.8 | 250.0 | 8.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,333.0 | 375.0 | 8.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.0 | 375.0 | 8.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 209.0 | 8.97× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 810.1 | 90.2 | 8.98× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,283.6 | 142.7 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 208.0 | 9.01× faster |
| Output reuse: any | 512 × 3, float64 | 4,033.9 | 446.4 | 9.04× faster |
| ptp | 3 elements | 1,320.5 | 146.0 | 9.04× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,512.5 | 608.4 | 9.06× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,096.9 | 231.1 | 9.07× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,750.0 | 2,166.7 | 9.12× faster |
| any | 3 elements | 1,075.1 | 117.7 | 9.13× faster |
| interp.periodic | 3 elements | 5,382.4 | 588.6 | 9.14× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,289.9 | 140.3 | 9.19× faster |
| distance | 3 elements | 951.4 | 102.7 | 9.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 862.7 | 92.7 | 9.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 250.0 | 9.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 292.0 | 9.35× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,076.4 | 114.5 | 9.40× faster |
| prod | 3 elements | 835.8 | 88.9 | 9.40× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,154.0 | 122.7 | 9.41× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,902.3 | 307.3 | 9.44× faster |
| 3D vector distance | pre-existing rows | 949.9 | 100.4 | 9.46× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 129,976.9 | 13,726.8 | 9.47× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,089.0 | 114.7 | 9.49× faster |
| Output reuse: logical xor | 8 × 3, float64 | 865.1 | 90.9 | 9.52× faster |
| linspace | 1,024 elements | 2,938.5 | 308.0 | 9.54× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,170.9 | 227.1 | 9.56× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,422.4 | 148.5 | 9.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,118.8 | 220.9 | 9.59× faster |
| nansum | 1,024 elements, finite/NaN | 4,096.5 | 427.0 | 9.59× faster |
| Array method: all | 3 elements | 640.9 | 66.5 | 9.64× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,379.3 | 1,178.0 | 9.66× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,508.2 | 155.8 | 9.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,517.0 | 155.8 | 9.74× faster |
| 2D vector distance | pre-existing rows | 948.0 | 96.9 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,146.0 | 625.0 | 9.83× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,075.0 | 312.5 | 9.84× faster |
| Output reuse: take | 512 × 3, float64 | 3,773.5 | 381.2 | 9.90× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,516.8 | 152.9 | 9.92× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,144.0 | 114.2 | 10.02× faster |
| Output reuse: logical or | 8 × 3, float64 | 863.1 | 86.1 | 10.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,187.5 | 417.0 | 10.04× faster |
| clip | 3 elements | 1,156.4 | 115.0 | 10.06× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 98,698.9 | 9,805.1 | 10.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.5 | 604.5 | 10.10× faster |
| Output reuse: take | 8 × 3, float64 | 963.6 | 95.1 | 10.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 417.0 | 10.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,279.2 | 1,204.1 | 10.20× faster |
| roll | 1,024 elements | 3,451.5 | 337.1 | 10.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,417.0 | 625.0 | 10.27× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,601.9 | 155.2 | 10.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,479.5 | 625.0 | 10.37× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,552.5 | 149.7 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 11,993.7 | 1,147.9 | 10.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,022.9 | 1,150.0 | 10.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 167.0 | 10.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 604.5 | 10.68× faster |
| isposinf | 3 elements | 1,024.8 | 95.5 | 10.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,614.9 | 149.4 | 10.81× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,615.2 | 149.4 | 10.81× faster |
| linalg.norm | 3 elements | 672.2 | 62.0 | 10.84× faster |
| amax | 3 elements | 819.3 | 75.3 | 10.88× faster |
| sum | 3 elements | 846.6 | 77.5 | 10.92× faster |
| amin | 3 elements | 818.5 | 74.1 | 11.05× faster |
| 3D vector length (norm) | pre-existing rows | 671.9 | 60.8 | 11.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,312.5 | 208.0 | 11.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,591.9 | 142.9 | 11.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,235.4 | 645.8 | 11.20× faster |
| 2D vector length (norm) | pre-existing rows | 671.9 | 59.9 | 11.22× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,020.5 | 90.4 | 11.29× faster |
| squared length | 16,384 values, stepped bool | 5,362.0 | 474.4 | 11.30× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,668.3 | 406.5 | 11.48× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,304.2 | 4,197.0 | 11.51× faster |
| random.randint | 3 elements | 2,171.8 | 188.3 | 11.53× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,217.1 | 105.2 | 11.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,555.0 | 133.6 | 11.64× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,010.4 | 85.8 | 11.78× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,483.3 | 125.0 | 11.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,929.2 | 1,231.2 | 12.13× faster |
| interp | 1,024 elements | 4,954.5 | 406.8 | 12.18× faster |
| mean | 3 elements | 1,351.9 | 109.9 | 12.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 250.0 | 12.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,729.5 | 458.0 | 12.51× faster |
| any | 1,024 elements | 1,456.2 | 116.2 | 12.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 458.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| all | 3 elements | 1,041.3 | 81.4 | 12.79× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,892.7 | 147.7 | 12.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 250.0 | 12.83× faster |
| linalg.det | 3 × 3 | 1,423.0 | 110.5 | 12.88× faster |
| Output reuse: mean | 8 × 3, float64 | 1,962.0 | 151.5 | 12.95× faster |
| determinant | 3 × 3 | 1,432.0 | 110.5 | 12.96× faster |
| sum | 128 values, packed bool | 1,207.4 | 91.2 | 13.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,169.1 | 163.7 | 13.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,084.0 | 458.0 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,104.5 | 458.0 | 13.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.5 | 250.0 | 13.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,189.1 | 163.9 | 13.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 749.4 | 55.8 | 13.43× faster |
| Output reuse: clip | 8 × 3, float64 | 1,140.6 | 84.9 | 13.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,167.0 | 458.0 | 13.47× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,822.9 | 2,287.5 | 13.47× faster |
| sum | 16,384 values, packed bool | 4,642.7 | 344.0 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.5 | 458.0 | 13.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,697.5 | 125.1 | 13.57× faster |
| argwhere | 3 elements | 1,263.4 | 92.9 | 13.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,845.9 | 135.4 | 13.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,708.0 | 417.0 | 13.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,966.7 | 2,258.4 | 13.71× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,457.5 | 105.0 | 13.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 250.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,270.5 | 375.0 | 14.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,291.5 | 375.0 | 14.11× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,412.6 | 100.1 | 14.11× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,389.5 | 4,187.7 | 14.18× faster |
| unique: return counts | 8 elements | 4,433.4 | 312.5 | 14.19× faster |
| tile | 3 elements | 1,597.8 | 112.4 | 14.22× faster |
| linspace | 3 elements | 2,252.4 | 157.7 | 14.28× faster |
| roll | 3 elements | 3,237.8 | 225.9 | 14.33× faster |
| normalize | 3 elements | 1,074.5 | 74.9 | 14.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,416.5 | 375.0 | 14.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,064.0 | 141.9 | 14.55× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,666.3 | 183.3 | 14.55× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,988.2 | 135.9 | 14.63× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,866.7 | 2,291.6 | 14.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,083.0 | 208.0 | 14.82× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,718.8 | 518.7 | 14.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 209.0 | 14.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,666.5 | 375.0 | 15.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,245.8 | 2,262.5 | 15.14× faster |
| 3D vector normalization | pre-existing rows | 1,103.7 | 72.8 | 15.16× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,829.2 | 1,833.3 | 15.18× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,029.2 | 1,833.3 | 15.29× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,783.4 | 1,808.3 | 15.36× faster |
| 2D vector normalization | pre-existing rows | 1,103.5 | 71.7 | 15.39× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,322.9 | 1,808.3 | 15.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,317.5 | 147.9 | 15.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,292.0 | 208.0 | 15.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,411.3 | 150.4 | 16.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,640.8 | 413.0 | 16.08× faster |
| Output reuse: var | 8 × 3, float64 | 4,825.2 | 299.5 | 16.11× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,775.0 | 418.8 | 16.18× faster |
| Arguments: unique options | 8 elements | 7,301.6 | 442.9 | 16.49× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,749.2 | 1,677.8 | 16.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,459.0 | 209.0 | 16.55× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,454.6 | 752.4 | 16.55× faster |
| Arguments: unique equal nan | 8 elements | 4,203.7 | 251.4 | 16.72× faster |
| random.seed | seed value | 1,520.7 | 90.7 | 16.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,495.8 | 1,572.9 | 16.85× faster |
| nanmax | 3 elements, finite/NaN | 1,529.8 | 90.8 | 16.85× faster |
| nanmin | 3 elements, finite/NaN | 1,540.9 | 91.0 | 16.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,666.5 | 333.0 | 17.02× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,620.9 | 1,562.5 | 17.04× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,041.5 | 292.0 | 17.27× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,083.5 | 292.0 | 17.41× faster |
| Output reuse: std | 8 × 3, float64 | 5,165.6 | 296.5 | 17.42× faster |
| Output reuse: isposinf | 8 × 3, float64 | 961.9 | 55.2 | 17.43× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,264.6 | 1,541.7 | 17.68× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,441.6 | 1,516.6 | 18.09× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,038.4 | 606.9 | 18.19× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,052.8 | 275.0 | 18.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 292.0 | 18.84× faster |
| Array protocol: contains | 3 int64 elements | 958.6 | 50.8 | 18.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,889.6 | 150.1 | 19.25× faster |
| Arguments: var correction | 8 × 3, float64 | 4,979.5 | 256.9 | 19.38× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,729.0 | 292.0 | 19.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,545.8 | 675.0 | 20.07× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,199.4 | 493.8 | 20.65× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,877.7 | 229.8 | 21.23× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,341.6 | 249.4 | 21.42× faster |
| unique: return counts | 512 elements | 7,514.6 | 345.8 | 21.73× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,232.2 | 100.6 | 22.19× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,195.6 | 229.6 | 22.63× faster |
| Arguments: std correction | 8 × 3, float64 | 5,253.9 | 232.1 | 22.64× faster |
| unique | 3 elements | 3,479.5 | 153.7 | 22.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,379.2 | 148.4 | 22.77× faster |
| nansum | 3 elements, finite/NaN | 2,111.1 | 92.0 | 22.95× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,363.3 | 405.6 | 25.55× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,076.7 | 154.0 | 26.47× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 168,474.9 | 6,162.5 | 27.34× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,059.9 | 146.9 | 27.64× faster |
| unique | 1,024 elements | 13,492.1 | 486.4 | 27.74× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,922.2 | 1,333.2 | 28.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,471.1 | 505.0 | 30.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,075.0 | 583.4 | 30.98× faster |
| unique: axis=0, return index | 8 × 2 | 13,008.3 | 412.5 | 31.54× faster |
| unique: axis=0, return counts | 512 × 2 | 126,039.6 | 3,891.6 | 32.39× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 27,521.5 | 818.4 | 33.63× faster |
| unique: axis=0, return counts | 8 × 2 | 14,691.7 | 425.0 | 34.57× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,404.2 | 4,075.0 | 34.70× faster |
| std | 3 elements | 4,695.7 | 125.7 | 37.36× faster |
| isclose | 3 elements | 7,399.0 | 189.8 | 38.98× faster |
| unique: axis=0, return index | 512 × 2 | 134,293.7 | 3,387.5 | 39.64× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 59,433.3 | 1,360.7 | 43.68× faster |
| var | 3 elements | 4,408.9 | 93.4 | 47.20× faster |
| allclose | 3 elements | 8,300.7 | 121.7 | 68.21× faster |
| cross | 3 elements | 9,566.5 | 79.4 | 120.48× faster |
| Array protocol: repr | 3 int64 elements | 9,940.4 | 80.8 | 123.02× faster |
| 3D vector cross product | pre-existing rows | 9,703.1 | 77.5 | 125.20× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 24,863.8 | 130.8 | 190.09× faster |
| coplanar | 4 points | 11,800.9 | 49.7 | 237.44× faster |
| coplanar | 1,024 points | 702,649.1 | 1,084.0 | 648.20× faster |
| get vector math | Python setting | — | 46.2 | — |
| set vector math | Python setting | — | 40.0 | — |
| vector math | Python setting | — | 844.6 | — |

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
