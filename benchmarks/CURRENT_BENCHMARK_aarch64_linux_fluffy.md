# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 20:53 MST on **fluffy**

**4442 benchmark measurements** · **2221 NumPy comparisons**

nvarray faster than NumPy: **2198/2221**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 541.0 | 758.5 | 1.40× slower |
| Output reuse: negative **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 476.5 | 631.0 | 1.32× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed bool input and stepped output | 478.5 | 620.0 | 1.30× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,397.5 | 6,931.5 | 1.28× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 11,450.0 | 14,566.0 | 1.27× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,411.0 | 6,881.0 | 1.27× slower |
| Output reuse: absolute **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 517.0 | 648.0 | 1.25× slower |
| Output reuse: positive **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 507.5 | 624.5 | 1.23× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 570.5 | 692.0 | 1.21× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 70.5 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,208.5 | 1,282.0 | 1.06× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 227,295.0 | 238,626.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 67.5 | 70.5 | 1.04× slower |
| Overlapping slice assignment **NumPy wins** | 128 × 31, stepped int64 | 3,128.0 | 3,214.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,818.0 | 5,920.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 67.5 | 1.02× slower |
| Array method: tolist **NumPy wins** | 3 elements | 127.9 | 129.6 | 1.01× slower |
| Overlapping slice assignment **NumPy wins** | 8 × 31, stepped int64 | 427.5 | 428.0 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 9,022.0 | 9,028.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.5 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Column-major output: add | 128 × 256, float64, transposed | 9,049.0 | 9,035.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.8 | 53.5 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,581.0 | 8,506.5 | 1.01× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,988.0 | 8,840.0 | 1.02× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,362.0 | 6,240.5 | 1.02× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,488.5 | 11,235.0 | 1.02× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,491.0 | 8,284.0 | 1.02× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 5,273.0 | 5,111.0 | 1.03× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,500.0 | 8,237.5 | 1.03× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,368.5 | 6,171.5 | 1.03× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,555.0 | 8,265.0 | 1.04× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,050.0 | 5,831.5 | 1.04× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,343.5 | 6,114.0 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,377.0 | 6,138.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,160.5 | 85,746.5 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,450.5 | 6,180.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 210.1 | 200.8 | 1.05× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,083.5 | 5,814.0 | 1.05× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,432.5 | 6,123.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 17,057.0 | 16,168.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,494.0 | 69,296.5 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 269.2 | 252.8 | 1.06× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,895.5 | 5,499.5 | 1.07× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,063.5 | 8,334.5 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,898.0 | 66,088.5 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 238.5 | 215.5 | 1.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,706.5 | 3,327.5 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,215.9 | 1,087.5 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,758.0 | 51,459.0 | 1.12× faster |
| Array method: reshape | 1,024 elements | 167.8 | 148.8 | 1.13× faster |
| Array method: transpose | 1,024 elements | 189.5 | 166.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,969.5 | 4,343.5 | 1.14× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,748.5 | 10,193.0 | 1.15× faster |
| zeros | 1,024 elements | 202.0 | 174.6 | 1.16× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,982.5 | 6,024.5 | 1.16× faster |
| Array method: tobytes | 3 elements | 101.7 | 87.6 | 1.16× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,766.0 | 12,533.0 | 1.18× faster |
| Array method: transpose | 3 elements | 198.5 | 167.0 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 118.0 | 1.20× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,918.5 | 3,221.5 | 1.22× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,010.0 | 4,118.5 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,620.0 | 10,155.5 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 750.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 113.8 | 89.1 | 1.28× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,750.1 | 2,125.3 | 1.29× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,292.0 | 4,862.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,376.3 | 1,059.7 | 1.30× faster |
| nvarray | 3 elements | 135.8 | 104.4 | 1.30× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 48,543.5 | 37,316.5 | 1.30× faster |
| Array method: reshape | 3 elements | 168.6 | 128.3 | 1.31× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 370.5 | 280.5 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,580.0 | 6,411.5 | 1.34× faster |
| empty | 1,024 elements | 148.8 | 110.9 | 1.34× faster |
| Array method: ravel | 3 elements | 119.8 | 89.1 | 1.34× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,770.5 | 3,548.0 | 1.34× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 326,822.0 | 241,651.0 | 1.35× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 370.0 | 271.5 | 1.36× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,990.0 | 8,052.5 | 1.36× faster |
| Column-major output: add | 16 × 8, float64, transposed | 374.5 | 274.0 | 1.37× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,929.5 | 5,064.0 | 1.37× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,814.0 | 7,880.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| sqrt | 1,024 elements | 577.3 | 419.3 | 1.38× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,202.0 | 1,597.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,020.0 | 9,435.0 | 1.38× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,707.5 | 3,407.5 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,825.0 | 10,000.0 | 1.38× faster |
| nvarray | 1,024 elements | 203.3 | 146.3 | 1.39× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 441,812.0 | 317,814.5 | 1.39× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,017.5 | 3,585.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,295.0 | 9,465.0 | 1.40× faster |
| multiply | 1,024 elements | 425.2 | 301.9 | 1.41× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 342.5 | 242.5 | 1.41× faster |
| zeros | 3 elements | 129.0 | 91.3 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 600.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 339.5 | 238.5 | 1.42× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 344.5 | 242.0 | 1.42× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 339.0 | 237.5 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 3 elements | 500.0 | 350.0 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 341.5 | 239.0 | 1.43× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,079.5 | 1,452.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 341.5 | 238.0 | 1.43× faster |
| integer subtract | 1,024 elements, int64 | 456.7 | 317.4 | 1.44× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,143.0 | 10,522.5 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| integer equal | 1,024 elements, int64 | 393.4 | 272.1 | 1.45× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 475.0 | 328.0 | 1.45× faster |
| Column-major output: add | 16 × 8, int64, transposed | 350.0 | 241.0 | 1.45× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,004.5 | 8,256.5 | 1.45× faster |
| random.seed | seed value | 1,457.5 | 1,002.0 | 1.45× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 12,272.0 | 8,412.5 | 1.46× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 354.5 | 241.5 | 1.47× faster |
| empty | 3 elements | 130.7 | 88.5 | 1.48× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,579.0 | 1,067.5 | 1.48× faster |
| less equal | 1,024 elements | 410.0 | 275.1 | 1.49× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 391.5 | 262.0 | 1.49× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 388.5 | 259.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| array | 3 elements | 216.4 | 144.1 | 1.50× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,488.0 | 3,643.0 | 1.51× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 550.0 | 365.0 | 1.51× faster |
| integer less equal | 1,024 elements, int64 | 395.0 | 262.0 | 1.51× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.5 | 262.0 | 1.51× faster |
| integer greater equal | 1,024 elements, int64 | 395.2 | 261.7 | 1.51× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 363.5 | 240.5 | 1.51× faster |
| Column-major output: square | 16 × 8, float64, transposed | 341.0 | 225.5 | 1.51× faster |
| integer less | 1,024 elements, int64 | 392.7 | 259.6 | 1.51× faster |
| integer operator.less | 1,024 elements, int64 | 412.4 | 272.0 | 1.52× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,973.5 | 3,277.0 | 1.52× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 369,786.5 | 243,458.0 | 1.52× faster |
| deg2rad | 3 elements | 214.2 | 140.5 | 1.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,250.0 | 1.53× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 366.5 | 240.0 | 1.53× faster |
| mod | 3 elements | 263.7 | 172.6 | 1.53× faster |
| radians | 3 elements | 216.0 | 140.8 | 1.53× faster |
| arctan | 1,024 elements | 3,428.0 | 2,232.0 | 1.54× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 400.9 | 260.9 | 1.54× faster |
| less | 1,024 elements | 421.5 | 274.3 | 1.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 650.0 | 1.54× faster |
| greater | 1,024 elements | 423.8 | 275.4 | 1.54× faster |
| float64 | scalar 3 | 124.0 | 80.5 | 1.54× faster |
| float64 | scalar 1,024 | 124.0 | 80.5 | 1.54× faster |
| iterable | 1,024 elements | 112.5 | 73.0 | 1.54× faster |
| remainder | 3 elements | 253.5 | 164.4 | 1.54× faster |
| random.rand | 1,024 elements | 3,781.0 | 2,444.5 | 1.55× faster |
| sqrt out | 512 elements | 480.0 | 310.0 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 370.5 | 238.5 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 403.0 | 259.0 | 1.56× faster |
| iterable | 3 elements | 111.5 | 71.5 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| squared length | 16,384 values, stepped bool | 5,098.5 | 3,255.5 | 1.57× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,255.5 | 9,731.0 | 1.57× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 332.0 | 211.5 | 1.57× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 491,784.5 | 313,240.5 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,780.0 | 3,680.0 | 1.57× faster |
| greater equal | 1,024 elements | 436.5 | 277.8 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 699.9 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 699.9 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,800.0 | 3,690.0 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 603.9 | 384.2 | 1.57× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 347.5 | 220.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| integer operator.subtract | 1,024 elements, int64 | 475.4 | 299.7 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 413.9 | 259.7 | 1.59× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,728.5 | 8,608.5 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 357.0 | 223.0 | 1.60× faster |
| Array method: copy | 3 elements | 171.2 | 106.9 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 417.4 | 259.4 | 1.61× faster |
| floor divide | 1,024 elements | 4,829.5 | 2,987.9 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,114.0 | 3,782.0 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.1 | 259.7 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,526.7 | 1,559.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 650.0 | 400.0 | 1.62× faster |
| Array method: all | 1,024 elements | 785.4 | 483.3 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 422.3 | 259.2 | 1.63× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| integer not equal | 1,024 elements, int64 | 430.2 | 262.6 | 1.64× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| equal | 1,024 elements | 433.7 | 262.5 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,900.0 | 1.65× faster |
| integer add | 3 elements, int64 | 239.8 | 145.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 343.0 | 207.0 | 1.66× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,320.5 | 2,003.0 | 1.66× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 560.0 | 1.66× faster |
| Array method: flatten | 3 elements | 174.9 | 105.2 | 1.66× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 407.5 | 245.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 599.9 | 1.67× faster |
| Array method: flatten | 1,024 elements | 323.4 | 193.7 | 1.67× faster |
| fabs | 3 elements | 233.0 | 139.5 | 1.67× faster |
| floor divide | 3 elements | 250.8 | 149.6 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 626.1 | 372.2 | 1.68× faster |
| bitwise and | 1,024 elements | 492.6 | 292.5 | 1.68× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 882.5 | 523.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,570.0 | 14,531.5 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,533.0 | 7,398.5 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 494,521.0 | 290,553.5 | 1.70× faster |
| not equal | 1,024 elements | 448.5 | 263.3 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 715.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,234.0 | 8,334.5 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.0 | 480.0 | 1.71× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 275.0 | 1.71× faster |
| arcsinh | 1,024 elements | 6,966.0 | 4,074.5 | 1.71× faster |
| bitwise or | 1,024 elements | 534.9 | 312.7 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 331.8 | 193.5 | 1.71× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 860.5 | 501.5 | 1.72× faster |
| trunc | 3 elements | 245.5 | 143.0 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,275.0 | 740.0 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 500.4 | 290.2 | 1.72× faster |
| divide | 3 elements | 248.2 | 143.8 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,055.0 | 1,190.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| true divide | 3 elements | 238.2 | 137.9 | 1.73× faster |
| concatenate | 1,024 elements | 832.5 | 481.5 | 1.73× faster |
| logical xor | 3 elements | 244.0 | 140.8 | 1.73× faster |
| integer operator.not equal | 1,024 elements, int64 | 452.4 | 260.6 | 1.74× faster |
| fromiter | 3 elements | 434.0 | 250.0 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 525.4 | 302.6 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| isnan | 1,024 elements | 394.5 | 227.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,158.6 | 2,390.1 | 1.74× faster |
| rad2deg | 3 elements | 216.0 | 124.1 | 1.74× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,600.0 | 1.74× faster |
| operator.xor | 1,024 elements | 503.3 | 287.7 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| isinf | 1,024 elements | 396.5 | 226.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,150.0 | 5,200.0 | 1.76× faster |
| logical or | 1,024 elements | 744.1 | 422.7 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 5,970.0 | 1.76× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 748.0 | 424.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| logical and | 1,024 elements | 757.8 | 428.4 | 1.77× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,244.5 | 13,124.5 | 1.77× faster |
| logical or | 3 elements | 244.5 | 138.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 220.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 900.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 450.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 1,860.0 | 1,045.0 | 1.78× faster |
| integer subtract | 3 elements, int64 | 251.4 | 141.2 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 442.6 | 248.3 | 1.78× faster |
| isclose | 128 × 128, strided float64, broadcast column | 46,239.0 | 25,924.0 | 1.78× faster |
| count nonzero | 16,384 values, packed bool | 817.5 | 458.0 | 1.78× faster |
| Array method: astype | 3 elements | 219.4 | 122.9 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,245.0 | 1.79× faster |
| allclose | 128 × 128, strided float64, broadcast column | 49,291.0 | 27,514.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| true divide | 1,024 elements | 457.0 | 254.8 | 1.79× faster |
| random.uniform | 1,024 elements | 4,758.0 | 2,647.0 | 1.80× faster |
| bitwise xor | 1,024 elements | 520.6 | 289.4 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| degrees | 3 elements | 221.9 | 123.1 | 1.80× faster |
| sinh | 3 elements | 249.0 | 138.0 | 1.80× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| divide | 1,024 elements | 460.4 | 254.3 | 1.81× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 670.0 | 370.0 | 1.81× faster |
| ndim | 3 elements | 159.5 | 88.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 215.0 | 1.81× faster |
| ndim | 1,024 elements | 159.0 | 87.5 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| subtract | 1,024 elements | 441.8 | 242.5 | 1.82× faster |
| Array method: min | 1,024 elements | 449.6 | 246.5 | 1.82× faster |
| empty like | 3 elements | 204.5 | 112.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,200.0 | 1.83× faster |
| arctan2 | 3 elements | 257.6 | 141.0 | 1.83× faster |
| minimum | 1,024 elements | 437.7 | 239.3 | 1.83× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,103.5 | 4,425.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 900.0 | 1.83× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 599.9 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,510.0 | 1.84× faster |
| maximum | 1,024 elements | 430.9 | 233.9 | 1.84× faster |
| arcsinh | 3 elements | 258.0 | 140.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,005.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 335.0 | 1.85× faster |
| log10 | 3 elements | 244.5 | 132.0 | 1.85× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,500.0 | 1.85× faster |
| integer multiply | 3 elements, int64 | 252.3 | 136.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 420.0 | 1.86× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 215.0 | 1.86× faster |
| integer less equal | 3 elements, int64 | 240.3 | 129.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| concatenate | 3 elements | 396.5 | 212.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| operator.divmod | 3 elements | 604.2 | 323.5 | 1.87× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 497.5 | 266.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 353.3 | 188.3 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,650.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.88× faster |
| integer pow | 3 elements, int64 | 239.2 | 126.9 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 810.0 | 1.89× faster |
| arcsin | 3 elements | 243.0 | 128.5 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| log1p | 3 elements | 245.0 | 129.5 | 1.89× faster |
| exp | 1,024 elements | 3,275.0 | 1,724.5 | 1.90× faster |
| arctan | 3 elements | 236.5 | 124.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Array method: max | 1,024 elements | 449.1 | 236.0 | 1.90× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 415.0 | 1.90× faster |
| logical not | 1,024 elements | 668.2 | 350.4 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 2,700.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 2,700.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| integer divmod | 3 elements, int64 | 569.8 | 297.9 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| expm1 | 3 elements | 242.0 | 126.5 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,000.0 | 7,800.0 | 1.92× faster |
| integer floor divide | 3 elements, int64 | 242.9 | 125.8 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 185.5 | 96.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 455.0 | 1.93× faster |
| less | 3 elements | 249.9 | 129.2 | 1.93× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,219.9 | 630.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Array protocol: pickle | 3 int64 elements | 4,000.5 | 2,062.9 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| integer equal | 3 elements, int64 | 239.4 | 123.4 | 1.94× faster |
| frombuffer.writable | 3 elements | 186.5 | 96.0 | 1.94× faster |
| right shift | 3 elements | 244.4 | 125.8 | 1.94× faster |
| log2 | 3 elements | 240.0 | 123.5 | 1.94× faster |
| hypot | 3 elements | 255.6 | 131.5 | 1.94× faster |
| bitwise or | 3 elements | 241.1 | 123.9 | 1.95× faster |
| left shift | 3 elements | 257.3 | 132.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| integer minimum | 1,024 elements, int64 | 461.4 | 235.7 | 1.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 530.0 | 1.96× faster |
| unique: return counts | 512 elements | 7,520.0 | 3,830.0 | 1.96× faster |
| log | 3 elements | 243.5 | 124.0 | 1.96× faster |
| Arguments: astype dtype | 512 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| integer not equal | 3 elements, int64 | 242.3 | 123.3 | 1.97× faster |
| add | 1,024 elements | 431.4 | 219.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: power | 512 × 3, float64 | 10,100.0 | 5,130.0 | 1.97× faster |
| bitwise and | 3 elements | 255.0 | 129.5 | 1.97× faster |
| integer remainder | 3 elements, int64 | 259.8 | 131.9 | 1.97× faster |
| integer greater equal | 3 elements, int64 | 242.1 | 122.9 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 118.0 | 1.97× faster |
| exp | 3 elements | 240.0 | 121.5 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,700.0 | 1.98× faster |
| integer greater | 3 elements, int64 | 254.6 | 128.2 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,140.0 | 1.99× faster |
| integer operator.add | 3 elements, int64 | 263.9 | 132.4 | 1.99× faster |
| logical and | 3 elements | 257.7 | 129.2 | 1.99× faster |
| column stack | 1,024 elements | 1,681.5 | 843.0 | 1.99× faster |
| copy | 1,024 elements | 469.0 | 235.0 | 2.00× faster |
| expm1 | 1,024 elements | 3,843.0 | 1,925.5 | 2.00× faster |
| integer power | 3 elements, int64 | 250.7 | 125.6 | 2.00× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,968.5 | 1,986.5 | 2.00× faster |
| ceil | 1,024 elements | 369.0 | 184.6 | 2.00× faster |
| not equal | 3 elements | 246.1 | 123.1 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 499.9 | 2.00× faster |
| log1p | 1,024 elements | 5,007.0 | 2,497.0 | 2.01× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,397.0 | 1,192.5 | 2.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,447.0 | 1,712.5 | 2.01× faster |
| fmax | 1,024 elements | 489.5 | 243.0 | 2.01× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 50,466.0 | 25,048.0 | 2.01× faster |
| 3D vector component-wise division | pre-existing rows | 258.9 | 128.4 | 2.02× faster |
| equal | 3 elements | 248.1 | 122.6 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| integer operator.subtract | 3 elements, int64 | 264.7 | 130.3 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| trunc | 1,024 elements | 434.0 | 213.5 | 2.03× faster |
| sin | 3 elements | 223.8 | 110.0 | 2.03× faster |
| arccos | 3 elements | 231.0 | 113.5 | 2.04× faster |
| less equal | 3 elements | 250.5 | 123.0 | 2.04× faster |
| integer minimum | 3 elements, int64 | 238.6 | 117.1 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 262.9 | 129.0 | 2.04× faster |
| greater | 3 elements | 248.3 | 121.7 | 2.04× faster |
| 2D vector component-wise division | pre-existing rows | 260.4 | 127.2 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| tan | 3 elements | 219.2 | 106.9 | 2.05× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| copy | 3 elements | 301.0 | 146.5 | 2.05× faster |
| sign | 1,024 elements | 736.1 | 357.9 | 2.06× faster |
| integer maximum | 3 elements, int64 | 239.6 | 116.4 | 2.06× faster |
| positive | 3 elements | 216.7 | 105.2 | 2.06× faster |
| integer operator.greater equal | 3 elements, int64 | 265.2 | 128.6 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| bitwise xor | 3 elements | 254.4 | 123.3 | 2.06× faster |
| operator.floordiv | 3 elements | 275.3 | 133.4 | 2.06× faster |
| invert | 3 elements | 218.6 | 105.9 | 2.06× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| integer less | 3 elements, int64 | 253.8 | 122.8 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,530.0 | 740.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 280.0 | 2.07× faster |
| fmin | 1,024 elements | 502.5 | 242.5 | 2.07× faster |
| isfinite | 3 elements | 245.0 | 118.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| isnan | 3 elements | 241.0 | 116.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| abs | 1,024 elements | 382.7 | 183.2 | 2.09× faster |
| Array method: astype | 1,024 elements | 449.7 | 215.1 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 274.2 | 131.1 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,450.0 | 2.09× faster |
| rint | 3 elements | 232.5 | 111.0 | 2.09× faster |
| signbit | 3 elements | 240.0 | 114.5 | 2.10× faster |
| integer abs | 3 elements, int64 | 213.8 | 102.0 | 2.10× faster |
| empty like | 1,024 elements | 238.0 | 113.5 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,780.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 195.0 | 2.10× faster |
| nanmax | 1,024 elements, finite/NaN | 1,848.0 | 878.0 | 2.10× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.2 | 127.3 | 2.11× faster |
| square | 3 elements | 240.5 | 114.0 | 2.11× faster |
| abs | 3 elements | 217.6 | 103.1 | 2.11× faster |
| square | 1,024 elements | 431.5 | 204.0 | 2.12× faster |
| integer mod | 3 elements, int64 | 252.2 | 119.1 | 2.12× faster |
| sqrt | 3 elements | 210.5 | 99.4 | 2.12× faster |
| integer add | 1,024 elements, int64 | 458.9 | 216.2 | 2.12× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 430.0 | 202.5 | 2.12× faster |
| isscalar | 1,024 elements | 533.0 | 251.0 | 2.12× faster |
| greater equal | 3 elements | 278.0 | 130.9 | 2.12× faster |
| absolute | 1,024 elements | 386.6 | 182.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| bitwise invert | 3 elements | 216.5 | 101.7 | 2.13× faster |
| isinf | 3 elements | 247.0 | 116.0 | 2.13× faster |
| Output reuse: expm1 | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.0 | 190.0 | 2.13× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 530.0 | 2.13× faster |
| operator.right shift | 3 elements | 267.8 | 125.4 | 2.14× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 685.0 | 320.5 | 2.14× faster |
| integer absolute | 3 elements, int64 | 214.2 | 100.2 | 2.14× faster |
| Output reuse: log | 8 × 3, float64 | 385.0 | 180.0 | 2.14× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,666.0 | 21,808.5 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| negative | 1,024 elements | 387.0 | 180.8 | 2.14× faster |
| Output reuse: not equal | 512 × 3, float64 | 685.0 | 320.0 | 2.14× faster |
| right shift | 1,024 elements | 550.4 | 256.9 | 2.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,800.0 | 2.14× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 350.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| maximum | 3 elements | 244.9 | 114.2 | 2.14× faster |
| left shift | 1,024 elements | 509.4 | 236.8 | 2.15× faster |
| bitwise not | 3 elements | 231.6 | 107.6 | 2.15× faster |
| integer operator.greater | 3 elements, int64 | 276.4 | 128.4 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: floor divide | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 433.0 | 201.0 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 398.7 | 185.0 | 2.16× faster |
| size | 3 elements | 198.5 | 92.0 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| integer negative | 3 elements, int64 | 218.4 | 101.1 | 2.16× faster |
| isfinite | 1,024 elements | 387.0 | 179.0 | 2.16× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,600.0 | 739.5 | 2.16× faster |
| isscalar | 3 elements | 532.5 | 246.0 | 2.16× faster |
| cos | 3 elements | 230.4 | 106.4 | 2.17× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,763.0 | 6,815.0 | 2.17× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,420.0 | 9,425.5 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 265.5 | 122.4 | 2.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,075.0 | 495.0 | 2.17× faster |
| squared length | 16,384 values, packed bool | 819.0 | 377.0 | 2.17× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 378.0 | 174.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,600.0 | 2.17× faster |
| integer operator.equal | 3 elements, int64 | 265.9 | 122.3 | 2.17× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,020.0 | 2.18× faster |
| minimum | 3 elements | 256.2 | 117.7 | 2.18× faster |
| size | 1,024 elements | 199.5 | 91.5 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| integer operator.less equal | 3 elements, int64 | 278.0 | 127.3 | 2.18× faster |
| absolute | 3 elements | 220.6 | 100.8 | 2.19× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 438.0 | 200.0 | 2.19× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 399.5 | 182.0 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.0 | 100.5 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| operator.xor | 3 elements | 269.0 | 122.1 | 2.20× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,500.0 | 2.20× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,642.5 | 7,086.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| operator.left shift | 3 elements | 274.9 | 124.2 | 2.21× faster |
| column stack | 3 elements | 1,124.5 | 508.0 | 2.21× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| integer positive | 3 elements, int64 | 219.9 | 99.3 | 2.21× faster |
| fmin.different | 1,024 elements | 469.0 | 211.5 | 2.22× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,095.5 | 944.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,550.0 | 2.22× faster |
| operator.left shift | 1,024 elements | 526.6 | 237.2 | 2.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.remainder | 3 elements, int64 | 274.1 | 123.3 | 2.22× faster |
| operator.right shift | 1,024 elements | 560.9 | 252.1 | 2.22× faster |
| floor | 1,024 elements | 401.7 | 180.4 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,300.0 | 5,050.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 276.3 | 123.4 | 2.24× faster |
| integer operator.add | 1,024 elements, int64 | 478.8 | 213.8 | 2.24× faster |
| arcsin | 1,024 elements | 4,121.0 | 1,835.5 | 2.25× faster |
| floor | 3 elements | 216.3 | 96.2 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,555.0 | 690.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,150.0 | 2.26× faster |
| negative | 3 elements | 229.1 | 101.3 | 2.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| logical not | 3 elements | 229.8 | 101.5 | 2.26× faster |
| signbit | 1,024 elements | 368.5 | 162.5 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 445.0 | 2.27× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 535.0 | 235.5 | 2.27× faster |
| Output reuse: fmax | 8 × 3, float64 | 455.0 | 200.0 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,850.0 | 3,000.0 | 2.28× faster |
| integer operator.absolute | 3 elements, int64 | 235.0 | 102.9 | 2.28× faster |
| operator.floordiv | 1,024 elements | 1,200.1 | 525.2 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 350.0 | 2.29× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.0 | 122.1 | 2.29× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,761.0 | 6,432.0 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| rint | 1,024 elements | 446.5 | 194.5 | 2.30× faster |
| arange | 3 elements | 270.7 | 117.7 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 436.3 | 189.5 | 2.30× faster |
| ceil | 3 elements | 217.1 | 94.1 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 207.0 | 89.5 | 2.31× faster |
| atleast 1d | 3 elements | 206.0 | 89.0 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 434.5 | 187.7 | 2.31× faster |
| copysign | 3 elements | 257.0 | 111.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,386.0 | 1,452.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,350.0 | 4,850.0 | 2.34× faster |
| integer operator.negative | 3 elements, int64 | 233.1 | 99.6 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 438.9 | 187.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,400.0 | 2.34× faster |
| result type | 1,024 elements | 165.2 | 70.5 | 2.34× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 670.0 | 2.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,645.0 | 2.34× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,220.0 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,450.0 | 2.34× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 875.0 | 373.0 | 2.35× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 260.0 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 228.0 | 97.1 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 228.1 | 97.1 | 2.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 650.0 | 2.35× faster |
| atleast 2d | 3 elements | 378.0 | 160.5 | 2.36× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,086.0 | 461.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,500.0 | 2.36× faster |
| copysign | 1,024 elements | 747.5 | 316.5 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 330.0 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 234.5 | 99.2 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 978.5 | 413.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.0 | 2.38× faster |
| fmin | 3 elements | 268.0 | 112.5 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| vstack | 1,024 elements | 1,707.0 | 715.0 | 2.39× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,018.5 | 3,357.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| integer operator.positive | 3 elements, int64 | 232.5 | 97.2 | 2.39× faster |
| atleast 2d | 1,024 elements | 387.5 | 161.5 | 2.40× faster |
| arccos | 1,024 elements | 4,345.1 | 1,810.7 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| Array method: max | 3 elements | 359.2 | 149.4 | 2.40× faster |
| power | 1,024 elements | 6,822.8 | 2,835.6 | 2.41× faster |
| frombuffer | 3 elements | 219.0 | 91.0 | 2.41× faster |
| Array method: min | 3 elements | 353.8 | 147.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 220.0 | 2.41× faster |
| fmax | 3 elements | 273.5 | 113.5 | 2.41× faster |
| divmod | 1,024 elements | 5,223.4 | 2,167.2 | 2.41× faster |
| power | 3 elements | 256.9 | 106.5 | 2.41× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 754.5 | 312.5 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| sign | 3 elements | 259.2 | 107.1 | 2.42× faster |
| result type | 3 elements | 179.9 | 74.3 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,500.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,095.0 | 450.0 | 2.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,095.0 | 450.0 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 450.3 | 184.9 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,900.0 | 2.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 550.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,800.0 | 2.44× faster |
| bitwise invert | 1,024 elements | 448.6 | 183.8 | 2.44× faster |
| invert | 1,024 elements | 460.6 | 188.6 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,810.0 | 1,150.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| subtract | 3 elements | 243.7 | 99.6 | 2.45× faster |
| searchsorted | 1,024 elements | 9,201.0 | 3,758.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| bool | scalar 3 | 182.5 | 74.5 | 2.45× faster |
| 3D vector unary plus | pre-existing rows | 240.5 | 98.1 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 4,730.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,950.0 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 475.5 | 193.1 | 2.46× faster |
| integer divmod | 1,024 elements, int64 | 1,887.7 | 766.3 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| reshape | 1,024 elements | 532.0 | 215.5 | 2.47× faster |
| pow | 3 elements | 273.7 | 110.8 | 2.47× faster |
| operator.divmod | 1,024 elements | 2,010.5 | 812.8 | 2.47× faster |
| unravel index | 3 elements | 536.5 | 216.5 | 2.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,248.4 | 503.0 | 2.48× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,988.0 | 4,421.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,300.0 | 2.49× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| multiply | 3 elements | 241.7 | 97.1 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 244.2 | 98.1 | 2.49× faster |
| bincount | 3 elements | 256.5 | 103.0 | 2.49× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,049.0 | 4,427.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,499.5 | 3,000.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 999.9 | 2.50× faster |
| frombuffer | 1,024 elements | 219.0 | 87.5 | 2.50× faster |
| add | 3 elements | 258.5 | 103.2 | 2.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,835.0 | 3,120.0 | 2.51× faster |
| around.decimals | 3 elements | 1,697.5 | 675.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.0 | 3,750.0 | 2.52× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 775.0 | 307.0 | 2.52× faster |
| vstack | 3 elements | 1,244.5 | 492.5 | 2.53× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,150.0 | 2.53× faster |
| bool | scalar 1,024 | 186.0 | 73.5 | 2.53× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,411.5 | 6,084.0 | 2.53× faster |
| pow | 1,024 elements | 7,166.5 | 2,825.3 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,799.5 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| unravel index | 1,024 elements | 1,856.5 | 727.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 800.0 | 2.56× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,122.5 | 1,998.5 | 2.56× faster |
| bitwise not | 1,024 elements | 474.2 | 184.9 | 2.56× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 290.0 | 2.57× faster |
| nanmin | 1,024 elements, finite/NaN | 1,849.0 | 718.5 | 2.57× faster |
| array equiv | 1,024 elements | 1,311.0 | 508.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,080.0 | 1,580.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 480.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| reshape | 3 elements | 506.5 | 196.0 | 2.58× faster |
| diag | 32 elements | 987.5 | 382.0 | 2.59× faster |
| round.decimals | 3 elements | 1,720.5 | 665.5 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,827.0 | 39,251.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,700.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 2,030.0 | 2.61× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 165.0 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: subtract | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,215.0 | 465.0 | 2.61× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,639.0 | 5,977.5 | 2.62× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,020.0 | 2.62× faster |
| diag | 3 elements | 753.0 | 287.5 | 2.62× faster |
| integer operator.invert | 1,024 elements, int64 | 470.0 | 179.2 | 2.62× faster |
| Array method: prod | 3 elements | 494.5 | 188.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,200.0 | 2.62× faster |
| diagonal | 1 × 3 | 503.5 | 191.5 | 2.63× faster |
| around.decimals | 1,024 elements | 2,360.5 | 897.5 | 2.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,105.0 | 420.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,220.0 | 2.64× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 2,705.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,700.0 | 2.64× faster |
| 2D vector negation | pre-existing rows | 257.6 | 97.6 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 4,500.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 690.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| arctan2 | 1,024 elements | 8,392.9 | 3,169.0 | 2.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 860.0 | 2.65× faster |
| log2 | 1,024 elements | 3,672.5 | 1,384.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,900.0 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| log | 1,024 elements | 3,682.5 | 1,387.0 | 2.66× faster |
| shape | 3 elements | 182.0 | 68.5 | 2.66× faster |
| shape | 1,024 elements | 182.0 | 68.5 | 2.66× faster |
| Array method: any | 3 elements | 765.5 | 288.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 250.0 | 93.7 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,065.0 | 6,380.0 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,385.0 | 890.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 805.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 680.0 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,960.0 | 730.0 | 2.68× faster |
| round.decimals | 1,024 elements | 2,400.0 | 893.5 | 2.69× faster |
| divmod | 3 elements | 569.8 | 212.1 | 2.69× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,239.5 | 833.5 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,500.0 | 2.69× faster |
| sinh | 1,024 elements | 6,461.0 | 2,401.5 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,050.0 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 880.0 | 2.69× faster |
| nonzero | 3 elements | 407.5 | 151.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,150.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 290.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| transpose | 16 × 64 | 307.5 | 113.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| diagonal | 32 × 32 | 513.0 | 189.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,950.0 | 4,400.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| transpose | 1 × 3 | 307.5 | 113.0 | 2.72× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 899.9 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,570.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 3,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,800.0 | 4,300.0 | 2.74× faster |
| eye | 2 × 2 | 751.5 | 273.5 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D vector addition | pre-existing rows | 263.7 | 95.8 | 2.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 145.0 | 2.76× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 290.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,050.0 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 7,350.0 | 2,660.0 | 2.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,765.0 | 1,000.0 | 2.77× faster |
| ones | 1,024 elements | 785.8 | 284.1 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 292.5 | 105.5 | 2.77× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 3D vector addition | pre-existing rows | 267.9 | 96.4 | 2.78× faster |
| array equal | 1,024 elements | 1,147.5 | 412.0 | 2.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 4,200.0 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,977.0 | 6,054.0 | 2.80× faster |
| outer | 1,024 elements | 6,449.0 | 2,294.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| array equiv | 3 elements | 1,034.5 | 367.0 | 2.82× faster |
| eye | 32 × 32 | 1,028.5 | 364.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.2 | 135.0 | 2.83× faster |
| count nonzero | 3 elements | 228.0 | 80.5 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| full like | 1,024 elements | 873.5 | 307.5 | 2.84× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,120.0 | 1,450.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 4,100.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| stack | 1,024 elements | 1,779.5 | 625.7 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.0 | 4,200.0 | 2.85× faster |
| Array protocol: iter | 3 int64 elements | 439.7 | 154.4 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.0 | 805.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,404.8 | 491.8 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 5,700.0 | 2.86× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 47,165.5 | 16,446.5 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,450.0 | 850.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: sum | 512 × 3, float64 | 4,970.0 | 1,720.0 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,405.0 | 485.0 | 2.90× faster |
| Arguments: index range | 8 × 3, float64 | 1,420.0 | 490.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,664.0 | 571.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,208.5 | 1,100.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| all | 1,024 elements | 1,305.9 | 446.9 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 280.3 | 95.8 | 2.93× faster |
| fmin.different | 3 elements | 238.5 | 81.5 | 2.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,150.0 | 2.93× faster |
| 3D vector subtraction | pre-existing rows | 265.8 | 90.7 | 2.93× faster |
| logical xor | 1,024 elements | 897.7 | 306.3 | 2.93× faster |
| 2D vector subtraction | pre-existing rows | 264.7 | 90.3 | 2.93× faster |
| flip | 3 elements | 346.0 | 118.0 | 2.93× faster |
| flip | 1,024 elements | 347.5 | 118.5 | 2.93× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,862.5 | 6,765.5 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,650.0 | 560.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,240.0 | 760.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 4,100.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 4,300.0 | 2.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.0 | 95.8 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,950.0 | 2,000.0 | 2.97× faster |
| trace | 32 × 32 | 767.0 | 257.5 | 2.98× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,551.0 | 4,865.5 | 2.99× faster |
| intp | scalar 3 | 214.0 | 71.5 | 2.99× faster |
| int64 | scalar 1,024 | 215.5 | 72.0 | 2.99× faster |
| intp | scalar 1,024 | 217.0 | 72.5 | 2.99× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,020.0 | 340.0 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,607.5 | 4,862.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,350.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,000.0 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 15,765.0 | 5,180.0 | 3.04× faster |
| Array method: sum | 1,024 elements | 545.4 | 179.1 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| integer pow | 1,024 elements, int64 | 1,476.3 | 483.7 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 900.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,500.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,500.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,200.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 690.0 | 3.06× faster |
| int64 | scalar 3 | 219.0 | 71.5 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,350.0 | 3.06× faster |
| normalize | 1,024 elements | 1,968.2 | 641.1 | 3.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,965.0 | 640.0 | 3.07× faster |
| interp.periodic | 1,024 elements | 24,855.5 | 8,088.5 | 3.07× faster |
| frombuffer.offset | 1,024 elements | 421.0 | 137.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| sort | 3 elements, non-monotonic | 584.0 | 189.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| Arguments: interp period | 512 elements | 9,505.0 | 3,060.0 | 3.11× faster |
| integer power | 1,024 elements, int64 | 1,479.8 | 476.4 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| squeeze | 1 × 3 | 235.0 | 75.5 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 4,750.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| trace | 1 × 3 | 763.0 | 244.5 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,800.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,950.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| random.randint | 1,024 elements | 9,252.5 | 2,954.5 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| count nonzero | 1,024 elements | 507.0 | 161.5 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,930.0 | 4,755.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,262.5 | 1,037.0 | 3.15× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 390.0 | 3.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,985.0 | 4,750.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 4,800.0 | 3.16× faster |
| arange | 1,024 elements | 651.2 | 206.2 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,200.0 | 3.17× faster |
| fliplr | 1,024 elements | 272.5 | 86.0 | 3.17× faster |
| array equal | 3 elements | 863.5 | 272.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| matmul | 3 elements | 473.2 | 148.9 | 3.18× faster |
| fliplr | 3 elements | 275.5 | 86.5 | 3.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 433.5 | 136.0 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,120.0 | 4,740.0 | 3.19× faster |
| stack | 3 elements | 1,299.1 | 407.0 | 3.19× faster |
| cumprod | 1,024 elements | 4,387.5 | 1,371.7 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,215.0 | 690.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,600.0 | 3.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 900.0 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,583.0 | 5,432.1 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 670.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 502.0 | 154.9 | 3.24× faster |
| integer mod | 1,024 elements, int64 | 1,620.4 | 499.2 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 520.0 | 160.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 999.9 | 3.25× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,640.2 | 503.9 | 3.26× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,070.5 | 635.5 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,255.0 | 690.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,050.0 | 4,600.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,275.0 | 1,000.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.1 | 2,100.0 | 3.29× faster |
| full | 1,024 elements | 925.0 | 281.5 | 3.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 590.0 | 3.29× faster |
| squared length | 128 values, stepped bool | 222.0 | 67.5 | 3.29× faster |
| integer operator.power | 1,024 elements, int64 | 1,578.5 | 478.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 950.0 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 765.0 | 230.0 | 3.33× faster |
| integer divide | 3 elements, int64 | 508.6 | 152.8 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.6 | 152.3 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 300.0 | 3.33× faster |
| diff | 1,024 elements | 1,600.5 | 480.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 2,120.0 | 3.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| broadcast arrays | 1,024 elements | 915.5 | 273.5 | 3.35× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 230.0 | 3.35× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 295.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,250.0 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 515.4 | 153.1 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 370.0 | 3.38× faster |
| broadcast arrays | 3 elements | 926.0 | 274.0 | 3.38× faster |
| positive | 1,024 elements | 641.2 | 189.6 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,778.5 | 525.5 | 3.38× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,100.0 | 620.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Array method: sum | 3 elements | 356.8 | 105.2 | 3.39× faster |
| isneginf | 1,024 elements | 1,200.5 | 353.5 | 3.40× faster |
| moveaxis | 1 × 3 | 2,019.0 | 594.5 | 3.40× faster |
| Output reuse: round | 512 × 3, float64 | 985.0 | 290.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 750.0 | 3.40× faster |
| take | 1,024 elements | 1,403.0 | 412.0 | 3.41× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.9 | 151.1 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.8 | 149.3 | 3.41× faster |
| ix  | 3 elements | 1,751.4 | 513.4 | 3.41× faster |
| Output reuse: argmin | 8 × 3, float64 | 785.0 | 230.0 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,332.0 | 3,312.5 | 3.42× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,385.5 | 3,327.0 | 3.42× faster |
| Array method: any | 1,024 elements | 939.5 | 273.5 | 3.44× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| integer remainder | 1,024 elements, int64 | 1,713.3 | 497.4 | 3.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.7 | 151.8 | 3.47× faster |
| moveaxis | 16 × 64 | 2,040.5 | 586.5 | 3.48× faster |
| ix  | 1,024 elements | 1,748.8 | 502.4 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.3 | 150.9 | 3.48× faster |
| log10 | 1,024 elements | 5,283.0 | 1,512.5 | 3.49× faster |
| integer true divide | 3 elements, int64 | 505.8 | 144.8 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| random.rand | 3 elements | 451.5 | 129.0 | 3.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 519.8 | 148.5 | 3.50× faster |
| meshgrid | two 32-element vectors | 7,879.0 | 2,243.5 | 3.51× faster |
| argmax | 1,024 elements | 1,082.5 | 308.0 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,050.0 | 3.52× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,030.0 | 1,426.5 | 3.53× faster |
| squared distance | 1,024 elements | 1,277.2 | 362.1 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.9 | 149.3 | 3.53× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,550.0 | 3.54× faster |
| mod | 1,024 elements | 4,858.3 | 1,372.1 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| flatnonzero | 3 elements | 781.0 | 220.0 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.6 | 150.2 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 1,960.0 | 3.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 600.0 | 3.56× faster |
| where | 3 elements | 486.8 | 136.7 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 543.6 | 152.0 | 3.58× faster |
| vecdot | 3 elements | 403.0 | 112.5 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 480.0 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 523.9 | 145.9 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,100.0 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,550.0 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 545.3 | 151.6 | 3.60× faster |
| identity | 32 × 32 | 1,419.5 | 394.5 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,250.0 | 900.0 | 3.61× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 768.0 | 212.5 | 3.61× faster |
| count nonzero | 128 values, packed bool | 197.0 | 54.5 | 3.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 490.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| diff | 3 elements | 1,417.0 | 389.0 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 529.1 | 145.2 | 3.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| 3D vector addition | indexed row, tuple as right operand | 555.2 | 151.8 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 830.0 | 3.67× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 922.0 | 250.5 | 3.68× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,675.0 | 454.5 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 482.9 | 131.0 | 3.69× faster |
| Arguments: searchsorted right | 8 elements | 720.0 | 195.0 | 3.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.1 | 112.8 | 3.70× faster |
| squared length | 128 values, packed bool | 196.0 | 53.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 970.0 | 3.70× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,218.0 | 48,647.0 | 3.70× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,343.0 | 6,022.5 | 3.71× faster |
| 2D vector addition | existing row, tuple as left operand | 427.4 | 115.2 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,199.5 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 560.6 | 150.7 | 3.72× faster |
| remainder | 1,024 elements | 5,107.2 | 1,372.8 | 3.72× faster |
| 2D vector addition | existing row, tuple as right operand | 427.1 | 114.7 | 3.72× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,582.0 | 1,230.0 | 3.73× faster |
| ravel multi index | 3 elements | 633.5 | 170.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| fromiter | 1,024 elements | 13,469.0 | 3,611.5 | 3.73× faster |
| linspace: dtype=int64 | 512 samples | 3,965.0 | 1,060.0 | 3.74× faster |
| where | 1,024 elements | 1,060.9 | 283.1 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: var | 512 × 3, float64 | 15,090.0 | 4,010.0 | 3.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 570.0 | 3.76× faster |
| identity | 2 × 2 | 1,124.5 | 298.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 432.8 | 114.5 | 3.78× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,695.0 | 1,240.0 | 3.79× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 1,390.0 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 427.2 | 112.6 | 3.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,008.0 | 4,473.5 | 3.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 429.6 | 112.6 | 3.82× faster |
| linalg.norm | 1,024 elements | 1,267.5 | 332.2 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,435.0 | 2,470.0 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 522.8 | 136.7 | 3.82× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.8 | 114.8 | 3.83× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,306.0 | 46,262.5 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 465.0 | 120.5 | 3.86× faster |
| deg2rad | 1,024 elements | 1,184.2 | 306.8 | 3.86× faster |
| radians | 1,024 elements | 1,245.2 | 322.3 | 3.86× faster |
| rad2deg | 1,024 elements | 1,186.4 | 307.0 | 3.86× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 450.0 | 3.87× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 435.5 | 112.5 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 799.9 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,990.0 | 1,800.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.3 | 114.6 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,950.0 | 500.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 999.9 | 3.90× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,551.0 | 5,781.0 | 3.90× faster |
| broadcast shapes | 3 elements | 909.0 | 233.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,100.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| matmul | 1,024 elements | 878.1 | 224.0 | 3.92× faster |
| 3D vector addition | existing row, tuple as left operand | 449.9 | 114.6 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| integer true divide | 1,024 elements, int64 | 1,245.9 | 316.6 | 3.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.7 | 113.2 | 3.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 452.8 | 114.9 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.5 | 114.3 | 3.94× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,507.0 | 3,172.0 | 3.94× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,460.0 | 370.0 | 3.95× faster |
| Arguments: var correction | 512 × 3, float64 | 14,500.0 | 3,670.0 | 3.95× faster |
| hstack | 1,024 elements | 1,378.0 | 348.6 | 3.95× faster |
| broadcast shapes | 1,024 elements | 919.0 | 232.0 | 3.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,580.0 | 3,680.0 | 3.96× faster |
| 3D vector addition | existing row, tuple as right operand | 453.0 | 114.2 | 3.97× faster |
| rollaxis | 16 × 64 | 498.5 | 125.5 | 3.97× faster |
| integer divide | 1,024 elements, int64 | 1,254.1 | 315.6 | 3.97× faster |
| 2D vector subtraction | existing row, tuple as left operand | 455.1 | 114.5 | 3.97× faster |
| rollaxis | 1 × 3 | 501.0 | 126.0 | 3.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,515.0 | 3,640.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 450.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 950.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,116.0 | 3,012.5 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,030.0 | 1,250.0 | 4.02× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,592.0 | 6,827.0 | 4.04× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,065.0 | 1,250.0 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 370.0 | 4.05× faster |
| Output reuse: mean | 512 × 3, float64 | 6,345.0 | 1,560.0 | 4.07× faster |
| repeat | 1,024 elements | 1,869.0 | 458.5 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,250.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 420.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,382.5 | 14,671.5 | 4.12× faster |
| expand dims | 3 elements | 1,180.5 | 286.5 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 471.2 | 114.2 | 4.13× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,232.1 | 297.7 | 4.14× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,773.5 | 12,242.5 | 4.15× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,487.0 | 1,080.5 | 4.15× faster |
| expand dims | 1,024 elements | 1,193.0 | 287.0 | 4.16× faster |
| full like | 3 elements | 609.0 | 146.5 | 4.16× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,995.0 | 960.0 | 4.16× faster |
| broadcast to | 1,024 elements | 1,600.5 | 384.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,960.0 | 950.0 | 4.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.0 | 880.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| Array method: all | 3 elements | 644.6 | 153.5 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 550.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 1,120.0 | 4.22× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,775.0 | 420.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| full | 3 elements | 512.0 | 120.0 | 4.27× faster |
| degrees | 1,024 elements | 1,246.9 | 292.0 | 4.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 450.0 | 4.29× faster |
| isposinf | 1,024 elements | 1,514.0 | 352.5 | 4.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,150.0 | 500.0 | 4.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 660.0 | 4.32× faster |
| indices | 32 × 32 | 2,350.0 | 543.5 | 4.32× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,855.0 | 660.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 899.9 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,798.0 | 5,019.3 | 4.34× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 108,408.0 | 24,954.0 | 4.34× faster |
| array split | 1,024 elements | 4,378.5 | 1,006.5 | 4.35× faster |
| 3D vector dot product | pre-existing rows | 348.0 | 79.6 | 4.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,100.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,484.0 | 1,016.0 | 4.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,325.0 | 300.0 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| interp.unordered | 3 elements | 568.5 | 128.5 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| 2D vector dot product | pre-existing rows | 342.9 | 77.1 | 4.45× faster |
| Output reuse: amax | 512 × 3, float64 | 8,940.0 | 2,010.0 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 323.5 | 72.7 | 4.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,250.0 | 2,300.0 | 4.46× faster |
| repeat | 3 elements | 629.0 | 141.0 | 4.46× faster |
| array split | 3 elements | 3,801.5 | 850.5 | 4.47× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,845.0 | 860.0 | 4.47× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,715.5 | 3,067.0 | 4.47× faster |
| interp | 3 elements | 572.0 | 127.5 | 4.49× faster |
| dot | 3 elements | 347.5 | 77.4 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 799.9 | 4.50× faster |
| Array protocol: iter | 1,024 int64 elements | 22,219.0 | 4,931.5 | 4.51× faster |
| clip | 1,024 elements | 1,606.4 | 355.8 | 4.51× faster |
| vecdot | 1,024 elements | 850.0 | 188.0 | 4.52× faster |
| split | 1,024 elements | 4,885.5 | 1,080.5 | 4.52× faster |
| ptp | 1,024 elements | 1,786.5 | 395.0 | 4.52× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,100.0 | 4.52× faster |
| around | 1,024 elements | 937.5 | 207.0 | 4.53× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,390.0 | 2,942.0 | 4.55× faster |
| round | 1,024 elements | 835.1 | 182.9 | 4.57× faster |
| Output reuse: take | 512 × 3, float64 | 2,055.0 | 450.0 | 4.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,570.0 | 1,000.0 | 4.57× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,638.0 | 10,186.5 | 4.58× faster |
| distance | 1,024 elements | 1,725.1 | 375.1 | 4.60× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 379.0 | 82.0 | 4.62× faster |
| split | 3 elements | 4,373.0 | 944.0 | 4.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 2,000.0 | 4.65× faster |
| Output reuse: round | 8 × 3, float64 | 745.0 | 160.0 | 4.66× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,168.5 | 5,583.0 | 4.69× faster |
| Output reuse: prod | 512 × 3, float64 | 4,540.0 | 965.0 | 4.70× faster |
| meshgrid | two 3-element vectors | 7,488.5 | 1,591.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| unique: return index | 512 elements | 8,440.0 | 1,790.0 | 4.72× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 387.5 | 82.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,425.0 | 1,570.0 | 4.73× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 370.0 | 4.73× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 985.0 | 4.73× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 205.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,900.0 | 400.0 | 4.75× faster |
| operator.matmul | 1,024 elements | 872.0 | 183.5 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,950.0 | 2,300.0 | 4.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,712.5 | 42,922.0 | 4.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,700.0 | 980.0 | 4.80× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,586.0 | 330.5 | 4.80× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,980.0 | 620.0 | 4.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,750.0 | 1,400.0 | 4.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.0 | 510.0 | 4.83× faster |
| dot | 1,024 elements | 799.9 | 165.4 | 4.84× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,342.0 | 5,446.5 | 4.84× faster |
| hypot | 1,024 elements | 4,421.8 | 914.1 | 4.84× faster |
| operator.matmul | 3 elements | 463.5 | 95.5 | 4.85× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,410.0 | 5,440.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,715.5 | 353.0 | 4.86× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 360.0 | 4.86× faster |
| argwhere | 1,024 elements | 3,621.5 | 744.3 | 4.87× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,970.0 | 1,020.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| array | 1,024 elements | 18,519.0 | 3,783.2 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 200.0 | 4.90× faster |
| prod | 1,024 elements | 2,350.5 | 479.5 | 4.90× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,010.0 | 1,020.0 | 4.91× faster |
| broadcast to | 3 elements | 1,916.0 | 389.5 | 4.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 200.0 | 4.95× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,767.0 | 6,615.5 | 4.95× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 470.0 | 4.98× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 5,826.5 | 1,167.5 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,677.5 | 335.0 | 5.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,671.0 | 333.0 | 5.02× faster |
| Array method: mean | 1,024 elements | 1,683.0 | 334.5 | 5.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 470.0 | 5.03× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,686.0 | 334.5 | 5.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,050.0 | 1,200.0 | 5.04× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,145.0 | 5,380.0 | 5.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| ones like | 1,024 elements | 1,521.0 | 299.0 | 5.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 300.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 850.0 | 5.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| determinant | 32 × 32 | 6,554.2 | 1,276.3 | 5.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,475.0 | 5,735.0 | 5.14× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,199.9 | 5,680.0 | 5.14× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,545.0 | 495.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| amin | 1,024 elements | 1,008.6 | 194.5 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| inner | 1,024 elements | 918.5 | 176.5 | 5.20× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 240.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| linalg.det | 32 × 32 | 6,596.6 | 1,264.8 | 5.22× faster |
| amax | 1,024 elements | 1,068.6 | 204.6 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,465.0 | 1,810.0 | 5.23× faster |
| squared length | 1,024 elements | 809.7 | 154.7 | 5.23× faster |
| take | 3 elements | 691.0 | 132.0 | 5.23× faster |
| Array method: mean | 3 elements | 1,445.5 | 276.0 | 5.24× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,202.5 | 229.5 | 5.24× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| bincount | 1,024 elements | 1,253.0 | 238.5 | 5.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 750.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| squared length | 3 elements | 377.9 | 71.1 | 5.32× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| inner | 3 elements | 486.0 | 91.0 | 5.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,675.0 | 500.0 | 5.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,325.0 | 620.0 | 5.36× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,039.5 | 1,309.0 | 5.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 2,300.0 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| flatnonzero | 1,024 elements | 2,655.0 | 489.0 | 5.43× faster |
| 3D vector squared length | pre-existing rows | 383.4 | 70.5 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| nonzero | 1,024 elements | 2,292.0 | 419.5 | 5.46× faster |
| interp | 1,024 elements | 3,512.5 | 642.5 | 5.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 230.0 | 5.48× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,904.0 | 6,368.5 | 5.48× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,760.0 | 320.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| Array protocol: contains | 1,024 int64 elements | 1,179.2 | 213.4 | 5.53× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 213,130.0 | 38,493.5 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| hstack | 3 elements | 911.7 | 162.7 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| diagflat | 32 elements | 2,533.5 | 448.0 | 5.66× faster |
| argmin | 1,024 elements | 1,072.0 | 189.5 | 5.66× faster |
| 2D vector squared length | pre-existing rows | 395.1 | 69.7 | 5.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,795.5 | 1,187.5 | 5.72× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 190.0 | 5.74× faster |
| Output reuse: any | 8 × 3, float64 | 1,335.0 | 230.0 | 5.80× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,771.0 | 641.5 | 5.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 340.0 | 5.88× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,188.5 | 4,783.5 | 5.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 480.0 | 5.92× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,670.0 | 2,980.0 | 5.93× faster |
| Output reuse: amin | 512 × 3, float64 | 8,930.0 | 1,500.0 | 5.95× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 230.0 | 5.96× faster |
| isclose | 1,024 elements | 10,648.5 | 1,787.5 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,090.0 | 1,680.0 | 6.01× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 450.0 | 6.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,919.9 | 480.0 | 6.08× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,035.0 | 170.0 | 6.09× faster |
| ones | 3 elements | 574.8 | 93.9 | 6.12× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,305.0 | 2,490.0 | 6.15× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,890.0 | 1,120.0 | 6.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,950.0 | 6.15× faster |
| around | 3 elements | 727.0 | 118.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 440.0 | 6.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 840.0 | 6.21× faster |
| zeros like | 1,024 elements | 965.0 | 155.2 | 6.22× faster |
| argmax | 3 elements | 785.5 | 126.0 | 6.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 600.0 | 6.25× faster |
| random.uniform | 3 elements | 1,131.0 | 180.5 | 6.27× faster |
| outer | 3 elements | 1,272.0 | 202.5 | 6.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,035.0 | 1,750.0 | 6.31× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,291.5 | 204.5 | 6.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| linspace: dtype=int64 | 8 samples | 3,295.0 | 520.0 | 6.34× faster |
| Arguments: unique options | 512 elements | 16,370.0 | 2,580.0 | 6.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| argmin | 3 elements | 802.5 | 126.0 | 6.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 1,900.0 | 6.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 11,460.0 | 1,785.0 | 6.42× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,195.0 | 3,892.0 | 6.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,800.0 | 6.50× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 440.0 | 6.50× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,166.5 | 178.5 | 6.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| diagflat | 3 elements | 2,325.0 | 352.5 | 6.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| ones like | 3 elements | 773.5 | 116.5 | 6.64× faster |
| sum | 1,024 elements | 1,155.2 | 173.9 | 6.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,350.0 | 1,100.0 | 6.68× faster |
| unique: return index | 8 elements | 2,750.0 | 410.0 | 6.71× faster |
| linspace | 1,024 elements | 3,358.1 | 499.8 | 6.72× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 550.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 260.0 | 6.73× faster |
| round | 3 elements | 689.9 | 102.2 | 6.75× faster |
| zeros like | 3 elements | 680.2 | 99.7 | 6.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| linspace: dtype=bool | 8 samples | 3,075.0 | 450.0 | 6.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| searchsorted | 3 elements | 664.0 | 96.5 | 6.88× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,710.0 | 1,120.0 | 6.88× faster |
| argsort | 3 elements, non-monotonic | 944.0 | 137.0 | 6.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,663.0 | 239.5 | 6.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,650.0 | 1,100.0 | 6.95× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,325.0 | 190.0 | 6.97× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,669.0 | 238.5 | 7.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,840.0 | 1,120.0 | 7.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| any | 3 elements | 1,184.0 | 169.0 | 7.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,765.0 | 3,670.0 | 7.02× faster |
| linspace: retstep=True | 8 samples | 2,675.0 | 380.0 | 7.04× faster |
| tile | 1,024 elements | 2,254.0 | 319.5 | 7.05× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,335.0 | 3,724.9 | 7.07× faster |
| linspace: endpoint=False | 8 samples | 2,475.0 | 350.0 | 7.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,700.0 | 7.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 250.0 | 7.12× faster |
| allclose | 1,024 elements | 11,878.5 | 1,659.5 | 7.16× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,295.0 | 450.0 | 7.32× faster |
| Arguments: interp period | 8 elements | 5,785.0 | 790.0 | 7.32× faster |
| cumsum | 3 elements | 1,026.0 | 140.0 | 7.33× faster |
| ptp | 3 elements | 1,539.5 | 210.0 | 7.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| isneginf | 3 elements | 844.0 | 114.0 | 7.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,450.0 | 3,450.0 | 7.67× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,384.5 | 180.5 | 7.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,550.0 | 7.68× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,479.5 | 191.5 | 7.73× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,924.9 | 3,460.0 | 7.78× faster |
| 3D vector squared distance | pre-existing rows | 596.8 | 76.6 | 7.79× faster |
| amax | 3 elements | 903.4 | 114.2 | 7.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,399.9 | 3,455.0 | 7.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,820.0 | 3,500.0 | 7.95× faster |
| squared distance | 3 elements | 604.4 | 75.9 | 7.96× faster |
| prod | 3 elements | 1,037.5 | 130.0 | 7.98× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,365.0 | 170.0 | 8.03× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,005.0 | 3,480.0 | 8.05× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,690.0 | 3,440.0 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| any | 1,024 elements | 1,374.0 | 168.5 | 8.15× faster |
| sum | 3 elements | 944.4 | 115.8 | 8.16× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,800.0 | 220.0 | 8.18× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,768.0 | 215.5 | 8.20× faster |
| indices | 2 × 2 | 1,720.5 | 209.0 | 8.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 230.0 | 8.26× faster |
| cumprod | 3 elements | 991.5 | 120.0 | 8.26× faster |
| 2D vector squared distance | pre-existing rows | 607.0 | 72.9 | 8.33× faster |
| interp.periodic | 3 elements | 5,630.5 | 672.0 | 8.38× faster |
| amin | 3 elements | 903.1 | 106.7 | 8.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| interp.unordered | 1,024 elements | 41,132.0 | 4,740.5 | 8.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,502.5 | 172.0 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,146.5 | 130.0 | 8.82× faster |
| var | 1,024 elements | 5,583.0 | 631.5 | 8.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| isposinf | 3 elements | 1,008.0 | 113.5 | 8.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,400.0 | 1,500.0 | 8.93× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 461.0 | 51.5 | 8.95× faster |
| roll | 1,024 elements | 4,783.5 | 534.0 | 8.96× faster |
| linalg.norm | 3 elements | 765.4 | 85.1 | 8.99× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 468.0 | 51.5 | 9.09× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,492.0 | 164.0 | 9.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,300.0 | 250.0 | 9.20× faster |
| std | 1,024 elements | 6,023.0 | 652.0 | 9.24× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,310.0 | 250.0 | 9.24× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 205.0 | 9.32× faster |
| clip | 3 elements | 1,314.4 | 139.9 | 9.40× faster |
| Output reuse: mean | 8 × 3, float64 | 2,355.0 | 250.0 | 9.42× faster |
| 2D vector length (norm) | pre-existing rows | 784.3 | 83.0 | 9.45× faster |
| 3D vector length (norm) | pre-existing rows | 783.4 | 82.5 | 9.50× faster |
| cross | 1,024 × 3 | 16,999.5 | 1,789.0 | 9.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 170.0 | 9.59× faster |
| fabs | 1,024 elements | 2,159.0 | 221.5 | 9.75× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,122.0 | 624.5 | 9.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,900.0 | 800.0 | 9.88× faster |
| distance | 3 elements | 1,023.8 | 103.4 | 9.90× faster |
| Output reuse: any | 512 × 3, float64 | 5,160.0 | 520.0 | 9.92× faster |
| mean | 1,024 elements | 2,284.0 | 230.0 | 9.93× faster |
| 3D vector distance | pre-existing rows | 1,029.3 | 103.0 | 9.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,028.0 | 102.4 | 10.04× faster |
| all | 3 elements | 1,131.7 | 112.1 | 10.10× faster |
| sin | 1,024 elements | 4,120.8 | 407.8 | 10.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,505.0 | 830.0 | 10.25× faster |
| tan | 1,024 elements | 4,661.3 | 452.9 | 10.29× faster |
| cos | 1,024 elements | 4,184.0 | 405.8 | 10.31× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,402.5 | 1,912.0 | 10.67× faster |
| mean | 3 elements | 1,658.0 | 154.5 | 10.73× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,490.5 | 232.0 | 10.73× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,744.0 | 159.5 | 10.93× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,880.0 | 1,726.5 | 10.94× faster |
| Output reuse: all | 512 × 3, float64 | 5,295.0 | 480.0 | 11.03× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,970.0 | 175.0 | 11.26× faster |
| determinant | 3 × 3 | 1,549.7 | 136.8 | 11.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| linalg.det | 3 × 3 | 1,479.6 | 130.4 | 11.35× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 270.0 | 11.37× faster |
| Output reuse: var | 8 × 3, float64 | 5,210.0 | 450.0 | 11.58× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,684.5 | 144.0 | 11.70× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 470.0 | 11.70× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,950.0 | 250.0 | 11.80× faster |
| normalize | 3 elements | 1,151.5 | 97.3 | 11.83× faster |
| random.randint | 3 elements | 2,926.5 | 247.0 | 11.85× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 110,516.5 | 9,162.0 | 12.06× faster |
| argwhere | 3 elements | 1,531.6 | 125.4 | 12.21× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,664.0 | 7,612.0 | 12.30× faster |
| linspace | 3 elements | 2,607.9 | 211.4 | 12.34× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,934.5 | 151.5 | 12.77× faster |
| 2D vector normalization | pre-existing rows | 1,204.6 | 94.3 | 12.77× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,295.0 | 960.0 | 12.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,759.0 | 370.0 | 12.86× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 954.5 | 74.0 | 12.90× faster |
| 3D vector normalization | pre-existing rows | 1,193.9 | 92.1 | 12.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,620.0 | 585.0 | 13.03× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,190.0 | 2,160.0 | 13.05× faster |
| roll | 3 elements | 4,510.5 | 341.0 | 13.23× faster |
| Arguments: unique equal nan | 8 elements | 4,945.0 | 370.0 | 13.36× faster |
| sum | 128 values, packed bool | 1,342.5 | 99.0 | 13.56× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,110.0 | 2,130.0 | 13.67× faster |
| unique: return counts | 8 elements | 5,365.0 | 390.0 | 13.76× faster |
| tile | 3 elements | 1,948.0 | 139.5 | 13.96× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 560.0 | 14.00× faster |
| Arguments: var correction | 8 × 3, float64 | 5,330.0 | 380.0 | 14.03× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,375.0 | 380.0 | 14.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,465.0 | 2,169.9 | 14.50× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,910.0 | 2,120.0 | 14.58× faster |
| Array protocol: contains | 3 int64 elements | 1,016.7 | 68.0 | 14.95× faster |
| nanmax | 3 elements, finite/NaN | 1,647.0 | 110.0 | 14.97× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,190.0 | 610.0 | 15.07× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,280.0 | 350.0 | 15.09× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,714.0 | 3,819.0 | 15.11× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,405.5 | 819.0 | 15.15× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,680.0 | 370.0 | 15.35× faster |
| nanmin | 3 elements, finite/NaN | 1,665.5 | 108.0 | 15.42× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 360.0 | 15.56× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 360.0 | 15.56× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,772.5 | 171.0 | 16.21× faster |
| Arguments: unique options | 8 elements | 8,805.0 | 540.0 | 16.31× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,745.0 | 1,675.0 | 16.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,780.0 | 1,670.0 | 16.63× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,005.0 | 1,720.0 | 16.86× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,075.0 | 1,720.0 | 16.90× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,740.0 | 1,475.0 | 17.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,760.0 | 1,470.0 | 17.52× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,829.0 | 667.5 | 17.72× faster |
| unique | 1,024 elements | 8,112.2 | 436.3 | 18.59× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,944.5 | 211.0 | 18.69× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,425.0 | 1,410.0 | 18.74× faster |
| sum | 16,384 values, packed bool | 7,997.0 | 424.0 | 18.86× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,030.0 | 880.0 | 19.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,300.0 | 1,410.0 | 20.07× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,015.0 | 195.5 | 20.54× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,358.5 | 550.0 | 20.65× faster |
| nansum | 3 elements, finite/NaN | 2,424.5 | 114.5 | 21.17× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,554.0 | 969.0 | 23.28× faster |
| unique | 3 elements | 4,900.0 | 189.5 | 25.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,220.0 | 610.0 | 31.51× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 69,808.5 | 2,204.5 | 31.67× faster |
| isclose | 3 elements | 8,401.5 | 264.5 | 31.76× faster |
| unique: axis=0, return index | 8 × 2 | 16,925.0 | 530.0 | 31.93× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,000.0 | 680.0 | 32.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,040.0 | 4,525.0 | 32.50× faster |
| std | 3 elements | 5,122.5 | 157.0 | 32.63× faster |
| unique: axis=0, return counts | 512 × 2 | 140,934.9 | 4,310.0 | 32.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,415.0 | 5,560.0 | 35.33× faster |
| unique: axis=0, return counts | 8 × 2 | 18,155.0 | 510.0 | 35.60× faster |
| unique: axis=0, return index | 512 × 2 | 145,044.9 | 3,890.0 | 37.29× faster |
| var | 3 elements | 4,752.5 | 116.5 | 40.79× faster |
| allclose | 3 elements | 9,548.0 | 148.5 | 64.30× faster |
| 3D vector cross product | pre-existing rows | 10,941.5 | 95.2 | 114.93× faster |
| cross | 3 elements | 11,638.0 | 100.6 | 115.69× faster |
| Array protocol: repr | 3 int64 elements | 12,893.5 | 108.2 | 119.16× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,133.0 | 171.0 | 123.58× faster |
| coplanar | 4 points | 14,239.5 | 53.5 | 266.16× faster |
| coplanar | 1,024 points | 735,048.5 | 1,025.5 | 716.77× faster |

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
