# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 18:37 MST on **fluffy**

**4330 benchmark measurements** · **2165 NumPy comparisons**

nvarray faster than NumPy: **2142/2165**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 350.5 | 586.0 | 1.67× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 407.5 | 583.5 | 1.43× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 420.5 | 567.0 | 1.35× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 408.5 | 542.5 | 1.33× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,335.0 | 6,922.5 | 1.30× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,400.5 | 6,995.5 | 1.30× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 326.0 | 402.5 | 1.23× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 327.0 | 399.0 | 1.22× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 336.0 | 405.5 | 1.21× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 328.5 | 395.0 | 1.20× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 334.5 | 385.0 | 1.15× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 342.5 | 377.0 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 70.5 | 72.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 71.0 | 73.0 | 1.03× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,262.0 | 5,377.0 | 1.02× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,748.5 | 5,856.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 70.5 | 71.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 71.5 | 72.5 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,620.5 | 8,675.0 | 1.01× slower |
| nvarray **NumPy wins** | 1,024 elements | 202.0 | 203.2 | 1.01× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,752.0 | 5,766.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,735.5 | 77,050.0 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,710.0 | 8,624.5 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,936.0 | 8,833.0 | 1.01× faster |
| Array method: tolist | 3 elements | 128.5 | 126.8 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,907.5 | 10,750.5 | 1.01× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,344.5 | 6,198.0 | 1.02× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 660.0 | 1.03× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,868.0 | 5,690.0 | 1.03× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,994.0 | 8,710.5 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,660.0 | 88,719.5 | 1.03× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,720.0 | 6,492.0 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,700.0 | 6,461.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,747.0 | 8,433.5 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,376.0 | 6,133.5 | 1.04× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,951.5 | 5,709.0 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,449.0 | 6,181.5 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 56.1 | 53.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 213.3 | 203.5 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,760.0 | 8,347.5 | 1.05× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,819.0 | 6,485.0 | 1.05× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,258.0 | 8,779.0 | 1.05× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,658.5 | 3,457.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,229.0 | 16,224.5 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,008.5 | 8,374.5 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 243.5 | 220.5 | 1.10× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,845.0 | 3,472.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.2 | 1.11× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,265.0 | 5,643.5 | 1.11× faster |
| Array method: reshape | 1,024 elements | 176.2 | 158.6 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 270.1 | 242.3 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,227.8 | 1,084.8 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,330.5 | 54,165.5 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 78,132.0 | 68,611.5 | 1.14× faster |
| Array method: transpose | 3 elements | 196.5 | 171.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 201.5 | 171.5 | 1.17× faster |
| Array method: ravel | 1,024 elements | 113.9 | 95.5 | 1.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.0 | 125.5 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,247.0 | 4,336.5 | 1.21× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 13,330.5 | 10,867.5 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 640.0 | 1.23× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 13,282.5 | 10,728.5 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: reshape | 3 elements | 168.0 | 134.2 | 1.25× faster |
| Array method: ravel | 3 elements | 119.6 | 94.5 | 1.27× faster |
| empty | 1,024 elements | 142.0 | 111.3 | 1.28× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 48,747.5 | 38,176.0 | 1.28× faster |
| zeros | 1,024 elements | 204.1 | 159.6 | 1.28× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,858.0 | 3,785.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 620.0 | 1.29× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 350.5 | 268.5 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Column-major output: add | 16 × 8, float64, transposed | 359.0 | 273.5 | 1.31× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,145.0 | 5,427.5 | 1.32× faster |
| nvarray | 3 elements | 134.1 | 101.8 | 1.32× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,727.9 | 2,051.1 | 1.33× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,881.0 | 3,670.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,816.0 | 4,357.5 | 1.33× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 347.5 | 258.5 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,441.9 | 1,071.1 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,662.5 | 6,373.0 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,775.1 | 10,025.1 | 1.37× faster |
| empty | 3 elements | 125.6 | 91.4 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 451,065.6 | 327,977.6 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,970.0 | 10,140.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,715.0 | 9,915.0 | 1.38× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 351.0 | 252.5 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,367.5 | 1,678.0 | 1.41× faster |
| integer less equal | 1,024 elements, int64 | 395.3 | 276.8 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| Column-major output: less | 16 × 8, float64, transposed | 343.0 | 240.0 | 1.43× faster |
| sqrt | 1,024 elements | 577.1 | 403.8 | 1.43× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 364.0 | 254.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,547.0 | 1,075.5 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,996.5 | 7,602.5 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Column-major output: add | 16 × 8, int64, transposed | 353.5 | 243.0 | 1.45× faster |
| zeros | 3 elements | 130.2 | 89.4 | 1.46× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 365.5 | 250.5 | 1.46× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 349.5 | 239.0 | 1.46× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,135.5 | 4,188.5 | 1.46× faster |
| random.seed | seed value | 1,507.0 | 1,028.5 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 352.0 | 240.0 | 1.47× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 328,722.1 | 223,912.1 | 1.47× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,219.5 | 1,511.0 | 1.47× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 359.0 | 242.0 | 1.48× faster |
| multiply | 1,024 elements | 447.8 | 301.8 | 1.48× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 365.5 | 245.5 | 1.49× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 502.5 | 337.5 | 1.49× faster |
| deg2rad | 3 elements | 217.3 | 145.5 | 1.49× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 359.5 | 240.5 | 1.49× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 367.0 | 245.0 | 1.50× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,792.0 | 5,199.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| integer less | 1,024 elements, int64 | 394.1 | 262.5 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,976.5 | 3,308.0 | 1.50× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,593.0 | 8,352.0 | 1.51× faster |
| less equal | 1,024 elements | 406.3 | 269.3 | 1.51× faster |
| float64 | scalar 3 | 131.5 | 87.0 | 1.51× faster |
| float64 | scalar 1,024 | 131.5 | 87.0 | 1.51× faster |
| remainder | 3 elements | 251.5 | 165.7 | 1.52× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,064.0 | 10,574.5 | 1.52× faster |
| mod | 3 elements | 251.1 | 165.2 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 418.2 | 274.9 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,943.0 | 10,417.0 | 1.53× faster |
| array | 3 elements | 218.3 | 142.6 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 398.0 | 259.8 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 416.6 | 271.7 | 1.53× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 373,626.1 | 243,294.6 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 463.4 | 299.8 | 1.55× faster |
| less | 1,024 elements | 422.6 | 273.3 | 1.55× faster |
| random.rand | 1,024 elements | 4,122.5 | 2,661.5 | 1.55× faster |
| Array method: all | 1,024 elements | 787.2 | 507.9 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| floor divide | 1,024 elements | 4,898.0 | 3,138.9 | 1.56× faster |
| greater equal | 1,024 elements | 409.6 | 261.7 | 1.57× faster |
| arctan | 1,024 elements | 3,465.5 | 2,213.0 | 1.57× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| equal | 1,024 elements | 406.8 | 258.9 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,210.0 | 770.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,225.0 | 3,325.0 | 1.57× faster |
| greater | 1,024 elements | 429.5 | 272.4 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.1 | 3,685.0 | 1.58× faster |
| iterable | 3 elements | 113.5 | 71.5 | 1.59× faster |
| integer multiply | 1,024 elements, int64 | 604.2 | 380.5 | 1.59× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 510.0 | 1.59× faster |
| Array method: copy | 1,024 elements | 310.6 | 195.5 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 434.9 | 273.0 | 1.59× faster |
| radians | 3 elements | 224.9 | 141.0 | 1.60× faster |
| Array method: flatten | 3 elements | 174.7 | 109.5 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| iterable | 1,024 elements | 113.5 | 71.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 910.0 | 1.60× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,663.0 | 3,525.5 | 1.61× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,902.5 | 7,386.5 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 355.0 | 220.0 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 421.6 | 260.3 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 519,092.7 | 320,065.1 | 1.62× faster |
| Array method: copy | 3 elements | 179.4 | 110.6 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 650.0 | 400.0 | 1.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 424.2 | 260.0 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| integer operator.less equal | 1,024 elements, int64 | 422.3 | 258.5 | 1.63× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,053.5 | 7,378.0 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 429.8 | 262.8 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| trunc | 3 elements | 239.0 | 146.0 | 1.64× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 917.0 | 560.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,569.4 | 1,562.3 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,165.0 | 3,740.1 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,850.0 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| bitwise xor | 1,024 elements | 509.3 | 308.3 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 440.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| Array method: flatten | 1,024 elements | 324.0 | 194.6 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| operator.xor | 1,024 elements | 485.1 | 290.3 | 1.67× faster |
| not equal | 1,024 elements | 459.3 | 274.2 | 1.68× faster |
| bitwise and | 1,024 elements | 515.4 | 307.5 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 511.4 | 304.3 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.8 | 296.6 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| integer maximum | 1,024 elements, int64 | 420.8 | 250.1 | 1.68× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| bitwise or | 1,024 elements | 494.0 | 293.0 | 1.69× faster |
| logical and | 1,024 elements | 750.0 | 444.6 | 1.69× faster |
| floor divide | 3 elements | 251.1 | 148.8 | 1.69× faster |
| arcsinh | 1,024 elements | 6,887.0 | 4,071.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 520.0 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 760.0 | 1.70× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,174.0 | 3,635.0 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,370.0 | 13,732.5 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,400.0 | 1.71× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,586.5 | 7,964.0 | 1.71× faster |
| integer not equal | 1,024 elements, int64 | 466.1 | 273.1 | 1.71× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,828.5 | 15,125.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| integer operator.not equal | 1,024 elements, int64 | 478.0 | 279.5 | 1.71× faster |
| isinf | 1,024 elements | 388.5 | 227.0 | 1.71× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 951.0 | 555.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,695.0 | 2,148.5 | 1.72× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 540.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| true divide | 1,024 elements | 462.7 | 268.3 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,060.0 | 1,190.0 | 1.73× faster |
| true divide | 3 elements | 237.4 | 136.9 | 1.73× faster |
| isnan | 1,024 elements | 393.0 | 226.5 | 1.74× faster |
| divide | 1,024 elements | 455.5 | 262.3 | 1.74× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 529,041.7 | 304,312.6 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| logical or | 1,024 elements | 743.5 | 425.4 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,050.0 | 600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 399.9 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.5 | 600.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,234.5 | 2,415.8 | 1.75× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,295.0 | 1.75× faster |
| arctan | 3 elements | 238.5 | 136.0 | 1.75× faster |
| integer add | 3 elements, int64 | 241.1 | 137.3 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 527.0 | 300.1 | 1.76× faster |
| Output reuse: floor | 512 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 6,290.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| fromiter | 3 elements | 454.0 | 257.0 | 1.77× faster |
| arcsinh | 3 elements | 252.0 | 142.5 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 767.5 | 432.5 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 495.0 | 1.78× faster |
| divide | 3 elements | 242.6 | 136.1 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 700.0 | 1.79× faster |
| logical xor | 3 elements | 249.3 | 139.5 | 1.79× faster |
| ndim | 3 elements | 160.0 | 89.5 | 1.79× faster |
| concatenate | 3 elements | 399.5 | 223.0 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 671.2 | 374.2 | 1.79× faster |
| fabs | 3 elements | 248.5 | 138.5 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: fromiter count | 8 Python integers | 595.0 | 330.0 | 1.80× faster |
| ndim | 1,024 elements | 160.5 | 89.0 | 1.80× faster |
| integer negative | 1,024 elements, int64 | 357.3 | 198.0 | 1.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| Output reuse: log1p | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| integer multiply | 3 elements, int64 | 243.0 | 134.1 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| operator.divmod | 3 elements | 565.5 | 310.4 | 1.82× faster |
| degrees | 3 elements | 221.2 | 121.4 | 1.82× faster |
| empty like | 3 elements | 217.0 | 119.0 | 1.82× faster |
| sinh | 3 elements | 253.5 | 139.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| allclose | 128 × 128, strided float64, broadcast column | 49,250.0 | 26,911.0 | 1.83× faster |
| integer subtract | 3 elements, int64 | 246.3 | 134.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 599.9 | 1.83× faster |
| subtract | 1,024 elements | 438.2 | 238.8 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 449.6 | 244.4 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 650.0 | 1.85× faster |
| concatenate | 1,024 elements | 765.0 | 414.0 | 1.85× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 395.0 | 1.85× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,010.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,500.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 275.0 | 1.85× faster |
| arctan2 | 3 elements | 260.1 | 140.2 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| integer divmod | 3 elements, int64 | 570.7 | 307.3 | 1.86× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,689.5 | 27,264.0 | 1.86× faster |
| rad2deg | 3 elements | 227.2 | 122.2 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| Output reuse: clip | 512 × 3, float64 | 1,815.0 | 970.0 | 1.87× faster |
| log1p | 3 elements | 244.5 | 130.5 | 1.87× faster |
| arcsin | 3 elements | 245.5 | 131.0 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| random.uniform | 1,024 elements | 5,112.0 | 2,724.0 | 1.88× faster |
| minimum | 1,024 elements | 431.1 | 229.6 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,150.0 | 5,400.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 195.5 | 104.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| log10 | 3 elements | 248.5 | 132.0 | 1.88× faster |
| frombuffer.writable | 3 elements | 194.0 | 103.0 | 1.88× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 393.0 | 208.5 | 1.88× faster |
| expm1 | 3 elements | 243.5 | 129.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 810.0 | 1.89× faster |
| floor | 1,024 elements | 358.2 | 189.4 | 1.89× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 2,560.0 | 1.89× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,407.0 | 4,437.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 210.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 530.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| logical not | 1,024 elements | 673.7 | 352.5 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| Array method: astype | 3 elements | 222.5 | 116.3 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 640.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| integer operator.add | 3 elements, int64 | 265.2 | 137.4 | 1.93× faster |
| log1p | 1,024 elements | 4,960.5 | 2,568.5 | 1.93× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| integer pow | 3 elements, int64 | 240.3 | 124.2 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| 3D vector component-wise division | pre-existing rows | 259.6 | 133.9 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 121.0 | 1.94× faster |
| unique: return counts | 512 elements | 7,560.0 | 3,885.0 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 185.0 | 1.95× faster |
| left shift | 3 elements | 243.2 | 124.9 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: greater equal | 512 × 3, float64 | 605.0 | 310.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 238.7 | 122.3 | 1.95× faster |
| Array protocol: pickle | 3 int64 elements | 3,819.8 | 1,957.0 | 1.95× faster |
| integer remainder | 3 elements, int64 | 239.5 | 122.7 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 435.0 | 1.95× faster |
| right shift | 3 elements | 243.9 | 124.7 | 1.96× faster |
| logical or | 3 elements | 259.4 | 132.5 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| log | 3 elements | 243.5 | 124.0 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| Output reuse: isnan | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| log2 | 3 elements | 245.0 | 124.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| integer power | 3 elements, int64 | 243.5 | 123.7 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| bitwise xor | 3 elements | 242.2 | 123.0 | 1.97× faster |
| Array method: min | 1,024 elements | 462.4 | 234.4 | 1.97× faster |
| Output reuse: tan | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,700.0 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 3,900.0 | 1.98× faster |
| Array method: max | 1,024 elements | 464.6 | 234.6 | 1.98× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,431.5 | 1,731.5 | 1.98× faster |
| integer less equal | 3 elements, int64 | 241.0 | 121.6 | 1.98× faster |
| maximum | 1,024 elements | 436.2 | 219.8 | 1.98× faster |
| bitwise or | 3 elements | 246.9 | 124.2 | 1.99× faster |
| bitwise and | 3 elements | 261.1 | 131.3 | 1.99× faster |
| integer operator.multiply | 3 elements, int64 | 271.5 | 136.3 | 1.99× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,255.5 | 2,637.5 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| fmin | 1,024 elements | 512.0 | 256.0 | 2.00× faster |
| negative | 1,024 elements | 376.0 | 187.3 | 2.01× faster |
| integer less | 3 elements, int64 | 240.9 | 120.0 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,300.0 | 2.01× faster |
| expm1 | 1,024 elements | 3,876.5 | 1,927.5 | 2.01× faster |
| logical and | 3 elements | 246.4 | 122.3 | 2.01× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,391.5 | 1,187.0 | 2.01× faster |
| integer equal | 3 elements, int64 | 254.0 | 126.0 | 2.02× faster |
| column stack | 3 elements | 1,202.5 | 595.5 | 2.02× faster |
| fmax | 1,024 elements | 510.0 | 252.5 | 2.02× faster |
| Output reuse: exp | 8 × 3, float64 | 365.0 | 180.0 | 2.03× faster |
| sin | 3 elements | 222.4 | 109.6 | 2.03× faster |
| integer greater | 3 elements, int64 | 242.3 | 119.4 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 377.1 | 185.7 | 2.03× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 915.0 | 450.0 | 2.03× faster |
| integer not equal | 3 elements, int64 | 254.4 | 125.0 | 2.04× faster |
| integer greater equal | 3 elements, int64 | 243.1 | 119.4 | 2.04× faster |
| copy | 1,024 elements | 480.5 | 236.0 | 2.04× faster |
| column stack | 1,024 elements | 1,815.5 | 890.5 | 2.04× faster |
| sign | 1,024 elements | 699.2 | 342.6 | 2.04× faster |
| 2D vector component-wise division | pre-existing rows | 273.0 | 133.7 | 2.04× faster |
| integer maximum | 3 elements, int64 | 239.0 | 117.0 | 2.04× faster |
| square | 3 elements | 238.0 | 116.5 | 2.04× faster |
| signbit | 3 elements | 236.0 | 115.5 | 2.04× faster |
| tan | 3 elements | 219.3 | 107.3 | 2.04× faster |
| copy | 3 elements | 301.5 | 147.5 | 2.04× faster |
| integer absolute | 3 elements, int64 | 214.3 | 104.8 | 2.04× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.0 | 510.0 | 2.05× faster |
| add | 1,024 elements | 452.1 | 220.6 | 2.05× faster |
| greater equal | 3 elements | 250.1 | 121.9 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| exp | 3 elements | 253.5 | 123.5 | 2.05× faster |
| absolute | 1,024 elements | 396.7 | 193.0 | 2.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 740.0 | 360.0 | 2.06× faster |
| integer mod | 3 elements, int64 | 241.0 | 117.2 | 2.06× faster |
| integer operator.subtract | 3 elements, int64 | 266.2 | 129.3 | 2.06× faster |
| abs | 1,024 elements | 366.3 | 177.8 | 2.06× faster |
| isscalar | 3 elements | 559.5 | 271.5 | 2.06× faster |
| empty like | 1,024 elements | 247.5 | 120.0 | 2.06× faster |
| exp | 1,024 elements | 3,482.0 | 1,687.5 | 2.06× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,537.5 | 745.0 | 2.06× faster |
| operator.floordiv | 3 elements | 265.0 | 128.4 | 2.06× faster |
| cos | 3 elements | 220.3 | 106.7 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Array method: astype | 1,024 elements | 480.2 | 231.1 | 2.08× faster |
| integer minimum | 3 elements, int64 | 254.0 | 122.2 | 2.08× faster |
| isnan | 3 elements | 243.5 | 117.0 | 2.08× faster |
| isfinite | 3 elements | 242.5 | 116.5 | 2.08× faster |
| not equal | 3 elements | 264.1 | 126.8 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| greater | 3 elements | 249.6 | 119.8 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,690.0 | 5,120.0 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,940.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,450.0 | 2.09× faster |
| ceil | 1,024 elements | 390.6 | 186.5 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,630.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| less | 3 elements | 251.2 | 119.6 | 2.10× faster |
| arccos | 3 elements | 234.0 | 111.3 | 2.10× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 499.5 | 237.5 | 2.10× faster |
| hypot | 3 elements | 257.1 | 122.0 | 2.11× faster |
| right shift | 1,024 elements | 540.2 | 255.9 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| isinf | 3 elements | 246.0 | 116.5 | 2.11× faster |
| invert | 3 elements | 213.6 | 101.1 | 2.11× faster |
| integer add | 1,024 elements, int64 | 478.7 | 226.5 | 2.11× faster |
| fmin.different | 1,024 elements | 477.0 | 225.5 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 750.0 | 2.12× faster |
| left shift | 1,024 elements | 526.7 | 248.0 | 2.12× faster |
| isscalar | 1,024 elements | 558.0 | 262.5 | 2.13× faster |
| bitwise not | 3 elements | 215.6 | 101.4 | 2.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 434.0 | 204.0 | 2.13× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 500.0 | 2.13× faster |
| square | 1,024 elements | 439.5 | 206.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| less equal | 3 elements | 260.7 | 122.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 273.4 | 127.6 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| rint | 1,024 elements | 436.5 | 203.5 | 2.14× faster |
| bitwise invert | 3 elements | 217.6 | 101.2 | 2.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.1 | 129.8 | 2.15× faster |
| operator.right shift | 3 elements | 268.2 | 124.7 | 2.15× faster |
| integer abs | 3 elements, int64 | 214.5 | 99.7 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 431.0 | 200.0 | 2.16× faster |
| rint | 3 elements | 250.0 | 116.0 | 2.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 689.0 | 319.5 | 2.16× faster |
| minimum | 3 elements | 245.0 | 113.5 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.0 | 100.7 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 267.9 | 123.5 | 2.17× faster |
| logical not | 3 elements | 222.8 | 102.5 | 2.17× faster |
| equal | 3 elements | 261.6 | 120.2 | 2.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,205.0 | 1,010.0 | 2.18× faster |
| 3D vector absolute value | pre-existing rows | 218.4 | 99.9 | 2.19× faster |
| sign | 3 elements | 220.7 | 100.8 | 2.19× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,904.5 | 9,990.0 | 2.19× faster |
| operator.right shift | 1,024 elements | 565.4 | 257.6 | 2.19× faster |
| signbit | 1,024 elements | 357.0 | 162.5 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 211.8 | 96.2 | 2.20× faster |
| operator.left shift | 3 elements | 270.6 | 122.9 | 2.20× faster |
| absolute | 3 elements | 219.8 | 99.8 | 2.20× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 396.5 | 179.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,750.0 | 2.21× faster |
| trunc | 1,024 elements | 479.0 | 216.5 | 2.21× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| maximum | 3 elements | 249.8 | 112.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| sqrt | 3 elements | 223.7 | 100.6 | 2.22× faster |
| searchsorted | 1,024 elements | 9,742.0 | 4,375.5 | 2.23× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 444.5 | 199.5 | 2.23× faster |
| size | 1,024 elements | 198.5 | 89.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,023.5 | 458.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,400.0 | 2.23× faster |
| divmod | 1,024 elements | 5,187.0 | 2,320.7 | 2.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.9 | 122.0 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| size | 3 elements | 199.5 | 89.0 | 2.24× faster |
| integer negative | 3 elements, int64 | 224.2 | 100.0 | 2.24× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 421.5 | 188.0 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 276.6 | 123.3 | 2.24× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,828.0 | 22,652.0 | 2.24× faster |
| isfinite | 1,024 elements | 390.0 | 173.5 | 2.25× faster |
| integer operator.less equal | 3 elements, int64 | 266.0 | 118.3 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,015.0 | 450.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,850.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 195.0 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 260.9 | 115.6 | 2.26× faster |
| operator.xor | 3 elements | 275.2 | 121.7 | 2.26× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,350.0 | 5,900.0 | 2.26× faster |
| operator.left shift | 1,024 elements | 555.9 | 245.2 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| nanmax | 1,024 elements, finite/NaN | 1,911.0 | 841.5 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 430.4 | 189.5 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 265.4 | 116.8 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| arange | 3 elements | 279.2 | 122.8 | 2.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| integer operator.invert | 3 elements, int64 | 232.8 | 101.7 | 2.29× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,136.5 | 932.5 | 2.29× faster |
| copysign | 1,024 elements | 771.0 | 336.5 | 2.29× faster |
| reshape | 1,024 elements | 503.0 | 219.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| atleast 1d | 3 elements | 217.5 | 94.5 | 2.30× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 562.5 | 244.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 270.2 | 117.2 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 753.5 | 326.5 | 2.31× faster |
| atleast 2d | 3 elements | 396.0 | 171.5 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 550.0 | 2.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| negative | 3 elements | 232.4 | 100.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| operator.divmod | 1,024 elements | 1,915.8 | 823.1 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 434.1 | 186.3 | 2.33× faster |
| 2D vector unary plus | pre-existing rows | 233.6 | 100.2 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| fmax | 3 elements | 281.5 | 120.5 | 2.34× faster |
| copysign | 3 elements | 278.0 | 119.0 | 2.34× faster |
| power | 1,024 elements | 6,809.9 | 2,912.3 | 2.34× faster |
| floor | 3 elements | 216.4 | 92.5 | 2.34× faster |
| atleast 1d | 1,024 elements | 220.0 | 94.0 | 2.34× faster |
| positive | 3 elements | 227.7 | 97.0 | 2.35× faster |
| integer operator.greater | 3 elements, int64 | 288.9 | 123.0 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 2,780.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| fmin | 3 elements | 283.0 | 120.0 | 2.36× faster |
| arccos | 1,024 elements | 4,524.9 | 1,917.6 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| integer operator.add | 1,024 elements, int64 | 507.1 | 213.8 | 2.37× faster |
| result type | 1,024 elements | 171.3 | 72.1 | 2.38× faster |
| Arguments: unique equal nan | 512 elements | 6,950.0 | 2,925.0 | 2.38× faster |
| vstack | 1,024 elements | 1,755.0 | 737.5 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 335.0 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| ceil | 3 elements | 216.6 | 90.5 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 4,100.0 | 2.40× faster |
| abs | 3 elements | 228.8 | 95.2 | 2.40× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 995.5 | 414.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 227.5 | 94.5 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 233.1 | 96.8 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.5 | 190.3 | 2.41× faster |
| result type | 3 elements | 165.3 | 68.6 | 2.41× faster |
| atleast 2d | 1,024 elements | 414.5 | 172.0 | 2.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 195.0 | 2.41× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,066.0 | 3,338.0 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Array method: prod | 3 elements | 467.5 | 193.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,592.0 | 4,782.5 | 2.42× faster |
| unravel index | 3 elements | 545.5 | 225.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 3,080.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| integer divmod | 1,024 elements, int64 | 1,993.5 | 820.8 | 2.43× faster |
| add | 3 elements | 245.8 | 101.1 | 2.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,205.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,150.0 | 2.43× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,157.0 | 2,117.5 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.5 | 4,300.0 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 235.8 | 96.5 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 460.0 | 2.45× faster |
| integer absolute | 1,024 elements, int64 | 463.2 | 189.2 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,450.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 4,550.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 4,100.0 | 2.45× faster |
| pow | 3 elements | 271.2 | 110.5 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,050.0 | 4,500.0 | 2.46× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.0 | 4,720.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,200.0 | 2.46× faster |
| multiply | 3 elements | 245.2 | 99.7 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,538.0 | 4,679.5 | 2.47× faster |
| diag | 32 elements | 984.0 | 399.0 | 2.47× faster |
| integer operator.positive | 3 elements, int64 | 232.9 | 94.4 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,850.0 | 2.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,090.0 | 2.47× faster |
| power | 3 elements | 259.3 | 105.0 | 2.47× faster |
| arcsin | 1,024 elements | 4,509.5 | 1,825.5 | 2.47× faster |
| bitwise invert | 1,024 elements | 447.4 | 181.1 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| invert | 1,024 elements | 450.7 | 182.1 | 2.48× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,130.0 | 2.48× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 480.0 | 2.48× faster |
| Array method: max | 3 elements | 369.6 | 149.0 | 2.48× faster |
| frombuffer | 1,024 elements | 234.5 | 94.5 | 2.48× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,565.0 | 630.0 | 2.48× faster |
| bincount | 3 elements | 282.0 | 113.5 | 2.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 920.0 | 2.49× faster |
| frombuffer | 3 elements | 236.5 | 95.0 | 2.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,253.3 | 502.1 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 238.3 | 95.4 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,650.0 | 660.0 | 2.50× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,340.0 | 2.50× faster |
| pow | 1,024 elements | 7,182.3 | 2,866.6 | 2.51× faster |
| integer operator.positive | 1,024 elements, int64 | 483.1 | 192.5 | 2.51× faster |
| Array method: min | 3 elements | 370.6 | 147.6 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,500.0 | 2.51× faster |
| where(condition): 1d | 512 elements | 1,135.0 | 450.0 | 2.52× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,350.0 | 4,100.0 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,410.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| unravel index | 1,024 elements | 1,919.5 | 759.5 | 2.53× faster |
| vstack | 3 elements | 1,299.0 | 513.5 | 2.53× faster |
| operator.floordiv | 1,024 elements | 1,257.1 | 496.2 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,700.0 | 2.54× faster |
| bitwise not | 1,024 elements | 459.8 | 180.9 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| bool | scalar 3 | 195.0 | 76.5 | 2.55× faster |
| 2D vector negation | pre-existing rows | 246.5 | 96.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| reshape | 3 elements | 501.5 | 196.0 | 2.56× faster |
| bool | scalar 1,024 | 194.5 | 76.0 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 449.7 | 175.6 | 2.56× faster |
| nanmin | 1,024 elements, finite/NaN | 1,925.0 | 751.5 | 2.56× faster |
| around.decimals | 3 elements | 1,700.5 | 662.5 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 699.9 | 2.57× faster |
| shape | 1,024 elements | 181.5 | 70.5 | 2.57× faster |
| log2 | 1,024 elements | 3,693.5 | 1,431.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| log | 1,024 elements | 3,679.5 | 1,422.5 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,090.0 | 1,580.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,400.0 | 2.59× faster |
| full | 1,024 elements | 767.0 | 296.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| array equiv | 1,024 elements | 1,336.5 | 514.0 | 2.60× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 2,140.0 | 2.60× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 165.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,800.0 | 2.61× faster |
| round.decimals | 3 elements | 1,726.0 | 662.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 107,747.0 | 41,244.5 | 2.61× faster |
| 3D vector negation | pre-existing rows | 241.9 | 92.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,300.0 | 2.62× faster |
| diag | 3 elements | 765.0 | 292.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,700.0 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 870.0 | 2.63× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 801.5 | 304.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 765.0 | 290.0 | 2.64× faster |
| sinh | 1,024 elements | 6,499.5 | 2,459.5 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| around.decimals | 1,024 elements | 2,399.5 | 907.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 890.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| diagonal | 1 × 3 | 501.5 | 189.0 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 890.0 | 2.66× faster |
| ones | 1,024 elements | 773.3 | 290.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 150.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.0 | 6,390.0 | 2.67× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,095.0 | 410.0 | 2.67× faster |
| transpose | 1 × 3 | 311.0 | 116.0 | 2.68× faster |
| shape | 3 elements | 197.5 | 73.5 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,650.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,200.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,600.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,450.0 | 1,650.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 730.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,510.0 | 2,780.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,550.0 | 2.70× faster |
| diagonal | 32 × 32 | 509.0 | 188.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| array equal | 1,024 elements | 1,114.5 | 410.5 | 2.71× faster |
| round.decimals | 1,024 elements | 2,490.5 | 917.0 | 2.72× faster |
| Array method: any | 3 elements | 772.0 | 284.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,985.0 | 730.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 3D vector addition | pre-existing rows | 268.0 | 98.5 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,300.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| transpose | 16 × 64 | 316.5 | 116.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,760.0 | 2.73× faster |
| subtract | 3 elements | 254.9 | 93.3 | 2.73× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 1,900.0 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,450.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,450.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 4,100.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 306.0 | 111.5 | 2.74× faster |
| arctan2 | 1,024 elements | 8,910.9 | 3,241.1 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 300.0 | 2.75× faster |
| nonzero | 3 elements | 418.0 | 152.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,100.0 | 2.76× faster |
| eye | 32 × 32 | 1,067.5 | 387.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,050.0 | 2.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 860.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,000.0 | 2.77× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,330.0 | 480.0 | 2.77× faster |
| 2D vector addition | pre-existing rows | 266.1 | 96.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,770.0 | 1,720.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 4,350.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| eye | 2 × 2 | 797.5 | 285.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,650.0 | 1,300.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 750.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,850.0 | 4,200.0 | 2.82× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 590.0 | 2.83× faster |
| outer | 1,024 elements | 6,470.0 | 2,284.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 795.0 | 280.0 | 2.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.0 | 94.0 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,193.0 | 6,753.0 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,502.9 | 528.5 | 2.84× faster |
| flip | 3 elements | 347.0 | 122.0 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 650.0 | 2.85× faster |
| array equiv | 3 elements | 1,052.5 | 369.0 | 2.85× faster |
| flip | 1,024 elements | 348.0 | 122.0 | 2.85× faster |
| count nonzero | 3 elements | 224.0 | 78.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 699.9 | 2.86× faster |
| fmin.different | 3 elements | 253.0 | 88.5 | 2.86× faster |
| 3D vector subtraction | pre-existing rows | 268.8 | 94.0 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 500.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 750.0 | 2.87× faster |
| divmod | 3 elements | 574.1 | 199.8 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| sin out | 512 elements | 2,360.0 | 820.0 | 2.88× faster |
| stack | 1,024 elements | 1,797.5 | 623.4 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,150.0 | 4,200.0 | 2.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 410.2 | 141.6 | 2.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.9 | 90.8 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| full like | 1,024 elements | 951.5 | 326.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 650.5 | 2.92× faster |
| 2D vector subtraction | pre-existing rows | 264.2 | 90.4 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 5,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,300.0 | 2.93× faster |
| trace | 32 × 32 | 751.5 | 256.0 | 2.94× faster |
| logical xor | 1,024 elements | 899.5 | 306.2 | 2.94× faster |
| sort | 3 elements, non-monotonic | 605.5 | 206.0 | 2.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| normalize | 1,024 elements | 1,916.7 | 649.2 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| int64 | scalar 3 | 224.0 | 75.0 | 2.99× faster |
| intp | scalar 3 | 227.0 | 76.0 | 2.99× faster |
| squeeze | 1 × 3 | 233.5 | 78.0 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 3,500.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.1 | 640.0 | 3.00× faster |
| all | 1,024 elements | 1,325.1 | 439.8 | 3.01× faster |
| intp | scalar 1,024 | 231.0 | 76.5 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| int64 | scalar 1,024 | 228.0 | 75.0 | 3.04× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,035.0 | 340.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| arange | 1,024 elements | 633.4 | 207.7 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 950.0 | 3.05× faster |
| fliplr | 3 elements | 275.0 | 90.0 | 3.06× faster |
| frombuffer.offset | 1,024 elements | 429.5 | 140.5 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 476.3 | 155.5 | 3.06× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 470.0 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| integer power | 1,024 elements, int64 | 1,492.1 | 484.8 | 3.08× faster |
| Array method: sum | 1,024 elements | 523.1 | 169.9 | 3.08× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,945.0 | 630.0 | 3.09× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,771.0 | 573.5 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 265.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| trace | 1 × 3 | 757.5 | 244.0 | 3.10× faster |
| interp.periodic | 1,024 elements | 26,360.5 | 8,488.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Array method: prod | 1,024 elements | 1,851.0 | 593.5 | 3.12× faster |
| Arguments: interp period | 512 elements | 9,545.0 | 3,060.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,000.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 5,000.0 | 3.12× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 40,949.5 | 13,123.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,900.0 | 3.12× faster |
| array equal | 3 elements | 851.5 | 272.5 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.4 | 430.9 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,800.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,400.0 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 680.0 | 3.15× faster |
| frombuffer.offset | 3 elements | 441.5 | 140.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.1 | 710.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 510.3 | 161.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 325.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 15,105.0 | 4,765.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,550.0 | 4,900.0 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,145.0 | 4,770.0 | 3.18× faster |
| count nonzero | 1,024 elements | 509.5 | 160.0 | 3.18× faster |
| integer operator.power | 1,024 elements, int64 | 1,559.7 | 488.9 | 3.19× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,645.2 | 515.6 | 3.19× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,500.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,250.0 | 3.20× faster |
| ix  | 1,024 elements | 1,638.1 | 511.1 | 3.21× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 240.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| fliplr | 1,024 elements | 293.5 | 91.0 | 3.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 750.0 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 380.0 | 3.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,600.0 | 3.24× faster |
| positive | 1,024 elements | 606.3 | 186.8 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 670.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,060.0 | 3.27× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 516.8 | 157.8 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 850.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,240.0 | 680.0 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,905.0 | 4,825.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 17,803.6 | 5,399.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| random.randint | 1,024 elements | 9,740.0 | 2,950.0 | 3.30× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.9 | 155.5 | 3.30× faster |
| integer mod | 1,024 elements, int64 | 1,630.3 | 491.8 | 3.31× faster |
| isneginf | 1,024 elements | 1,173.5 | 353.5 | 3.32× faster |
| random.rand | 3 elements | 477.5 | 143.5 | 3.33× faster |
| stack | 3 elements | 1,362.7 | 409.1 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,050.0 | 3.33× faster |
| ix  | 3 elements | 1,646.0 | 493.6 | 3.33× faster |
| Array method: any | 1,024 elements | 934.5 | 280.0 | 3.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,445.0 | 2,230.0 | 3.34× faster |
| take | 1,024 elements | 1,432.0 | 428.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,419.7 | 1,319.3 | 3.35× faster |
| integer remainder | 1,024 elements, int64 | 1,712.1 | 511.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 540.0 | 3.35× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| matmul | 3 elements | 496.7 | 147.8 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 2,370.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 295.0 | 3.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 640.0 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 938.5 | 276.5 | 3.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.7 | 149.9 | 3.40× faster |
| Output reuse: std | 512 × 3, float64 | 16,765.0 | 4,930.0 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.0 | 560.0 | 3.40× faster |
| argmax | 1,024 elements | 1,140.5 | 335.0 | 3.40× faster |
| broadcast arrays | 3 elements | 940.0 | 276.0 | 3.41× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,258.5 | 663.0 | 3.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.3 | 150.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,050.0 | 600.0 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.9 | 153.6 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,050.0 | 3.43× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 350.0 | 3.43× faster |
| moveaxis | 1 × 3 | 2,001.0 | 583.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,755.0 | 1,380.0 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.9 | 150.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 523.6 | 151.5 | 3.46× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 280.0 | 3.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 520.0 | 150.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.7 | 151.5 | 3.48× faster |
| diff | 1,024 elements | 1,637.5 | 469.5 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 552.2 | 158.1 | 3.49× faster |
| moveaxis | 16 × 64 | 2,026.5 | 580.0 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.9 | 151.1 | 3.50× faster |
| integer divide | 3 elements, int64 | 514.3 | 146.8 | 3.50× faster |
| flatnonzero | 3 elements | 765.0 | 218.0 | 3.51× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 245.0 | 3.51× faster |
| mod | 1,024 elements | 4,880.6 | 1,384.3 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 1,970.0 | 3.53× faster |
| Output reuse: mean | 512 × 3, float64 | 6,070.0 | 1,720.0 | 3.53× faster |
| remainder | 1,024 elements | 5,125.3 | 1,450.4 | 3.53× faster |
| diff | 3 elements | 1,379.5 | 390.0 | 3.54× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.4 | 149.4 | 3.54× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 833.0 | 235.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 8,450.0 | 2,377.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,575.0 | 1,565.0 | 3.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,750.0 | 490.0 | 3.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,100.0 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.3 | 144.6 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 999.9 | 3.60× faster |
| linspace: dtype=bool | 512 samples | 3,750.0 | 1,040.0 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 539.2 | 149.4 | 3.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.9 | 118.7 | 3.61× faster |
| where | 3 elements | 487.3 | 134.8 | 3.61× faster |
| log10 | 1,024 elements | 5,365.0 | 1,483.5 | 3.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 585.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| integer true divide | 3 elements, int64 | 521.1 | 143.2 | 3.64× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 610.0 | 3.66× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,400.0 | 3.66× faster |
| broadcast shapes | 1,024 elements | 900.5 | 246.0 | 3.66× faster |
| linspace: retstep=True | 512 samples | 3,190.0 | 870.1 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 490.0 | 3.67× faster |
| fromiter | 1,024 elements | 14,249.0 | 3,869.5 | 3.68× faster |
| vecdot | 3 elements | 437.5 | 118.5 | 3.69× faster |
| Array method: sum | 3 elements | 394.7 | 106.9 | 3.69× faster |
| ones like | 1,024 elements | 1,119.5 | 303.0 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| integer operator.matmul | 3 elements, int64 | 464.0 | 125.0 | 3.71× faster |
| identity | 32 × 32 | 1,527.5 | 411.5 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector addition | indexed row, tuple as right operand | 558.0 | 150.2 | 3.72× faster |
| linspace: dtype=int64 | 512 samples | 4,170.0 | 1,120.0 | 3.72× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.1 | 475.0 | 3.73× faster |
| squared distance | 1,024 elements | 1,257.2 | 336.2 | 3.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.0 | 1,395.0 | 3.77× faster |
| radians | 1,024 elements | 1,185.1 | 314.2 | 3.77× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 934.0 | 247.5 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.7 | 113.9 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.5 | 117.9 | 3.79× faster |
| identity | 2 × 2 | 1,186.5 | 312.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| ravel multi index | 3 elements | 680.5 | 179.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,425.0 | 2,470.0 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.5 | 116.2 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.7 | 113.3 | 3.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 428.3 | 111.8 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| integer true divide | 1,024 elements, int64 | 1,203.6 | 313.8 | 3.84× faster |
| where | 1,024 elements | 1,089.0 | 283.1 | 3.85× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 460.0 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| 3D vector subtraction | existing row, tuple as right operand | 459.7 | 119.4 | 3.85× faster |
| 2D vector addition | existing row, tuple as right operand | 433.2 | 112.4 | 3.85× faster |
| linalg.norm | 1,024 elements | 1,238.9 | 321.3 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,766.5 | 1,235.5 | 3.86× faster |
| broadcast shapes | 3 elements | 901.5 | 233.5 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 433.0 | 112.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,990.0 | 1,800.0 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 441.9 | 113.5 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 380.0 | 3.89× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 481.0 | 123.5 | 3.89× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,771.5 | 454.5 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| integer operator.true divide | 3 elements, int64 | 532.1 | 136.1 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 903.0 | 230.0 | 3.93× faster |
| rollaxis | 16 × 64 | 508.0 | 129.0 | 3.94× faster |
| 3D vector addition | existing row, tuple as right operand | 445.1 | 112.7 | 3.95× faster |
| integer divide | 1,024 elements, int64 | 1,272.0 | 322.0 | 3.95× faster |
| rollaxis | 1 × 3 | 512.0 | 129.5 | 3.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,100.0 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.7 | 111.4 | 3.96× faster |
| matmul | 1,024 elements | 889.8 | 223.5 | 3.98× faster |
| 2D vector addition | existing row, tuple as left operand | 449.8 | 112.7 | 3.99× faster |
| hstack | 1,024 elements | 1,408.2 | 352.3 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.5 | 500.0 | 4.00× faster |
| Array method: all | 3 elements | 609.5 | 151.8 | 4.02× faster |
| deg2rad | 1,024 elements | 1,234.4 | 307.4 | 4.02× faster |
| 3D vector addition | existing row, tuple as left operand | 475.5 | 118.0 | 4.03× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,389.0 | 3,316.0 | 4.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,250.0 | 1,300.0 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.0 | 112.1 | 4.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 445.0 | 4.04× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| rad2deg | 1,024 elements | 1,242.2 | 306.9 | 4.05× faster |
| degrees | 1,024 elements | 1,181.4 | 291.8 | 4.05× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,210.6 | 298.7 | 4.05× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,227.5 | 4,228.0 | 4.07× faster |
| Arguments: var correction | 512 × 3, float64 | 14,590.0 | 3,580.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 65,466.0 | 16,020.0 | 4.09× faster |
| broadcast to | 3 elements | 1,579.0 | 385.5 | 4.10× faster |
| repeat | 1,024 elements | 1,878.0 | 457.5 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| broadcast to | 1,024 elements | 1,595.5 | 387.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,550.0 | 1,100.0 | 4.14× faster |
| unique: return index | 512 elements | 9,020.0 | 2,180.0 | 4.14× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,290.0 | 2,967.0 | 4.14× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,985.0 | 720.0 | 4.15× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,390.1 | 7,325.0 | 4.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,450.0 | 3,000.0 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 200.0 | 4.15× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,374.5 | 12,366.0 | 4.15× faster |
| expand dims | 1,024 elements | 1,183.0 | 284.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,500.0 | 3,000.0 | 4.17× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,970.0 | 950.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,555.0 | 850.0 | 4.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| full | 3 elements | 502.0 | 119.5 | 4.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 1,200.0 | 4.21× faster |
| isposinf | 1,024 elements | 1,486.0 | 353.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| full like | 3 elements | 642.5 | 152.0 | 4.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,680.0 | 3,470.0 | 4.23× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,735.0 | 410.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,700.0 | 3,000.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| expand dims | 3 elements | 1,206.0 | 283.5 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 880.0 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.4 | 108.4 | 4.28× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,733.1 | 5,297.1 | 4.29× faster |
| ptp | 1,024 elements | 1,687.5 | 392.5 | 4.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,410.0 | 560.0 | 4.30× faster |
| interp | 3 elements | 593.0 | 137.5 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| interp.unordered | 3 elements | 602.5 | 139.5 | 4.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,210.0 | 280.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 450.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 345.0 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,585.0 | 3,350.0 | 4.35× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,995.1 | 7,115.1 | 4.36× faster |
| array split | 1,024 elements | 4,412.5 | 1,012.0 | 4.36× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 190.0 | 4.37× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 190.0 | 4.37× faster |
| linspace: endpoint=False | 512 samples | 3,020.1 | 690.0 | 4.38× faster |
| 2D vector cross product | pre-existing rows | 333.6 | 76.2 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,225.0 | 960.0 | 4.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 990.0 | 4.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,650.0 | 600.0 | 4.42× faster |
| repeat | 3 elements | 626.5 | 141.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,767.5 | 1,071.0 | 4.45× faster |
| Output reuse: amax | 512 × 3, float64 | 8,995.0 | 2,020.0 | 4.45× faster |
| Array protocol: iter | 1,024 int64 elements | 23,106.6 | 5,185.3 | 4.46× faster |
| indices | 32 × 32 | 2,567.0 | 575.5 | 4.46× faster |
| Output reuse: prod | 512 × 3, float64 | 4,330.0 | 970.0 | 4.46× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 190.0 | 4.47× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.0 | 1,050.0 | 4.50× faster |
| distance | 1,024 elements | 1,708.2 | 379.6 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| meshgrid | two 3-element vectors | 7,648.0 | 1,690.5 | 4.52× faster |
| clip | 1,024 elements | 1,622.5 | 357.3 | 4.54× faster |
| split | 1,024 elements | 4,975.5 | 1,084.5 | 4.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 2,400.0 | 4.60× faster |
| dot | 3 elements | 350.9 | 76.1 | 4.61× faster |
| zeros like: dtype=float | 512 elements | 1,015.0 | 220.0 | 4.61× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,541.5 | 2,934.0 | 4.62× faster |
| vecdot | 1,024 elements | 891.0 | 193.0 | 4.62× faster |
| array split | 3 elements | 3,964.5 | 858.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,590.0 | 560.0 | 4.62× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,446.5 | 10,243.0 | 4.63× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,950.0 | 2,350.0 | 4.66× faster |
| 3D vector dot product | pre-existing rows | 351.2 | 75.0 | 4.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,370.1 | 5,630.0 | 4.68× faster |
| operator.matmul | 3 elements | 468.5 | 100.0 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 160.0 | 4.69× faster |
| 2D vector dot product | pre-existing rows | 350.6 | 74.7 | 4.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,095.0 | 1,500.0 | 4.73× faster |
| split | 3 elements | 4,414.5 | 933.0 | 4.73× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 397.5 | 84.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 401.5 | 84.5 | 4.75× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,569.5 | 330.0 | 4.76× faster |
| Output reuse: var | 512 × 3, float64 | 16,740.0 | 3,505.0 | 4.78× faster |
| round | 1,024 elements | 838.9 | 175.6 | 4.78× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 510.0 | 4.78× faster |
| hypot | 1,024 elements | 4,442.2 | 927.9 | 4.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 999.9 | 4.80× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 420.0 | 4.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 800.0 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,045.0 | 5,595.0 | 4.83× faster |
| around | 1,024 elements | 1,020.5 | 209.5 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| take | 3 elements | 692.5 | 142.0 | 4.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,795.0 | 980.0 | 4.89× faster |
| array | 1,024 elements | 18,546.0 | 3,785.9 | 4.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,000.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,460.0 | 500.0 | 4.92× faster |
| argwhere | 1,024 elements | 3,643.5 | 740.0 | 4.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 850.0 | 4.94× faster |
| zeros like: dtype=int | 512 elements | 1,015.0 | 205.0 | 4.95× faster |
| Array method: mean | 1,024 elements | 1,678.5 | 338.5 | 4.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,350.0 | 4.96× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,615.0 | 5,557.5 | 4.97× faster |
| operator.matmul | 1,024 elements | 929.5 | 187.0 | 4.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 370.0 | 4.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| dot | 1,024 elements | 791.3 | 158.1 | 5.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,405.0 | 680.0 | 5.01× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 205.0 | 5.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,050.0 | 1,200.0 | 5.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,690.0 | 930.0 | 5.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,447.5 | 6,621.5 | 5.05× faster |
| amin | 1,024 elements | 1,044.7 | 206.1 | 5.07× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 590.0 | 5.08× faster |
| inner | 3 elements | 499.5 | 97.5 | 5.12× faster |
| squared length | 1,024 elements | 814.2 | 158.9 | 5.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 750.0 | 5.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| inner | 1,024 elements | 970.0 | 187.0 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| interp | 1,024 elements | 3,550.5 | 680.5 | 5.22× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.5 | 2,300.0 | 5.22× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 320.0 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,025.0 | 1,720.0 | 5.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,216.0 | 1,173.2 | 5.30× faster |
| bincount | 1,024 elements | 1,354.5 | 255.5 | 5.30× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,675.0 | 500.0 | 5.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| hstack | 3 elements | 915.9 | 170.9 | 5.36× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.0 | 250.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,820.0 | 525.1 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 160.0 | 5.38× faster |
| prod | 1,024 elements | 2,509.0 | 465.0 | 5.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,515.0 | 280.0 | 5.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| determinant | 32 × 32 | 6,365.6 | 1,173.1 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 800.0 | 5.44× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 200.0 | 5.45× faster |
| Array method: mean | 3 elements | 1,490.0 | 272.5 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,970.0 | 360.0 | 5.47× faster |
| 2D vector squared length | pre-existing rows | 382.8 | 69.9 | 5.48× faster |
| 3D vector squared length | pre-existing rows | 387.9 | 70.8 | 5.48× faster |
| squared length | 3 elements | 388.4 | 70.8 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,430.0 | 260.0 | 5.50× faster |
| Array protocol: contains | 1,024 int64 elements | 1,176.6 | 213.7 | 5.51× faster |
| amax | 1,024 elements | 1,092.1 | 198.1 | 5.51× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,114.0 | 6,356.0 | 5.52× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,816.5 | 1,231.0 | 5.54× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,330.0 | 240.0 | 5.54× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,940.0 | 350.0 | 5.54× faster |
| flatnonzero | 1,024 elements | 2,689.0 | 485.0 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 1,800.0 | 5.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| nonzero | 1,024 elements | 2,364.0 | 422.5 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,725.1 | 3,120.0 | 5.68× faster |
| diagflat | 32 elements | 2,586.0 | 455.0 | 5.68× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,156.5 | 1,257.0 | 5.69× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,970.0 | 520.0 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: all | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 8,550.0 | 1,475.0 | 5.80× faster |
| isclose | 1,024 elements | 10,332.0 | 1,775.0 | 5.82× faster |
| ravel multi index | 1,024 elements | 3,975.0 | 674.5 | 5.89× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,248.0 | 1,227.5 | 5.90× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,835.0 | 480.0 | 5.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 320.0 | 5.91× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,873.5 | 5,057.0 | 5.91× faster |
| Output reuse: amin | 8 × 3, float64 | 1,420.0 | 240.0 | 5.92× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| argmin | 1,024 elements | 1,111.5 | 186.5 | 5.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,045.0 | 510.0 | 5.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,630.0 | 1,780.0 | 5.97× faster |
| ones | 3 elements | 553.6 | 92.7 | 5.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,315.0 | 220.0 | 5.98× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,895.0 | 1,820.0 | 5.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,700.0 | 1,785.0 | 5.99× faster |
| Arguments: unique options | 512 elements | 17,515.0 | 2,920.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,860.0 | 470.0 | 6.09× faster |
| zeros like | 1,024 elements | 916.7 | 150.3 | 6.10× faster |
| around | 3 elements | 800.5 | 130.5 | 6.13× faster |
| unique: return index | 8 elements | 2,890.0 | 470.0 | 6.15× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,850.0 | 6.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| argmax | 3 elements | 775.0 | 125.5 | 6.18× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,940.0 | 1,120.0 | 6.20× faster |
| random.uniform | 3 elements | 1,180.0 | 188.5 | 6.26× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,205.1 | 830.0 | 6.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,259.5 | 199.5 | 6.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 1,900.0 | 6.37× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,555.0 | 2,440.0 | 6.38× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,530.0 | 240.0 | 6.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| linspace: dtype=float64 | 8 samples | 3,010.0 | 470.0 | 6.40× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,571.5 | 4,146.0 | 6.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 600.0 | 6.42× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,207.0 | 187.5 | 6.44× faster |
| ones like | 3 elements | 821.5 | 126.5 | 6.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| linspace: dtype=int64 | 8 samples | 3,450.0 | 530.0 | 6.51× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 270.0 | 6.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,500.0 | 230.0 | 6.52× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,305.0 | 1,120.0 | 6.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| outer | 3 elements | 1,094.5 | 166.5 | 6.57× faster |
| diagflat | 3 elements | 2,285.0 | 347.5 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 260.0 | 6.58× faster |
| argsort | 3 elements, non-monotonic | 957.0 | 145.0 | 6.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,255.0 | 190.0 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 1,000.0 | 6.75× faster |
| sum | 1,024 elements | 1,171.4 | 173.4 | 6.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,000.1 | 4,280.0 | 6.78× faster |
| linspace | 1,024 elements | 3,410.1 | 497.7 | 6.85× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| ptp | 3 elements | 1,430.5 | 207.5 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| linspace: retstep=True | 8 samples | 2,760.0 | 400.0 | 6.90× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,795.0 | 260.0 | 6.90× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,747.0 | 253.0 | 6.91× faster |
| round | 3 elements | 667.1 | 96.5 | 6.91× faster |
| allclose | 1,024 elements | 11,827.0 | 1,706.0 | 6.93× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,040.0 | 150.0 | 6.93× faster |
| tile | 1,024 elements | 2,237.5 | 319.0 | 7.01× faster |
| argmin | 3 elements | 865.0 | 123.0 | 7.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 530.0 | 75.0 | 7.07× faster |
| linspace: dtype=bool | 8 samples | 3,255.0 | 460.0 | 7.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,940.0 | 1,120.0 | 7.09× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,782.0 | 251.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,285.1 | 180.0 | 7.14× faster |
| cumsum | 3 elements | 1,073.5 | 150.0 | 7.16× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,450.0 | 480.0 | 7.19× faster |
| linspace: endpoint=False | 8 samples | 2,590.0 | 360.0 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| searchsorted | 3 elements | 735.0 | 102.0 | 7.21× faster |
| any | 3 elements | 1,269.0 | 176.0 | 7.21× faster |
| isneginf | 3 elements | 829.5 | 114.5 | 7.24× faster |
| zeros like | 3 elements | 682.9 | 94.0 | 7.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,035.0 | 3,680.0 | 7.35× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,438.5 | 194.5 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,685.1 | 3,460.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,600.0 | 7.47× faster |
| Arguments: interp period | 8 elements | 6,075.0 | 800.0 | 7.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,437.5 | 188.5 | 7.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,350.1 | 3,440.1 | 7.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,550.1 | 3,695.0 | 7.73× faster |
| prod | 3 elements | 993.5 | 128.5 | 7.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,585.0 | 3,420.0 | 7.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,660.0 | 3,670.0 | 7.81× faster |
| 2D vector squared distance | pre-existing rows | 605.1 | 77.3 | 7.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| indices | 2 × 2 | 1,765.5 | 220.5 | 8.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,105.1 | 3,630.0 | 8.02× faster |
| any | 1,024 elements | 1,460.0 | 181.0 | 8.07× faster |
| amin | 3 elements | 910.5 | 112.2 | 8.11× faster |
| cumprod | 3 elements | 1,017.6 | 125.1 | 8.13× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 230.0 | 8.22× faster |
| amax | 3 elements | 905.5 | 109.6 | 8.26× faster |
| 3D vector squared distance | pre-existing rows | 607.3 | 72.8 | 8.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,828.0 | 215.5 | 8.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 170.0 | 8.53× faster |
| interp.periodic | 3 elements | 5,918.5 | 691.5 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| mean | 1,024 elements | 1,976.0 | 228.0 | 8.67× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 478.5 | 55.0 | 8.70× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| sum | 3 elements | 967.2 | 110.6 | 8.75× faster |
| squared distance | 3 elements | 641.8 | 73.3 | 8.76× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 483.5 | 55.0 | 8.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,160.1 | 1,600.0 | 8.85× faster |
| isposinf | 3 elements | 1,024.5 | 115.5 | 8.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| cross | 1,024 × 3 | 16,109.0 | 1,807.2 | 8.91× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,975.0 | 220.0 | 8.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 700.0 | 9.07× faster |
| roll | 1,024 elements | 4,805.5 | 525.0 | 9.15× faster |
| std | 1,024 elements | 6,396.5 | 690.0 | 9.27× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,335.0 | 250.0 | 9.34× faster |
| Output reuse: mean | 8 × 3, float64 | 2,335.0 | 250.0 | 9.34× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,577.5 | 168.5 | 9.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,940.0 | 525.0 | 9.41× faster |
| sin | 1,024 elements | 3,985.3 | 422.9 | 9.42× faster |
| var | 1,024 elements | 6,282.5 | 653.0 | 9.62× faster |
| linalg.norm | 3 elements | 752.5 | 78.2 | 9.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,645.0 | 170.0 | 9.68× faster |
| 3D vector length (norm) | pre-existing rows | 782.5 | 80.5 | 9.72× faster |
| fabs | 1,024 elements | 2,158.0 | 221.5 | 9.74× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,726.0 | 176.5 | 9.78× faster |
| 2D vector length (norm) | pre-existing rows | 784.7 | 80.1 | 9.80× faster |
| clip | 3 elements | 1,379.1 | 140.2 | 9.84× faster |
| 2D vector distance | pre-existing rows | 1,027.3 | 104.3 | 9.85× faster |
| distance | 3 elements | 1,030.7 | 103.9 | 9.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| interp.unordered | 1,024 elements | 50,139.0 | 4,949.5 | 10.13× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,905.0 | 870.0 | 10.24× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,150.0 | 600.0 | 10.25× faster |
| cos | 1,024 elements | 4,244.8 | 412.7 | 10.29× faster |
| tan | 1,024 elements | 4,426.6 | 430.1 | 10.29× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,467.5 | 238.0 | 10.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,631.0 | 1,966.0 | 10.49× faster |
| all | 3 elements | 1,183.6 | 112.3 | 10.54× faster |
| Output reuse: all | 512 × 3, float64 | 5,095.0 | 480.0 | 10.61× faster |
| 3D vector distance | pre-existing rows | 1,114.8 | 104.8 | 10.64× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,781.0 | 627.0 | 10.81× faster |
| mean | 3 elements | 1,749.0 | 161.5 | 10.83× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,450.0 | 133.5 | 10.86× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 470.0 | 11.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,800.0 | 250.0 | 11.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 490.0 | 11.27× faster |
| determinant | 3 × 3 | 1,475.6 | 130.6 | 11.30× faster |
| linalg.det | 3 × 3 | 1,493.9 | 131.0 | 11.40× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,888.0 | 165.5 | 11.41× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,748.5 | 1,731.0 | 11.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,180.0 | 190.0 | 11.47× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,682.0 | 146.0 | 11.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 280.0 | 11.54× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 14,860.0 | 1,270.0 | 11.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 180.0 | 11.72× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 101,472.5 | 8,523.0 | 11.91× faster |
| linspace | 3 elements | 2,479.8 | 206.2 | 12.03× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 15,395.0 | 1,270.0 | 12.12× faster |
| random.randint | 3 elements | 2,951.5 | 242.0 | 12.20× faster |
| unique: return counts | 8 elements | 5,310.0 | 430.0 | 12.35× faster |
| normalize | 3 elements | 1,201.0 | 95.5 | 12.58× faster |
| nansum | 1,024 elements, finite/NaN | 4,704.0 | 371.0 | 12.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,850.0 | 1,010.0 | 12.72× faster |
| argwhere | 3 elements | 1,532.3 | 120.4 | 12.73× faster |
| Arguments: unique equal nan | 8 elements | 5,020.0 | 390.0 | 12.87× faster |
| 2D vector normalization | pre-existing rows | 1,234.1 | 95.7 | 12.90× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,044.5 | 158.5 | 12.90× faster |
| 3D vector normalization | pre-existing rows | 1,183.8 | 91.5 | 12.94× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,010.1 | 2,230.0 | 13.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,240.1 | 2,150.0 | 13.13× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,250.0 | 605.0 | 13.64× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,195.0 | 665.0 | 13.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,180.1 | 2,070.0 | 14.10× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,685.0 | 545.0 | 14.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,920.1 | 2,050.1 | 14.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,380.1 | 2,280.0 | 14.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,155.1 | 2,030.0 | 14.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,175.1 | 2,030.0 | 14.37× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,740.1 | 2,235.0 | 14.65× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,740.0 | 390.0 | 14.72× faster |
| nanmax | 3 elements, finite/NaN | 1,759.5 | 118.5 | 14.85× faster |
| Arguments: var correction | 8 × 3, float64 | 5,360.0 | 360.0 | 14.89× faster |
| tile | 3 elements | 2,136.5 | 143.0 | 14.94× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 62,116.0 | 4,114.5 | 15.10× faster |
| Array protocol: contains | 3 int64 elements | 1,009.8 | 64.9 | 15.56× faster |
| Arguments: unique options | 8 elements | 9,295.0 | 590.0 | 15.75× faster |
| nanmin | 3 elements, finite/NaN | 1,774.5 | 112.0 | 15.84× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,559.5 | 854.5 | 15.87× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,035.0 | 380.0 | 15.88× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.0 | 350.0 | 16.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 15,470.0 | 960.0 | 16.11× faster |
| Output reuse: cumsum | 512 × 3, float64 | 15,640.0 | 970.0 | 16.12× faster |
| roll | 3 elements | 5,507.5 | 339.0 | 16.25× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,630.0 | 340.0 | 16.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 320.0 | 16.56× faster |
| isclose | 16 × 16, strided float64, broadcast column | 12,016.0 | 700.5 | 17.15× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,038.5 | 175.0 | 17.36× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,615.0 | 1,460.0 | 17.54× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,860.1 | 1,460.0 | 17.71× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,991.0 | 222.0 | 17.98× faster |
| unique | 1,024 elements | 8,573.3 | 473.2 | 18.12× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,180.0 | 875.0 | 18.49× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,415.0 | 1,420.0 | 18.60× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,154.5 | 1,298.0 | 18.61× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,765.1 | 1,420.0 | 18.85× faster |
| unique | 3 elements | 4,700.0 | 232.7 | 20.20× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,733.5 | 589.5 | 21.60× faster |
| nansum | 3 elements, finite/NaN | 2,518.5 | 114.0 | 22.09× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,014.5 | 211.0 | 23.77× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,400.1 | 680.0 | 30.00× faster |
| unique: axis=0, return counts | 512 × 2 | 135,045.4 | 4,380.0 | 30.83× faster |
| unique: axis=0, return index | 8 × 2 | 17,030.1 | 550.0 | 30.96× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,250.5 | 5,000.0 | 31.25× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,945.0 | 700.0 | 31.35× faster |
| isclose | 3 elements | 8,385.5 | 265.5 | 31.58× faster |
| std | 3 elements | 5,414.5 | 160.5 | 33.74× faster |
| unique: axis=0, return counts | 8 × 2 | 18,025.0 | 530.0 | 34.01× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,745.0 | 5,045.0 | 37.21× faster |
| unique: axis=0, return index | 512 × 2 | 147,945.5 | 3,940.0 | 37.55× faster |
| var | 3 elements | 4,986.0 | 123.5 | 40.37× faster |
| allclose | 3 elements | 9,531.0 | 142.5 | 66.88× faster |
| 3D vector cross product | pre-existing rows | 11,011.0 | 96.2 | 114.46× faster |
| Array protocol: repr | 3 int64 elements | 12,863.0 | 111.7 | 115.16× faster |
| cross | 3 elements | 11,018.0 | 94.5 | 116.59× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,215.5 | 180.0 | 123.42× faster |
| coplanar | 4 points | 14,339.0 | 53.5 | 268.02× faster |
| coplanar | 1,024 points | 767,894.8 | 1,029.0 | 746.25× faster |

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
