# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 19:13 MST on **fluffy**

**4374 benchmark measurements** · **2187 NumPy comparisons**

nvarray faster than NumPy: **2158/2187**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,426.0 | 6,157.5 | 2.54× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 365.0 | 597.5 | 1.64× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 397.0 | 548.5 | 1.38× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 395.0 | 539.5 | 1.37× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 404.0 | 539.5 | 1.34× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,971.5 | 14,621.0 | 1.33× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 542.5 | 705.5 | 1.30× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,052.5 | 6,524.0 | 1.29× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 350.5 | 449.5 | 1.28× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,116.5 | 6,492.5 | 1.27× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 330.5 | 395.5 | 1.20× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 333.5 | 396.5 | 1.19× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 326.5 | 388.0 | 1.19× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 330.0 | 385.0 | 1.17× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 339.5 | 375.0 | 1.10× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,726.5 | 9,242.5 | 1.06× slower |
| Output reuse: mean **NumPy wins** | 512 × 3, float64 | 6,410.0 | 6,730.0 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 55.6 | 1.04× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,716.0 | 9,053.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 69.5 | 72.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 71.5 | 1.03× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 224,972.5 | 230,598.5 | 1.03× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,246.5 | 1,277.5 | 1.02× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,993.5 | 5,112.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 70.5 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,708.5 | 5,740.0 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 9,090.0 | 9,100.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| asarray | 3 elements | 71.5 | 71.5 | same speed |
| Column-major output: add | 128 × 256, float64, transposed | 8,644.5 | 8,640.0 | 1.00× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,699.0 | 5,678.5 | 1.00× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,739.5 | 5,689.5 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,753.0 | 10,655.5 | 1.01× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,681.5 | 8,583.5 | 1.01× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 9,276.5 | 9,171.5 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,331.0 | 16,096.0 | 1.01× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,813.0 | 8,666.0 | 1.02× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,853.0 | 6,699.5 | 1.02× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,365.0 | 6,170.0 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,393.5 | 6,196.0 | 1.03× faster |
| Array method: tolist | 3 elements | 128.8 | 124.8 | 1.03× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,368.5 | 6,148.0 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,409.5 | 6,182.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,314.8 | 83,212.8 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,423.0 | 6,125.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,689.7 | 70,009.7 | 1.05× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,054.5 | 5,684.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 135.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,677.0 | 6,174.0 | 1.08× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,024.0 | 8,331.5 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,471.7 | 65,368.7 | 1.09× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,200.0 | 5,634.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 225.1 | 203.3 | 1.11× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,524.5 | 3,088.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,780.5 | 10,272.5 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.0 | 204.0 | 1.15× faster |
| Array method: tobytes | 3 elements | 101.7 | 87.3 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,215.2 | 1,037.4 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 267.4 | 227.7 | 1.17× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,903.0 | 3,320.5 | 1.18× faster |
| Array method: transpose | 3 elements | 200.5 | 170.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 190.5 | 161.5 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,666.7 | 51,717.1 | 1.19× faster |
| Array method: reshape | 1,024 elements | 168.1 | 140.4 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,964.0 | 4,117.5 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.5 | 120.5 | 1.22× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,035.5 | 4,111.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,624.0 | 10,191.0 | 1.24× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,191.5 | 36,499.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 116.6 | 90.9 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| zeros | 1,024 elements | 203.5 | 157.9 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,372.3 | 1,061.4 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 349.5 | 266.5 | 1.31× faster |
| Array method: ravel | 3 elements | 113.7 | 86.2 | 1.32× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 351.0 | 264.5 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,015.0 | 9,750.0 | 1.33× faster |
| Column-major output: add | 16 × 8, float64, transposed | 376.0 | 281.0 | 1.34× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,204.0 | 6,050.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,060.0 | 9,470.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,300.0 | 9,535.0 | 1.39× faster |
| empty | 1,024 elements | 141.9 | 101.4 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 353.5 | 252.5 | 1.40× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,251.5 | 10,837.0 | 1.41× faster |
| Column-major output: less | 16 × 8, float64, transposed | 360.0 | 255.5 | 1.41× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 442,766.5 | 313,850.5 | 1.41× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,834.5 | 3,421.5 | 1.41× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,392.5 | 8,054.5 | 1.41× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 342.5 | 242.0 | 1.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,039.0 | 1,440.5 | 1.42× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 374.5 | 264.0 | 1.42× faster |
| nvarray | 1,024 elements | 203.5 | 142.8 | 1.43× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 345.5 | 242.0 | 1.43× faster |
| Array method: reshape | 3 elements | 174.8 | 122.4 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 347.5 | 243.0 | 1.43× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,282.5 | 1,595.5 | 1.43× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 347.5 | 242.0 | 1.44× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 346.0 | 240.5 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,893.0 | 2,009.8 | 1.44× faster |
| sqrt | 1,024 elements | 584.2 | 403.8 | 1.45× faster |
| Column-major output: add | 16 × 8, int64, transposed | 353.0 | 243.5 | 1.45× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 351.5 | 242.0 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 327,380.5 | 224,173.5 | 1.46× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,423.0 | 3,696.0 | 1.47× faster |
| zeros | 3 elements | 130.0 | 88.1 | 1.48× faster |
| nvarray | 3 elements | 128.5 | 86.3 | 1.49× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,905.0 | 1.49× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 847.0 | 566.5 | 1.50× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 479.0 | 319.5 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 899.9 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,215.0 | 5,469.5 | 1.50× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,600.0 | 1,063.5 | 1.50× faster |
| random.seed | seed value | 1,437.5 | 951.0 | 1.51× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 371.5 | 245.5 | 1.51× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 370,019.5 | 244,253.5 | 1.51× faster |
| sqrt out | 512 elements | 470.0 | 310.0 | 1.52× faster |
| float64 | scalar 1,024 | 124.0 | 81.5 | 1.52× faster |
| float64 | scalar 3 | 124.5 | 81.5 | 1.53× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,051.0 | 3,304.5 | 1.53× faster |
| multiply | 1,024 elements | 454.7 | 297.0 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,350.0 | 3,460.5 | 1.55× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,509.5 | 3,562.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| empty | 3 elements | 126.8 | 81.6 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| integer multiply | 1,024 elements, int64 | 606.4 | 389.1 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| squared length | 16,384 values, stepped bool | 5,178.0 | 3,310.0 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 398.5 | 254.6 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 465.0 | 295.0 | 1.58× faster |
| arctan | 1,024 elements | 3,429.5 | 2,165.0 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,680.0 | 1.58× faster |
| iterable | 1,024 elements | 111.0 | 70.0 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 416.5 | 260.3 | 1.60× faster |
| random.rand | 1,024 elements | 4,110.0 | 2,567.5 | 1.60× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 484,661.5 | 302,441.5 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 402.9 | 251.4 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 9,200.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 305.0 | 190.0 | 1.61× faster |
| Array method: all | 1,024 elements | 807.9 | 502.9 | 1.61× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 867.0 | 538.5 | 1.61× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,650.0 | 1.61× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,700.0 | 1.61× faster |
| iterable | 3 elements | 111.5 | 69.0 | 1.62× faster |
| less | 1,024 elements | 424.7 | 262.7 | 1.62× faster |
| floor divide | 1,024 elements | 4,815.9 | 2,977.5 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,094.5 | 3,768.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| less equal | 1,024 elements | 405.9 | 250.5 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| arcsinh | 1,024 elements | 7,001.0 | 4,309.5 | 1.62× faster |
| greater | 1,024 elements | 407.2 | 250.6 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,501.9 | 1,535.9 | 1.63× faster |
| greater equal | 1,024 elements | 404.0 | 248.0 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,645.0 | 7,739.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| remainder | 3 elements | 251.1 | 152.4 | 1.65× faster |
| integer operator.greater | 1,024 elements, int64 | 419.7 | 253.6 | 1.65× faster |
| integer less | 1,024 elements, int64 | 412.4 | 249.1 | 1.66× faster |
| trunc | 3 elements | 244.5 | 147.5 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 413.4 | 249.2 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,150.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| array | 3 elements | 217.4 | 130.7 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| integer greater equal | 1,024 elements, int64 | 415.8 | 249.2 | 1.67× faster |
| integer subtract | 1,024 elements, int64 | 515.5 | 308.3 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 437.4 | 261.5 | 1.67× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,439.0 | 2,056.0 | 1.67× faster |
| bitwise or | 1,024 elements | 492.4 | 294.3 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 215.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,550.0 | 1.68× faster |
| not equal | 1,024 elements | 437.9 | 261.2 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 417.0 | 248.1 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| radians | 3 elements | 213.2 | 126.6 | 1.68× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 285.0 | 1.68× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,681.0 | 9,876.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,883.0 | 13,501.0 | 1.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.7 | 287.6 | 1.70× faster |
| deg2rad | 3 elements | 214.6 | 126.4 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.7 | 284.7 | 1.70× faster |
| fabs | 3 elements | 235.5 | 138.5 | 1.70× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,532.5 | 7,953.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 319.8 | 187.1 | 1.71× faster |
| Array method: flatten | 1,024 elements | 320.4 | 187.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer not equal | 1,024 elements, int64 | 452.5 | 263.5 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 502.4 | 292.5 | 1.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| mod | 3 elements | 249.7 | 144.8 | 1.72× faster |
| logical or | 1,024 elements | 748.6 | 433.0 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 433.9 | 250.7 | 1.73× faster |
| operator.xor | 1,024 elements | 490.4 | 282.9 | 1.73× faster |
| equal | 1,024 elements | 434.2 | 249.9 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,270.0 | 730.0 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,593.0 | 14,115.0 | 1.74× faster |
| isnan | 1,024 elements | 399.0 | 229.0 | 1.74× faster |
| Arguments: bincount weights | 512 elements | 960.0 | 550.0 | 1.75× faster |
| isinf | 1,024 elements | 395.5 | 226.5 | 1.75× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 501,524.0 | 287,200.5 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 761.5 | 434.5 | 1.75× faster |
| bitwise and | 1,024 elements | 494.5 | 281.6 | 1.76× faster |
| degrees | 3 elements | 217.7 | 123.8 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 634.2 | 360.2 | 1.76× faster |
| bitwise xor | 1,024 elements | 494.7 | 280.4 | 1.76× faster |
| fromiter | 3 elements | 435.0 | 246.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 220.0 | 1.77× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,196.6 | 2,356.2 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| arcsinh | 3 elements | 254.5 | 142.0 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 1,780.0 | 990.0 | 1.80× faster |
| integer subtract | 3 elements, int64 | 241.0 | 134.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 499.9 | 1.80× faster |
| sinh | 3 elements | 250.5 | 139.0 | 1.80× faster |
| count nonzero | 16,384 values, packed bool | 818.0 | 452.5 | 1.81× faster |
| empty like | 3 elements | 218.0 | 120.5 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 315.0 | 1.81× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 265.0 | 1.81× faster |
| concatenate | 1,024 elements | 753.0 | 415.5 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,070.0 | 1.81× faster |
| logical and | 1,024 elements | 749.0 | 412.7 | 1.81× faster |
| divide | 1,024 elements | 454.5 | 250.1 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.8 | 250.5 | 1.82× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 455.0 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 446.1 | 244.3 | 1.83× faster |
| log10 | 3 elements | 244.0 | 133.5 | 1.83× faster |
| Array method: flatten | 3 elements | 184.6 | 100.8 | 1.83× faster |
| allclose | 128 × 128, strided float64, broadcast column | 49,832.0 | 27,185.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Array method: copy | 3 elements | 175.8 | 95.7 | 1.84× faster |
| arcsin | 3 elements | 242.5 | 132.0 | 1.84× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| concatenate | 3 elements | 413.0 | 224.0 | 1.84× faster |
| ndim | 3 elements | 159.5 | 86.5 | 1.84× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,106.5 | 4,386.5 | 1.85× faster |
| integer add | 3 elements, int64 | 241.9 | 130.8 | 1.85× faster |
| true divide | 3 elements | 241.8 | 130.7 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,080.0 | 5,980.0 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,483.5 | 25,558.0 | 1.86× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 705.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| log1p | 3 elements | 244.0 | 131.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,045.0 | 2,707.5 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 810.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| integer minimum | 1,024 elements, int64 | 444.6 | 237.9 | 1.87× faster |
| expm1 | 3 elements | 242.5 | 129.5 | 1.87× faster |
| where(condition): 1d | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| ndim | 1,024 elements | 160.5 | 85.5 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 395.0 | 210.0 | 1.88× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 420.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 98.0 | 1.88× faster |
| exp | 1,024 elements | 3,234.5 | 1,715.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 450.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 899.9 | 1.89× faster |
| integer multiply | 3 elements, int64 | 243.2 | 128.7 | 1.89× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,235.0 | 1.89× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 990.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| exp | 3 elements | 239.5 | 126.0 | 1.90× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 420.0 | 1.90× faster |
| true divide | 1,024 elements | 479.4 | 251.5 | 1.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| subtract | 1,024 elements | 436.7 | 229.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 229.5 | 120.0 | 1.91× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| arctan | 3 elements | 243.5 | 127.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| Array method: max | 1,024 elements | 452.8 | 235.7 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| logical not | 1,024 elements | 674.3 | 350.2 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| divide | 3 elements | 253.0 | 130.4 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| logical xor | 3 elements | 244.5 | 125.0 | 1.96× faster |
| rad2deg | 3 elements | 226.6 | 115.8 | 1.96× faster |
| random.uniform | 1,024 elements | 4,900.0 | 2,501.0 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,300.0 | 1.96× faster |
| minimum | 1,024 elements | 436.9 | 222.6 | 1.96× faster |
| log | 3 elements | 244.5 | 124.5 | 1.96× faster |
| Output reuse: positive | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| floor divide | 3 elements | 249.5 | 126.7 | 1.97× faster |
| right shift | 3 elements | 241.5 | 122.6 | 1.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| log2 | 3 elements | 243.5 | 123.5 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,700.0 | 1.97× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 5,110.0 | 1.98× faster |
| expm1 | 1,024 elements | 3,901.5 | 1,968.5 | 1.98× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,450.0 | 1.98× faster |
| frombuffer.writable | 3 elements | 194.5 | 98.0 | 1.98× faster |
| trunc | 1,024 elements | 432.0 | 217.0 | 1.99× faster |
| log1p | 1,024 elements | 5,020.0 | 2,513.5 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 799.9 | 400.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 195.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,253.0 | 1,626.0 | 2.00× faster |
| fmax | 1,024 elements | 485.5 | 241.5 | 2.01× faster |
| integer add | 1,024 elements, int64 | 472.3 | 234.5 | 2.01× faster |
| operator.divmod | 3 elements | 564.3 | 280.1 | 2.01× faster |
| maximum | 1,024 elements | 442.9 | 219.3 | 2.02× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 500.0 | 2.02× faster |
| Array method: astype | 3 elements | 233.4 | 115.5 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 377.0 | 186.5 | 2.02× faster |
| Array method: min | 1,024 elements | 465.4 | 230.2 | 2.02× faster |
| empty like | 1,024 elements | 247.0 | 122.0 | 2.02× faster |
| logical or | 3 elements | 248.7 | 122.6 | 2.03× faster |
| isnan | 3 elements | 239.5 | 118.0 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| arctan2 | 3 elements | 271.6 | 133.6 | 2.03× faster |
| integer less equal | 3 elements, int64 | 240.6 | 118.3 | 2.03× faster |
| integer operator.add | 3 elements, int64 | 268.9 | 132.2 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,750.0 | 10,200.0 | 2.03× faster |
| signbit | 3 elements | 237.0 | 116.5 | 2.03× faster |
| integer pow | 3 elements, int64 | 254.4 | 125.0 | 2.04× faster |
| integer power | 3 elements, int64 | 242.0 | 118.9 | 2.04× faster |
| add | 1,024 elements | 460.4 | 226.0 | 2.04× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,325.5 | 9,941.5 | 2.04× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,308.0 | 1,128.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 430.0 | 210.0 | 2.05× faster |
| fmin | 1,024 elements | 492.0 | 240.0 | 2.05× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 239.9 | 116.7 | 2.06× faster |
| integer divmod | 3 elements, int64 | 546.0 | 265.4 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 389.8 | 189.1 | 2.06× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,847.8 | 1,861.1 | 2.07× faster |
| copy | 1,024 elements | 483.0 | 233.5 | 2.07× faster |
| column stack | 1,024 elements | 1,761.5 | 851.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| cos | 3 elements | 219.4 | 105.8 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| ceil | 1,024 elements | 370.7 | 178.7 | 2.07× faster |
| square | 3 elements | 239.0 | 115.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| isfinite | 3 elements | 245.5 | 118.0 | 2.08× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 476.5 | 229.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,150.0 | 2.09× faster |
| hypot | 3 elements | 244.3 | 116.6 | 2.10× faster |
| bitwise xor | 3 elements | 241.3 | 115.1 | 2.10× faster |
| absolute | 1,024 elements | 392.5 | 187.1 | 2.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,725.0 | 3,680.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| bitwise or | 3 elements | 240.8 | 114.6 | 2.10× faster |
| copy | 3 elements | 310.0 | 147.5 | 2.10× faster |
| integer operator.negative | 1,024 elements, int64 | 385.8 | 183.5 | 2.10× faster |
| isinf | 3 elements | 246.0 | 117.0 | 2.10× faster |
| negative | 1,024 elements | 366.0 | 174.0 | 2.10× faster |
| rint | 3 elements | 247.5 | 117.5 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| equal | 3 elements | 247.9 | 117.5 | 2.11× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 243.8 | 115.1 | 2.12× faster |
| left shift | 3 elements | 243.4 | 114.8 | 2.12× faster |
| abs | 1,024 elements | 366.4 | 172.7 | 2.12× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 684.5 | 322.5 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,420.0 | 1,140.0 | 2.12× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 410.0 | 193.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| integer greater | 3 elements, int64 | 246.5 | 115.8 | 2.13× faster |
| sin | 3 elements | 218.9 | 102.8 | 2.13× faster |
| square | 1,024 elements | 435.0 | 204.0 | 2.13× faster |
| integer equal | 3 elements, int64 | 253.2 | 118.7 | 2.13× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,594.0 | 746.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 420.0 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 280.0 | 2.14× faster |
| logical and | 3 elements | 247.5 | 115.4 | 2.14× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 412.0 | 192.0 | 2.15× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 205.0 | 2.15× faster |
| integer less | 3 elements, int64 | 255.3 | 118.9 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 258.7 | 120.4 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 570.0 | 2.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,750.0 | 5,000.0 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| unique: return counts | 512 elements | 7,610.0 | 3,535.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| floor | 1,024 elements | 371.2 | 171.9 | 2.16× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 939.5 | 435.0 | 2.16× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 419.0 | 193.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| fmin.different | 1,024 elements | 460.5 | 212.5 | 2.17× faster |
| sign | 3 elements | 219.8 | 101.4 | 2.17× faster |
| integer operator.multiply | 3 elements, int64 | 263.5 | 121.3 | 2.17× faster |
| isscalar | 1,024 elements | 544.5 | 250.5 | 2.17× faster |
| squared length | 16,384 values, packed bool | 819.5 | 376.5 | 2.18× faster |
| tan | 3 elements | 218.6 | 100.4 | 2.18× faster |
| integer operator.subtract | 3 elements, int64 | 267.6 | 122.7 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| less | 3 elements | 248.6 | 113.9 | 2.18× faster |
| integer not equal | 3 elements, int64 | 241.7 | 110.6 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 480.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 240.3 | 109.6 | 2.19× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 381.5 | 174.0 | 2.19× faster |
| invert | 3 elements | 223.0 | 101.7 | 2.19× faster |
| operator.floordiv | 3 elements | 264.4 | 120.2 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| left shift | 1,024 elements | 507.1 | 230.0 | 2.20× faster |
| sign | 1,024 elements | 735.6 | 333.4 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,000.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,490.0 | 2.21× faster |
| size | 1,024 elements | 197.0 | 89.0 | 2.21× faster |
| bitwise and | 3 elements | 255.0 | 115.2 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,160.0 | 2,780.0 | 2.22× faster |
| integer maximum | 3 elements, int64 | 252.5 | 113.9 | 2.22× faster |
| Array method: astype | 1,024 elements | 471.7 | 212.5 | 2.22× faster |
| less equal | 3 elements | 249.8 | 112.3 | 2.22× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 406.0 | 182.5 | 2.22× faster |
| right shift | 1,024 elements | 548.8 | 246.5 | 2.23× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 220.0 | 2.23× faster |
| size | 3 elements | 199.5 | 89.5 | 2.23× faster |
| bitwise invert | 3 elements | 226.5 | 101.6 | 2.23× faster |
| arccos | 3 elements | 222.6 | 99.8 | 2.23× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 243.4 | 109.1 | 2.23× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,104.0 | 941.5 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 261.6 | 117.0 | 2.24× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 670.0 | 2.24× faster |
| isscalar | 3 elements | 549.5 | 245.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,500.0 | 2.24× faster |
| integer remainder | 3 elements, int64 | 255.3 | 113.7 | 2.25× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 967.5 | 430.5 | 2.25× faster |
| rint | 1,024 elements | 430.5 | 191.5 | 2.25× faster |
| minimum | 3 elements | 244.4 | 108.7 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| nanmax | 1,024 elements, finite/NaN | 1,875.0 | 832.0 | 2.25× faster |
| bitwise not | 3 elements | 217.4 | 96.4 | 2.26× faster |
| integer negative | 3 elements, int64 | 230.3 | 102.0 | 2.26× faster |
| isfinite | 1,024 elements | 391.5 | 173.0 | 2.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 9,300.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 4,700.0 | 2.27× faster |
| signbit | 1,024 elements | 370.0 | 163.0 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| greater equal | 3 elements | 248.0 | 109.1 | 2.27× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,828.0 | 6,523.0 | 2.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.2 | 96.4 | 2.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| atleast 1d | 3 elements | 215.5 | 94.5 | 2.28× faster |
| arcsin | 1,024 elements | 4,138.5 | 1,814.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 215.0 | 94.0 | 2.29× faster |
| integer positive | 3 elements, int64 | 217.4 | 94.9 | 2.29× faster |
| result type | 3 elements | 166.1 | 72.5 | 2.29× faster |
| copysign | 3 elements | 258.0 | 112.5 | 2.29× faster |
| maximum | 3 elements | 247.5 | 107.9 | 2.29× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 537.0 | 233.5 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,841.5 | 6,443.5 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,555.0 | 675.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| integer absolute | 3 elements, int64 | 216.4 | 93.7 | 2.31× faster |
| operator.right shift | 1,024 elements | 564.9 | 244.4 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 712.5 | 307.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,400.0 | 2.32× faster |
| column stack | 3 elements | 1,147.0 | 494.5 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 282.4 | 121.4 | 2.33× faster |
| integer abs | 3 elements, int64 | 218.0 | 93.7 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,000.0 | 4,720.0 | 2.33× faster |
| nanmin | 1,024 elements, finite/NaN | 1,826.5 | 783.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| logical not | 3 elements | 229.2 | 98.2 | 2.33× faster |
| vstack | 1,024 elements | 1,767.5 | 757.0 | 2.33× faster |
| operator.left shift | 1,024 elements | 533.3 | 228.4 | 2.33× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,065.0 | 21,439.0 | 2.34× faster |
| bincount | 3 elements | 253.0 | 108.0 | 2.34× faster |
| negative | 3 elements | 227.0 | 96.7 | 2.35× faster |
| greater | 3 elements | 261.5 | 111.3 | 2.35× faster |
| operator.right shift | 3 elements | 270.5 | 115.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 436.0 | 184.9 | 2.36× faster |
| copysign | 1,024 elements | 750.0 | 318.0 | 2.36× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,140.0 | 2.36× faster |
| reshape | 1,024 elements | 502.0 | 212.5 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| arccos | 1,024 elements | 4,286.1 | 1,812.3 | 2.37× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,626.5 | 3,220.5 | 2.37× faster |
| integer operator.less | 3 elements, int64 | 264.2 | 111.3 | 2.37× faster |
| atleast 2d | 1,024 elements | 406.5 | 171.0 | 2.38× faster |
| operator.left shift | 3 elements | 284.6 | 119.7 | 2.38× faster |
| fmax | 3 elements | 267.5 | 112.5 | 2.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.5 | 117.1 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| not equal | 3 elements | 262.4 | 110.2 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 217.1 | 90.9 | 2.39× faster |
| bitwise invert | 1,024 elements | 444.3 | 186.0 | 2.39× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer abs | 1,024 elements, int64 | 439.2 | 183.4 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| sqrt | 3 elements | 221.2 | 92.1 | 2.40× faster |
| absolute | 3 elements | 219.9 | 91.4 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 218.7 | 90.7 | 2.41× faster |
| atleast 2d | 3 elements | 414.0 | 171.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,100.0 | 2.41× faster |
| positive | 3 elements | 217.6 | 90.1 | 2.42× faster |
| abs | 3 elements | 230.9 | 95.6 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,900.0 | 1,200.0 | 2.42× faster |
| divmod | 1,024 elements | 5,192.9 | 2,143.2 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| power | 1,024 elements | 6,809.7 | 2,809.8 | 2.42× faster |
| integer operator.equal | 3 elements, int64 | 272.4 | 112.3 | 2.43× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,470.0 | 2.43× faster |
| pow | 1,024 elements | 6,816.4 | 2,804.3 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| unravel index | 3 elements | 526.0 | 216.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,800.0 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 266.3 | 109.3 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 267.3 | 109.7 | 2.44× faster |
| fmin | 3 elements | 274.5 | 112.5 | 2.44× faster |
| operator.xor | 3 elements | 272.2 | 111.5 | 2.44× faster |
| vstack | 3 elements | 1,291.5 | 528.5 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 46,925.5 | 19,189.5 | 2.45× faster |
| integer operator.greater | 3 elements, int64 | 268.1 | 109.6 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 420.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 3,040.0 | 2.46× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 240.0 | 2.46× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,074.5 | 437.0 | 2.46× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,771.0 | 1,940.0 | 2.46× faster |
| Array method: max | 3 elements | 374.6 | 152.0 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 459.5 | 186.2 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer operator.add | 1,024 elements, int64 | 510.4 | 206.5 | 2.47× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 550.0 | 2.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 778.5 | 314.0 | 2.48× faster |
| bitwise not | 1,024 elements | 442.2 | 178.1 | 2.48× faster |
| frombuffer | 1,024 elements | 221.0 | 89.0 | 2.48× faster |
| bool | scalar 1,024 | 189.0 | 76.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| frombuffer | 3 elements | 221.5 | 89.0 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.0 | 182.0 | 2.49× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,141.5 | 4,473.5 | 2.49× faster |
| integer operator.bitwise and | 3 elements, int64 | 283.9 | 113.9 | 2.49× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,151.0 | 4,471.5 | 2.49× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 2,620.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 340.0 | 2.50× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,292.5 | 40,878.0 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 272.3 | 108.5 | 2.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,700.0 | 2.51× faster |
| searchsorted | 1,024 elements | 9,345.5 | 3,721.0 | 2.51× faster |
| arange | 3 elements | 282.3 | 112.2 | 2.52× faster |
| unravel index | 1,024 elements | 1,837.5 | 729.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,150.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,800.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| result type | 1,024 elements | 173.0 | 68.1 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| integer positive | 1,024 elements, int64 | 459.6 | 180.9 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 4,200.0 | 2.55× faster |
| Array method: min | 3 elements | 376.0 | 147.3 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| round.decimals | 3 elements | 1,665.5 | 651.5 | 2.56× faster |
| operator.divmod | 1,024 elements | 1,960.4 | 766.7 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 3,850.0 | 2.56× faster |
| operator.floordiv | 1,024 elements | 1,282.6 | 501.2 | 2.56× faster |
| full | 1,024 elements | 765.5 | 298.5 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,925.1 | 750.6 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| ceil | 3 elements | 218.4 | 84.8 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 236.8 | 91.8 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| diag | 32 elements | 990.0 | 383.0 | 2.58× faster |
| invert | 1,024 elements | 451.5 | 174.6 | 2.59× faster |
| integer floor divide | 1,024 elements, int64 | 1,244.9 | 481.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,260.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 440.0 | 2.59× faster |
| around.decimals | 3 elements | 1,638.0 | 632.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 300.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 999.9 | 2.60× faster |
| power | 3 elements | 261.3 | 100.4 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 233.1 | 89.5 | 2.60× faster |
| diagonal | 32 × 32 | 522.0 | 200.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,600.0 | 2.61× faster |
| pow | 3 elements | 260.8 | 99.8 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.less equal | 3 elements, int64 | 288.0 | 109.6 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,500.0 | 2.63× faster |
| 2D vector unary plus | pre-existing rows | 233.4 | 88.6 | 2.63× faster |
| sinh | 1,024 elements | 6,471.0 | 2,454.0 | 2.64× faster |
| shape | 1,024 elements | 183.5 | 69.5 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| array equiv | 1,024 elements | 1,345.5 | 509.0 | 2.64× faster |
| floor | 3 elements | 229.3 | 86.7 | 2.64× faster |
| Array method: prod | 3 elements | 466.5 | 176.0 | 2.65× faster |
| reshape | 3 elements | 505.5 | 190.5 | 2.65× faster |
| 3D vector unary plus | pre-existing rows | 233.4 | 87.9 | 2.66× faster |
| log2 | 1,024 elements | 3,686.5 | 1,387.5 | 2.66× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 2,090.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| around.decimals | 1,024 elements | 2,298.5 | 861.0 | 2.67× faster |
| log | 1,024 elements | 3,699.0 | 1,385.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,600.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,150.0 | 2.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,565.0 | 2,080.0 | 2.68× faster |
| integer operator.invert | 3 elements, int64 | 248.2 | 92.7 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,250.0 | 4,200.0 | 2.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 420.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,250.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,100.0 | 2.68× faster |
| where(condition): 2d | 512 × 2 | 4,160.0 | 1,550.0 | 2.68× faster |
| shape | 3 elements | 184.0 | 68.5 | 2.69× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| nonzero | 3 elements | 410.5 | 152.5 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| multiply | 3 elements | 242.9 | 90.1 | 2.70× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.0 | 880.0 | 2.70× faster |
| diag | 3 elements | 777.5 | 288.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| subtract | 3 elements | 243.1 | 89.9 | 2.70× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 2,640.0 | 2.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 6,100.0 | 2.70× faster |
| transpose | 16 × 64 | 308.5 | 114.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 245.5 | 90.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 670.0 | 2.72× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,630.0 | 600.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 4,300.0 | 2.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,900.0 | 1,800.0 | 2.72× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 290.0 | 2.72× faster |
| transpose | 1 × 3 | 309.5 | 113.5 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| eye | 2 × 2 | 779.5 | 285.5 | 2.73× faster |
| 2D vector negation | pre-existing rows | 237.8 | 87.0 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 750.0 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 730.0 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| array equal | 1,024 elements | 1,131.5 | 412.5 | 2.74× faster |
| Arguments: unique equal nan | 512 elements | 7,330.0 | 2,670.0 | 2.75× faster |
| add | 3 elements | 256.1 | 93.2 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| eye | 32 × 32 | 1,064.0 | 386.5 | 2.75× faster |
| Array method: any | 3 elements | 716.0 | 260.0 | 2.75× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 435.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,450.0 | 4,500.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,740.0 | 1,710.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| integer operator.invert | 1,024 elements, int64 | 469.5 | 169.1 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| round.decimals | 1,024 elements | 2,403.0 | 863.5 | 2.78× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,594.0 | 6,681.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,250.0 | 4,400.0 | 2.78× faster |
| arctan2 | 1,024 elements | 8,824.4 | 3,169.4 | 2.78× faster |
| diagonal | 1 × 3 | 525.0 | 188.5 | 2.79× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 560.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| array equiv | 3 elements | 1,036.5 | 370.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 660.0 | 2.80× faster |
| Arguments: index range | 512 × 3, float64 | 18,020.0 | 6,410.0 | 2.81× faster |
| sort | 3 elements, non-monotonic | 575.0 | 204.5 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.0 | 330.0 | 2.82× faster |
| outer | 1,024 elements | 6,423.5 | 2,277.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 245.9 | 86.9 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 980.0 | 2.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 800.0 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 4,200.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 770.0 | 2.87× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,240.0 | 780.0 | 2.87× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.0 | 3,570.0 | 2.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,150.0 | 400.0 | 2.88× faster |
| fmin.different | 3 elements | 244.5 | 85.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,800.0 | 4,100.0 | 2.88× faster |
| ones | 1,024 elements | 783.2 | 272.0 | 2.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 760.0 | 2.88× faster |
| flip | 1,024 elements | 350.5 | 121.5 | 2.88× faster |
| broadcast arrays | 3 elements | 951.0 | 329.5 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 450.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 899.9 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 316.5 | 109.5 | 2.89× faster |
| Output reuse: std | 512 × 3, float64 | 15,000.0 | 5,180.0 | 2.90× faster |
| full like | 1,024 elements | 918.0 | 317.0 | 2.90× faster |
| 3D vector addition | pre-existing rows | 265.2 | 91.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| 2D vector addition | pre-existing rows | 265.5 | 91.1 | 2.91× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,600.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| Array method: sum | 1,024 elements | 510.3 | 174.5 | 2.92× faster |
| flip | 3 elements | 356.5 | 120.5 | 2.96× faster |
| normalize | 1,024 elements | 1,862.5 | 626.6 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,000.0 | 2.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 371.8 | 124.9 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 140.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 899.9 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,728.0 | 4,870.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| bool | scalar 3 | 241.0 | 79.5 | 3.03× faster |
| array equal | 3 elements | 832.5 | 273.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| int64 | scalar 1,024 | 215.0 | 70.5 | 3.05× faster |
| interp.periodic | 1,024 elements | 25,261.0 | 8,279.0 | 3.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,506.7 | 493.8 | 3.05× faster |
| all | 1,024 elements | 1,353.0 | 442.5 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,000.0 | 3.06× faster |
| stack | 1,024 elements | 1,804.0 | 589.3 | 3.06× faster |
| squeeze | 1 × 3 | 233.0 | 76.0 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| count nonzero | 3 elements | 236.5 | 77.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| int64 | scalar 3 | 216.0 | 70.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| intp | scalar 3 | 215.5 | 69.5 | 3.10× faster |
| integer power | 1,024 elements, int64 | 1,561.0 | 503.4 | 3.10× faster |
| logical xor | 1,024 elements | 897.7 | 289.2 | 3.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 730.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 850.0 | 3.12× faster |
| Array method: prod | 1,024 elements | 1,707.5 | 547.5 | 3.12× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.8 | 84.9 | 3.12× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,708.0 | 547.5 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| intp | scalar 1,024 | 219.5 | 70.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.4 | 84.2 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,900.0 | 3.14× faster |
| divmod | 3 elements | 541.4 | 172.2 | 3.14× faster |
| frombuffer.offset | 3 elements | 412.0 | 131.0 | 3.15× faster |
| trace | 1 × 3 | 760.0 | 241.0 | 3.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| integer pow | 1,024 elements, int64 | 1,559.1 | 493.7 | 3.16× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,278.0 | 4,835.0 | 3.16× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| arange | 1,024 elements | 657.7 | 208.1 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,700.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 416.0 | 131.0 | 3.18× faster |
| fliplr | 3 elements | 282.0 | 88.5 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 15,070.0 | 4,720.0 | 3.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,825.0 | 570.0 | 3.20× faster |
| positive | 1,024 elements | 607.8 | 189.7 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 440.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,175.0 | 4,735.0 | 3.20× faster |
| trace | 32 × 32 | 796.5 | 248.5 | 3.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: stack | 8 × 3, float64 | 1,685.0 | 520.0 | 3.24× faster |
| fliplr | 1,024 elements | 285.5 | 88.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| count nonzero | 1,024 elements | 513.5 | 158.0 | 3.25× faster |
| random.randint | 1,024 elements | 8,967.5 | 2,752.5 | 3.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,405.7 | 430.7 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 740.0 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,500.0 | 3.29× faster |
| squared length | 128 values, stepped bool | 222.0 | 67.5 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 650.0 | 3.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 650.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 999.9 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 999.9 | 3.30× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,083.5 | 630.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,500.0 | 3.31× faster |
| 2D vector subtraction | pre-existing rows | 278.3 | 84.0 | 3.31× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 380.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| matmul | 3 elements | 450.8 | 135.8 | 3.32× faster |
| take | 1,024 elements | 1,417.5 | 426.5 | 3.32× faster |
| integer mod | 1,024 elements, int64 | 1,647.6 | 494.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 3D vector subtraction | pre-existing rows | 281.2 | 84.2 | 3.34× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,840.0 | 4,740.0 | 3.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 2,110.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| Arguments: interp period | 512 elements | 10,185.0 | 3,030.0 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 950.0 | 3.37× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 430.0 | 3.37× faster |
| Array protocol: iter | 3 int64 elements | 453.9 | 134.5 | 3.37× faster |
| linspace: dtype=float64 | 512 samples | 3,240.0 | 960.0 | 3.38× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 240.0 | 3.38× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,816.0 | 3,487.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Array protocol: repr | 1,024 int64 elements | 19,404.0 | 5,722.0 | 3.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 999.9 | 3.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 950.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| integer remainder | 1,024 elements, int64 | 1,689.9 | 493.4 | 3.43× faster |
| isneginf | 1,024 elements | 1,209.5 | 352.5 | 3.43× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| broadcast arrays | 1,024 elements | 950.5 | 275.5 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 350.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,850.0 | 3.46× faster |
| moveaxis | 1 × 3 | 2,019.5 | 583.0 | 3.46× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 560.0 | 3.46× faster |
| random.rand | 3 elements | 462.0 | 133.0 | 3.47× faster |
| diff | 1,024 elements | 1,640.0 | 471.5 | 3.48× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,010.0 | 2,590.0 | 3.48× faster |
| moveaxis | 16 × 64 | 2,018.0 | 578.0 | 3.49× faster |
| argmax | 1,024 elements | 1,083.0 | 310.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| log10 | 1,024 elements | 5,302.0 | 1,512.0 | 3.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 510.0 | 3.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 950.0 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.7 | 144.5 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| cumprod | 1,024 elements | 4,667.3 | 1,321.8 | 3.53× faster |
| count nonzero | 128 values, packed bool | 192.5 | 54.5 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.1 | 143.7 | 3.54× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 1,410.0 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| Array method: any | 1,024 elements | 963.0 | 271.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| flatnonzero | 3 elements | 777.5 | 218.5 | 3.56× faster |
| diff | 3 elements | 1,365.0 | 383.5 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.6 | 143.4 | 3.56× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 2,240.0 | 3.56× faster |
| mod | 1,024 elements | 4,870.4 | 1,365.6 | 3.57× faster |
| meshgrid | two 32-element vectors | 8,127.0 | 2,276.5 | 3.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,405.5 | 3,459.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,950.0 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.0 | 580.0 | 3.59× faster |
| ix  | 1,024 elements | 1,658.3 | 460.8 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 492.1 | 136.7 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 300.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 499.9 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 795.0 | 220.0 | 3.61× faster |
| identity | 32 × 32 | 1,482.0 | 410.0 | 3.61× faster |
| Array method: sum | 3 elements | 379.6 | 105.0 | 3.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 600.0 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,450.0 | 3.62× faster |
| squared distance | 1,024 elements | 1,245.2 | 343.9 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| remainder | 1,024 elements | 4,912.8 | 1,354.8 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| stack | 3 elements | 1,331.6 | 365.5 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 501.3 | 137.3 | 3.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,730.8 | 473.0 | 3.66× faster |
| squared length | 128 values, packed bool | 194.0 | 53.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 899.9 | 3.67× faster |
| vecdot | 3 elements | 409.0 | 111.0 | 3.68× faster |
| ravel multi index | 3 elements | 632.0 | 171.5 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.0 | 143.5 | 3.69× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,666.0 | 1,265.5 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.3 | 138.3 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 235.0 | 3.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 270.0 | 3.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,585.0 | 1,505.0 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 560.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| linalg.norm | 1,024 elements | 1,245.0 | 334.6 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| ix  | 3 elements | 1,659.8 | 445.7 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 550.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 480.0 | 3.73× faster |
| ones like | 1,024 elements | 1,124.0 | 301.0 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 950.0 | 3.74× faster |
| fromiter | 1,024 elements | 14,159.0 | 3,789.0 | 3.74× faster |
| identity | 2 × 2 | 1,173.5 | 314.0 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 460.0 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 270.0 | 3.74× faster |
| integer operator.matmul | 3 elements, int64 | 461.4 | 123.1 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.6 | 134.0 | 3.75× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 514.2 | 136.9 | 3.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| Arguments: fromiter count | 512 Python integers | 7,345.0 | 1,940.0 | 3.79× faster |
| Output reuse: var | 512 × 3, float64 | 14,465.0 | 3,820.0 | 3.79× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 800.0 | 3.79× faster |
| where | 1,024 elements | 1,065.9 | 281.1 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as left operand | 527.5 | 138.7 | 3.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.0 | 138.5 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.0 | 136.8 | 3.82× faster |
| integer divide | 3 elements, int64 | 531.5 | 138.8 | 3.83× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 965.0 | 252.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| integer true divide | 3 elements, int64 | 510.8 | 132.9 | 3.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,780.0 | 463.0 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.5 | 137.5 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| radians | 1,024 elements | 1,183.5 | 306.5 | 3.86× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,240.0 | 580.0 | 3.86× faster |
| broadcast shapes | 3 elements | 896.5 | 232.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 516.0 | 133.2 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,020.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 462.0 | 118.5 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 411.5 | 105.3 | 3.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,150.0 | 3.91× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,138.0 | 3,100.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 540.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 750.0 | 3.93× faster |
| linspace: dtype=bool | 512 samples | 3,620.0 | 920.0 | 3.93× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,483.0 | 3,171.5 | 3.94× faster |
| rollaxis | 1 × 3 | 500.0 | 127.0 | 3.94× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 904.5 | 228.5 | 3.96× faster |
| 2D vector subtraction | existing row, tuple as left operand | 421.3 | 106.3 | 3.96× faster |
| rollaxis | 16 × 64 | 504.0 | 127.0 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 541.5 | 136.4 | 3.97× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,952.5 | 4,269.5 | 3.97× faster |
| broadcast shapes | 1,024 elements | 922.0 | 232.0 | 3.97× faster |
| 2D vector addition | existing row, tuple as left operand | 424.2 | 106.7 | 3.98× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 440.0 | 3.98× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.0 | 106.2 | 4.00× faster |
| where | 3 elements | 508.8 | 127.0 | 4.01× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 898.5 | 223.5 | 4.02× faster |
| matmul | 1,024 elements | 927.4 | 230.5 | 4.02× faster |
| integer divide | 1,024 elements, int64 | 1,209.7 | 300.5 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.0 | 106.0 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.8 | 136.4 | 4.04× faster |
| hstack | 1,024 elements | 1,378.9 | 341.1 | 4.04× faster |
| deg2rad | 1,024 elements | 1,177.4 | 290.9 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.8 | 106.3 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 370.0 | 4.08× faster |
| repeat | 1,024 elements | 1,877.0 | 459.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,100.0 | 4.09× faster |
| expand dims | 3 elements | 1,174.5 | 287.0 | 4.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,975.0 | 1,215.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,050.0 | 500.0 | 4.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,105.0 | 1,240.0 | 4.12× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,100.0 | 4.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,600.0 | 3,535.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 145.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| rad2deg | 1,024 elements | 1,179.5 | 284.2 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 190.0 | 4.16× faster |
| 3D vector addition | existing row, tuple as left operand | 442.6 | 106.4 | 4.16× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,155.5 | 12,295.5 | 4.16× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,330.0 | 1,760.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 300.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 599.9 | 4.17× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,238.0 | 14,691.5 | 4.17× faster |
| integer true divide | 1,024 elements, int64 | 1,198.7 | 287.5 | 4.17× faster |
| full | 3 elements | 503.5 | 120.5 | 4.18× faster |
| degrees | 1,024 elements | 1,187.6 | 284.2 | 4.18× faster |
| 2D vector addition | existing row, tuple as right operand | 445.3 | 106.5 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 550.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 443.4 | 105.9 | 4.19× faster |
| broadcast to | 1,024 elements | 1,610.0 | 384.5 | 4.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,655.0 | 5,169.3 | 4.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,010.0 | 4.22× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,250.0 | 4.22× faster |
| expand dims | 1,024 elements | 1,209.5 | 286.0 | 4.23× faster |
| zeros like: dtype=bool | 8 elements | 805.0 | 190.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 447.2 | 105.2 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.1 | 103.1 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 451.3 | 105.7 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| isposinf | 1,024 elements | 1,515.5 | 353.5 | 4.29× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,730.0 | 870.0 | 4.29× faster |
| unique: return index | 512 elements | 8,935.0 | 2,080.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.2 | 102.9 | 4.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 1,300.0 | 4.31× faster |
| Array method: all | 3 elements | 630.4 | 146.2 | 4.31× faster |
| integer operator.true divide | 3 elements, int64 | 533.1 | 123.6 | 4.31× faster |
| broadcast to | 3 elements | 1,661.0 | 384.5 | 4.32× faster |
| full like | 3 elements | 636.0 | 147.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 390.0 | 4.33× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,350.0 | 1,230.0 | 4.35× faster |
| Arguments: var correction | 512 × 3, float64 | 15,320.0 | 3,520.0 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 22,053.5 | 5,047.1 | 4.37× faster |
| cumsum | 1,024 elements | 4,476.5 | 1,023.5 | 4.37× faster |
| ptp | 1,024 elements | 1,632.5 | 372.5 | 4.38× faster |
| array split | 1,024 elements | 4,451.0 | 1,014.5 | 4.39× faster |
| 3D vector subtraction | existing row, tuple as left operand | 465.7 | 106.1 | 4.39× faster |
| 3D vector addition | existing row, tuple as right operand | 467.3 | 106.4 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| interp | 3 elements | 564.0 | 127.5 | 4.42× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,330.0 | 3,465.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| clip | 1,024 elements | 1,623.8 | 365.9 | 4.44× faster |
| repeat | 3 elements | 636.0 | 143.0 | 4.45× faster |
| indices | 32 × 32 | 2,498.5 | 558.0 | 4.48× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 960.0 | 4.49× faster |
| interp.unordered | 3 elements | 588.5 | 131.0 | 4.49× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,256.4 | 279.5 | 4.50× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,595.0 | 3,021.5 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| split | 1,024 elements | 4,939.5 | 1,091.5 | 4.53× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,552.0 | 5,849.5 | 4.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,400.0 | 4.54× faster |
| meshgrid | two 3-element vectors | 7,318.5 | 1,607.5 | 4.55× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 625.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,330.0 | 6,390.0 | 4.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,295.0 | 500.0 | 4.59× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,570.0 | 6,440.0 | 4.59× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 487.9 | 106.2 | 4.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,820.0 | 830.0 | 4.60× faster |
| dot | 3 elements | 359.8 | 78.1 | 4.61× faster |
| split | 3 elements | 4,341.5 | 942.0 | 4.61× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,655.0 | 1,010.0 | 4.61× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,010.0 | 870.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,880.0 | 620.0 | 4.65× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,700.0 | 1,010.0 | 4.65× faster |
| array split | 3 elements | 3,909.5 | 840.0 | 4.65× faster |
| operator.matmul | 3 elements | 440.0 | 94.5 | 4.66× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,600.0 | 980.0 | 4.69× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,090.0 | 870.0 | 4.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 377.5 | 80.0 | 4.72× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 205.0 | 4.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,945.0 | 410.0 | 4.74× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,000.0 | 4.75× faster |
| 2D vector cross product | pre-existing rows | 343.3 | 72.2 | 4.75× faster |
| vecdot | 1,024 elements | 875.5 | 184.0 | 4.76× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,045.0 | 1,480.0 | 4.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 380.0 | 4.76× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 379.5 | 79.5 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| 3D vector dot product | pre-existing rows | 355.7 | 74.3 | 4.79× faster |
| hypot | 1,024 elements | 4,353.8 | 904.4 | 4.81× faster |
| distance | 1,024 elements | 1,732.1 | 359.4 | 4.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,750.0 | 1,400.0 | 4.82× faster |
| take | 3 elements | 664.5 | 137.5 | 4.83× faster |
| Output reuse: take | 512 × 3, float64 | 2,030.0 | 420.0 | 4.83× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 380.0 | 4.84× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 48,899.0 | 10,085.5 | 4.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 970.0 | 4.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,370.0 | 5,420.0 | 4.87× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,510.0 | 310.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| around | 1,024 elements | 967.5 | 198.0 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| operator.matmul | 1,024 elements | 869.0 | 177.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D vector dot product | pre-existing rows | 363.5 | 73.6 | 4.94× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,759.0 | 355.0 | 4.95× faster |
| Array method: mean | 1,024 elements | 1,661.0 | 335.0 | 4.96× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,644.5 | 329.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,005.0 | 1,800.0 | 5.00× faster |
| dot | 1,024 elements | 827.1 | 165.3 | 5.00× faster |
| array | 1,024 elements | 19,396.0 | 3,867.1 | 5.02× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,691.0 | 337.0 | 5.02× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,686.5 | 335.5 | 5.03× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,065.0 | 5,370.0 | 5.04× faster |
| argwhere | 1,024 elements | 3,697.1 | 733.5 | 5.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 490.0 | 5.04× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,695.0 | 336.0 | 5.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,050.0 | 800.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,725.0 | 340.0 | 5.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,680.0 | 920.0 | 5.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,702.5 | 6,938.0 | 5.15× faster |
| Array method: mean | 3 elements | 1,418.5 | 275.5 | 5.15× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| round | 1,024 elements | 889.4 | 171.4 | 5.19× faster |
| bincount | 1,024 elements | 1,255.5 | 241.5 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,476.5 | 6,608.5 | 5.22× faster |
| inner | 1,024 elements | 927.5 | 177.0 | 5.24× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 450.0 | 5.24× faster |
| interp | 1,024 elements | 3,386.0 | 644.5 | 5.25× faster |
| squared length | 1,024 elements | 814.2 | 154.9 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,152.5 | 1,167.5 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,601.9 | 1,247.0 | 5.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 440.0 | 5.30× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 200.0 | 5.30× faster |
| 3D vector squared length | pre-existing rows | 375.9 | 70.6 | 5.32× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 330.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 180.0 | 5.39× faster |
| 2D vector squared length | pre-existing rows | 377.3 | 70.0 | 5.39× faster |
| inner | 3 elements | 488.0 | 90.5 | 5.39× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 330.0 | 5.39× faster |
| prod | 1,024 elements | 2,406.5 | 446.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| determinant | 32 × 32 | 6,441.0 | 1,191.4 | 5.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 300.0 | 5.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| nonzero | 1,024 elements | 2,299.5 | 421.5 | 5.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| amax | 1,024 elements | 1,086.3 | 196.1 | 5.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 595.0 | 5.55× faster |
| amin | 1,024 elements | 1,091.3 | 196.6 | 5.55× faster |
| flatnonzero | 1,024 elements | 2,685.0 | 480.5 | 5.59× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 340.0 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 480.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 1,700.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 799.9 | 5.63× faster |
| squared length | 3 elements | 395.4 | 70.1 | 5.64× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,995.0 | 530.0 | 5.65× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,818.5 | 1,197.5 | 5.69× faster |
| argmin | 1,024 elements | 1,080.0 | 188.0 | 5.74× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,825.0 | 1,183.5 | 5.77× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,710.0 | 2,890.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,545.0 | 440.0 | 5.78× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 150.0 | 5.80× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: prod | 8 × 3, float64 | 1,285.0 | 220.0 | 5.84× faster |
| diagflat | 32 elements | 2,648.5 | 452.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,781.0 | 641.5 | 5.89× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,470.0 | 4,816.0 | 5.91× faster |
| isclose | 1,024 elements | 10,564.5 | 1,777.0 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,410.0 | 6.03× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: unique options | 512 elements | 16,880.0 | 2,790.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| zeros like | 1,024 elements | 952.3 | 157.0 | 6.07× faster |
| Array protocol: contains | 1,024 int64 elements | 1,235.0 | 203.1 | 6.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,345.0 | 1,700.0 | 6.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,080.0 | 1,650.0 | 6.11× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| around | 3 elements | 730.0 | 119.0 | 6.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,070.0 | 1,640.0 | 6.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,290.0 | 210.0 | 6.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 220.0 | 6.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,800.0 | 6.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,775.0 | 440.0 | 6.31× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,258.5 | 199.5 | 6.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 450.0 | 6.31× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 1,900.0 | 6.32× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| random.uniform | 3 elements | 1,124.0 | 177.5 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| ones | 3 elements | 543.3 | 85.5 | 6.35× faster |
| hstack | 3 elements | 917.8 | 144.4 | 6.36× faster |
| Output reuse: any | 8 × 3, float64 | 1,335.0 | 210.0 | 6.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,400.0 | 220.0 | 6.36× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,655.0 | 4,020.0 | 6.38× faster |
| argmax | 3 elements | 793.0 | 124.0 | 6.40× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| argmin | 3 elements | 801.5 | 124.0 | 6.46× faster |
| ones like | 3 elements | 805.0 | 124.0 | 6.49× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 160.0 | 6.50× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,161.0 | 178.0 | 6.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| outer | 3 elements | 1,104.0 | 169.0 | 6.53× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 450.0 | 6.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 600.0 | 6.58× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,433.5 | 3,859.5 | 6.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,315.0 | 1,110.0 | 6.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,455.0 | 4,010.0 | 6.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,395.0 | 2,330.0 | 6.61× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 410.0 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| sum | 1,024 elements | 1,120.5 | 169.1 | 6.63× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,460.0 | 3,990.0 | 6.63× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 830.0 | 6.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,000.0 | 6.70× faster |
| searchsorted | 3 elements | 661.0 | 97.5 | 6.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 1,700.0 | 6.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 250.0 | 6.84× faster |
| round | 3 elements | 667.4 | 97.4 | 6.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,350.0 | 4,270.0 | 6.87× faster |
| unique: return index | 8 elements | 2,890.0 | 420.0 | 6.88× faster |
| argsort | 3 elements, non-monotonic | 919.5 | 133.0 | 6.91× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,670.5 | 241.0 | 6.93× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 190.0 | 6.95× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 494.0 | 71.0 | 6.96× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,773.5 | 254.0 | 6.98× faster |
| tile | 1,024 elements | 2,249.5 | 321.0 | 7.01× faster |
| linspace | 1,024 elements | 3,269.4 | 466.1 | 7.01× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 1,700.0 | 7.03× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,665.0 | 1,090.0 | 7.03× faster |
| diagflat | 3 elements | 2,462.5 | 349.5 | 7.05× faster |
| cumsum | 3 elements | 1,013.5 | 143.5 | 7.06× faster |
| allclose | 1,024 elements | 11,776.5 | 1,664.5 | 7.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,275.0 | 180.0 | 7.08× faster |
| ptp | 3 elements | 1,379.0 | 194.5 | 7.09× faster |
| zeros like | 3 elements | 689.7 | 97.0 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 250.0 | 7.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=int64 | 8 samples | 3,325.0 | 460.0 | 7.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 1,000.0 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 950.0 | 7.26× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,090.0 | 150.0 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| isneginf | 3 elements | 844.5 | 115.5 | 7.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,640.0 | 3,450.0 | 7.43× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,340.0 | 1,120.0 | 7.45× faster |
| linspace: dtype=float64 | 8 samples | 2,905.0 | 390.0 | 7.45× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 410.0 | 7.51× faster |
| linspace: retstep=True | 8 samples | 2,640.0 | 350.0 | 7.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 320.0 | 7.62× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,372.5 | 179.0 | 7.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,550.0 | 7.68× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,383.0 | 179.5 | 7.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 230.0 | 7.74× faster |
| any | 3 elements | 1,358.5 | 175.5 | 7.74× faster |
| prod | 3 elements | 1,011.5 | 130.0 | 7.78× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 300.0 | 7.87× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,315.0 | 420.0 | 7.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,465.0 | 3,440.0 | 7.98× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,136.5 | 141.5 | 8.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,620.0 | 3,410.0 | 8.10× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,747.5 | 215.5 | 8.11× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,910.0 | 3,440.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| amax | 3 elements | 921.2 | 111.3 | 8.28× faster |
| cumprod | 3 elements | 1,025.7 | 123.6 | 8.30× faster |
| 3D vector squared distance | pre-existing rows | 602.9 | 72.6 | 8.30× faster |
| squared distance | 3 elements | 599.6 | 72.2 | 8.30× faster |
| Arguments: interp period | 8 elements | 5,855.0 | 700.0 | 8.36× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,855.0 | 220.0 | 8.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 160.0 | 8.62× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 447.5 | 51.5 | 8.69× faster |
| indices | 2 × 2 | 1,863.5 | 214.0 | 8.71× faster |
| any | 1,024 elements | 1,437.0 | 165.0 | 8.71× faster |
| interp.periodic | 3 elements | 5,709.5 | 655.5 | 8.71× faster |
| amin | 3 elements | 955.6 | 109.7 | 8.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 699.9 | 8.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| isposinf | 3 elements | 1,024.0 | 117.0 | 8.75× faster |
| 2D vector squared distance | pre-existing rows | 636.3 | 72.7 | 8.75× faster |
| mean | 1,024 elements | 1,892.0 | 216.0 | 8.76× faster |
| var | 1,024 elements | 5,772.5 | 653.0 | 8.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 210.0 | 9.00× faster |
| sum | 3 elements | 951.6 | 105.7 | 9.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 210.0 | 9.05× faster |
| 3D vector length (norm) | pre-existing rows | 732.3 | 80.7 | 9.07× faster |
| linalg.norm | 3 elements | 732.9 | 80.6 | 9.09× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,468.0 | 161.0 | 9.12× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 475.0 | 52.0 | 9.13× faster |
| cross | 1,024 × 3 | 17,177.0 | 1,878.9 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,440.0 | 1,460.0 | 9.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 699.9 | 9.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| std | 1,024 elements | 6,059.5 | 652.0 | 9.29× faster |
| 2D vector length (norm) | pre-existing rows | 740.7 | 79.2 | 9.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| roll | 1,024 elements | 4,850.5 | 512.5 | 9.46× faster |
| 3D vector distance | pre-existing rows | 1,037.4 | 108.1 | 9.60× faster |
| Output reuse: any | 512 × 3, float64 | 4,905.0 | 510.0 | 9.62× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,626.5 | 167.5 | 9.71× faster |
| clip | 3 elements | 1,309.0 | 134.6 | 9.73× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 170.0 | 9.76× faster |
| interp.unordered | 1,024 elements | 47,244.0 | 4,815.0 | 9.81× faster |
| tan | 1,024 elements | 4,348.9 | 437.7 | 9.94× faster |
| cos | 1,024 elements | 4,198.4 | 420.7 | 9.98× faster |
| sin | 1,024 elements | 3,984.4 | 395.8 | 10.07× faster |
| fabs | 1,024 elements | 2,231.5 | 221.0 | 10.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,091.3 | 107.1 | 10.19× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,207.0 | 594.0 | 10.45× faster |
| all | 3 elements | 1,146.3 | 108.7 | 10.55× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 475.0 | 10.59× faster |
| mean | 3 elements | 1,693.0 | 159.0 | 10.65× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,492.0 | 234.0 | 10.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,034.0 | 1,863.0 | 10.75× faster |
| 2D vector distance | pre-existing rows | 1,092.1 | 100.8 | 10.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 280.0 | 10.96× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,769.5 | 160.5 | 11.02× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,475.0 | 750.0 | 11.30× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,697.5 | 149.0 | 11.39× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,378.0 | 1,683.0 | 11.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 600.0 | 11.67× faster |
| random.randint | 3 elements | 2,755.5 | 227.5 | 12.11× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 425.0 | 12.35× faster |
| nansum | 1,024 elements, finite/NaN | 4,454.0 | 357.5 | 12.46× faster |
| linalg.det | 3 × 3 | 1,500.0 | 119.0 | 12.61× faster |
| normalize | 3 elements | 1,133.3 | 89.7 | 12.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,830.0 | 220.0 | 12.86× faster |
| Output reuse: std | 8 × 3, float64 | 5,535.0 | 430.0 | 12.87× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,965.5 | 150.5 | 13.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,395.0 | 2,080.0 | 13.17× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,450.0 | 2,080.0 | 13.20× faster |
| determinant | 3 × 3 | 1,584.3 | 119.6 | 13.25× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,185.0 | 2,120.0 | 13.29× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,300.0 | 920.0 | 13.37× faster |
| roll | 3 elements | 4,473.5 | 333.0 | 13.43× faster |
| 3D vector normalization | pre-existing rows | 1,191.5 | 88.6 | 13.45× faster |
| unique: return counts | 8 elements | 5,260.0 | 390.0 | 13.49× faster |
| Arguments: unique equal nan | 8 elements | 4,930.0 | 365.0 | 13.51× faster |
| linspace | 3 elements | 2,584.6 | 191.2 | 13.52× faster |
| 2D vector normalization | pre-existing rows | 1,196.2 | 88.2 | 13.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,840.0 | 2,040.0 | 13.65× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,930.0 | 2,040.0 | 13.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,775.0 | 2,080.0 | 13.83× faster |
| sum | 128 values, packed bool | 1,356.5 | 95.5 | 14.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,420.0 | 380.0 | 14.26× faster |
| argwhere | 3 elements | 1,647.2 | 114.0 | 14.45× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,960.0 | 2,120.0 | 14.60× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,820.0 | 2,080.0 | 14.82× faster |
| Arguments: var correction | 8 × 3, float64 | 5,375.0 | 360.0 | 14.93× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,845.0 | 525.0 | 14.94× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,750.5 | 853.0 | 14.95× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,630.0 | 510.0 | 14.96× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,975.0 | 3,777.0 | 15.08× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 117,148.5 | 7,676.5 | 15.26× faster |
| nanmax | 3 elements, finite/NaN | 1,677.5 | 107.5 | 15.60× faster |
| nanmin | 3 elements, finite/NaN | 1,663.0 | 105.5 | 15.76× faster |
| Arguments: unique options | 8 elements | 8,620.0 | 530.0 | 16.26× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,790.0 | 1,580.0 | 16.32× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,740.0 | 350.0 | 16.40× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,970.0 | 1,570.0 | 16.54× faster |
| Array protocol: contains | 3 int64 elements | 1,067.7 | 64.5 | 16.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,645.0 | 580.0 | 16.63× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 330.0 | 17.03× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,630.0 | 330.0 | 17.06× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,437.0 | 664.5 | 17.21× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,535.0 | 1,540.0 | 17.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,345.0 | 310.0 | 17.24× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,590.0 | 1,540.0 | 17.27× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,867.5 | 163.0 | 17.59× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,716.5 | 209.5 | 17.74× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,180.0 | 910.0 | 17.78× faster |
| tile | 3 elements | 2,554.5 | 140.5 | 18.18× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,709.5 | 201.5 | 18.41× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,668.5 | 1,201.5 | 18.87× faster |
| unique | 1,024 elements | 8,578.9 | 450.2 | 19.06× faster |
| sum | 16,384 values, packed bool | 8,085.5 | 421.5 | 19.18× faster |
| nansum | 3 elements, finite/NaN | 2,356.0 | 115.0 | 20.49× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,626.5 | 554.0 | 20.99× faster |
| unique | 3 elements | 4,800.0 | 216.4 | 22.18× faster |
| isclose | 3 elements | 8,461.0 | 272.0 | 31.11× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,640.0 | 630.0 | 31.17× faster |
| unique: axis=0, return counts | 512 × 2 | 133,570.0 | 4,280.0 | 31.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,275.0 | 4,510.0 | 32.66× faster |
| std | 3 elements | 5,184.5 | 151.0 | 34.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,780.0 | 630.0 | 34.57× faster |
| unique: axis=0, return index | 8 × 2 | 16,250.0 | 470.0 | 34.57× faster |
| unique: axis=0, return index | 512 × 2 | 139,375.0 | 3,850.0 | 36.20× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 203,605.0 | 4,990.0 | 40.80× faster |
| var | 3 elements | 4,820.0 | 114.5 | 42.10× faster |
| unique: axis=0, return counts | 8 × 2 | 21,575.0 | 510.0 | 42.30× faster |
| allclose | 3 elements | 9,467.0 | 145.5 | 65.07× faster |
| 3D vector cross product | pre-existing rows | 11,020.0 | 91.1 | 120.97× faster |
| cross | 3 elements | 11,584.0 | 94.0 | 123.23× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 20,991.0 | 168.5 | 124.58× faster |
| Array protocol: repr | 3 int64 elements | 14,691.0 | 109.2 | 134.53× faster |
| coplanar | 4 points | 14,189.0 | 53.0 | 267.72× faster |
| coplanar | 1,024 points | 745,244.7 | 972.5 | 766.32× faster |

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
