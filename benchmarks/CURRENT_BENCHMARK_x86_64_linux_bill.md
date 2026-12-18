# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-18 09:28 MST on **bill**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2279/2291**
Output reuse at or above 2.0× NumPy: **207/272**
Median nvarray vs NumPy: **3.48× faster** · Average nvarray vs NumPy: **5.85× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,761.2 | 10,182.7 | 1.04× slower |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 9,671.9 | 10,041.7 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 112.0 | 115.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 111.8 | 115.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 111.8 | 114.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 112.3 | 114.5 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,500.0 | 15,800.0 | 1.02× slower |
| divmod **NumPy wins** | 1,024 elements | 9,486.7 | 9,651.1 | 1.02× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,904.9 | 7,993.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 82.4 | 83.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 82.7 | 83.1 | 1.00× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 12,276.2 | 12,305.2 | 1.00× slower |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,346.2 | 10,261.2 | 1.01× faster |
| Arguments: asarray copy | 8 × 3, float64 | 177.5 | 176.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,950.5 | 15,801.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,201.0 | 34,801.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,400.5 | 25,100.0 | 1.01× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 9,176.4 | 9,045.9 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,301.0 | 51,501.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 18,369.5 | 18,017.8 | 1.02× faster |
| sin out | 512 elements | 3,510.0 | 3,435.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 139,934.0 | 136,923.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,801.0 | 34,950.5 | 1.02× faster |
| exp | 1,024 elements | 5,521.3 | 5,388.8 | 1.02× faster |
| Arguments: array copy | 8 × 3, float64 | 180.0 | 174.5 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,050.0 | 16,500.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 17,600.0 | 1.03× faster |
| Array method: tolist | 1,024 elements | 25,782.9 | 24,930.4 | 1.03× faster |
| pow | 1,024 elements | 14,727.2 | 14,234.2 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 17,100.5 | 1.04× faster |
| power | 1,024 elements | 14,759.2 | 14,243.2 | 1.04× faster |
| log1p | 1,024 elements | 6,713.9 | 6,463.9 | 1.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 53,701.0 | 51,601.0 | 1.04× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 29,577.5 | 28,379.7 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 9,322.9 | 8,939.4 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,300.0 | 20,400.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 121,451.5 | 115,960.6 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,500.0 | 16,700.0 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,600.0 | 20,601.0 | 1.05× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 752.0 | 717.0 | 1.05× faster |
| Array method: tolist | 3 elements | 213.5 | 203.2 | 1.05× faster |
| arcsinh | 1,024 elements | 18,442.3 | 17,552.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,900.0 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 200.0 | 190.0 | 1.05× faster |
| arctan2 | 1,024 elements | 15,725.3 | 14,903.2 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,001.0 | 18,950.5 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,748.2 | 11,123.9 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.5 | 17,700.0 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 21,472.3 | 20,264.1 | 1.06× faster |
| log10 | 1,024 elements | 8,471.4 | 7,989.1 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,500.5 | 16,500.5 | 1.06× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 21,777.1 | 20,510.3 | 1.06× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,224.9 | 7,725.9 | 1.06× faster |
| Array method: transpose | 3 elements | 299.0 | 277.8 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 281.1 | 261.1 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,000.5 | 19,400.5 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| Array method: transpose | 1,024 elements | 318.8 | 293.5 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.5 | 14,850.5 | 1.09× faster |
| arctan | 1,024 elements | 6,488.6 | 5,966.1 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,300.0 | 15,901.0 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,400.0 | 19,600.0 | 1.09× faster |
| sin | 1,024 elements | 6,690.8 | 6,127.4 | 1.09× faster |
| expm1 | 1,024 elements | 5,501.8 | 5,028.3 | 1.09× faster |
| arccos | 1,024 elements | 6,925.8 | 6,311.6 | 1.10× faster |
| sinh | 1,024 elements | 12,247.2 | 11,155.2 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: reshape | 1,024 elements | 267.7 | 243.3 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 210.0 | 190.0 | 1.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,600.5 | 15,000.0 | 1.11× faster |
| cos | 1,024 elements | 6,907.9 | 6,237.4 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 15,101.0 | 1.11× faster |
| arcsin | 1,024 elements | 6,524.4 | 5,846.3 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,200.0 | 15,300.5 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 14,100.0 | 1.13× faster |
| tan | 1,024 elements | 8,770.6 | 7,772.5 | 1.13× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 646.5 | 572.8 | 1.13× faster |
| Arguments: astype copy | 8 × 3, float64 | 194.5 | 172.0 | 1.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 13,400.0 | 1.13× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 7,975.4 | 7,004.9 | 1.14× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 10,311.7 | 9,053.4 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 91,424.0 | 80,262.3 | 1.14× faster |
| Array method: tobytes | 3 elements | 158.9 | 139.4 | 1.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,400.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 115,246.1 | 100,219.4 | 1.15× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 37,845.6 | 32,802.4 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 220.0 | 190.0 | 1.16× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 598.5 | 516.3 | 1.16× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 547.8 | 472.5 | 1.16× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,016.8 | 18,120.5 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 365.5 | 315.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 449.9 | 386.8 | 1.16× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 502.3 | 429.3 | 1.17× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 7,722.9 | 6,585.6 | 1.17× faster |
| log2 | 1,024 elements | 5,646.1 | 4,810.3 | 1.17× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 500.3 | 425.5 | 1.18× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 487.0 | 412.0 | 1.18× faster |
| log | 1,024 elements | 5,358.1 | 4,527.3 | 1.18× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 456.0 | 378.5 | 1.20× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 489.3 | 405.3 | 1.21× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 478.3 | 391.8 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 189.9 | 153.1 | 1.24× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 466.5 | 375.5 | 1.24× faster |
| Array method: ravel | 3 elements | 191.0 | 153.5 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: reshape | 3 elements | 267.9 | 214.3 | 1.25× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,761.7 | 7,709.4 | 1.27× faster |
| zeros | 1,024 elements | 310.5 | 244.6 | 1.27× faster |
| square | 3 elements | 410.0 | 322.5 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 260.8 | 203.5 | 1.28× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 639.8 | 490.3 | 1.30× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 536.8 | 409.5 | 1.31× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| empty | 1,024 elements | 233.2 | 177.3 | 1.32× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,851.0 | 2,919.9 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,955.9 | 2,219.8 | 1.33× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,600.0 | 1,940.0 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,550.0 | 1,900.0 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,861.0 | 2,118.5 | 1.35× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 793.0 | 584.5 | 1.36× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 793.8 | 582.3 | 1.36× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.5 | 1.37× faster |
| Column-major output: add | 16 × 8, float64, transposed | 596.8 | 433.0 | 1.38× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 349.0 | 251.3 | 1.39× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,563.5 | 1,122.3 | 1.39× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 371.5 | 266.5 | 1.39× faster |
| nvarray | 3 elements | 210.0 | 150.4 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,500.0 | 1.40× faster |
| empty | 3 elements | 207.7 | 148.2 | 1.40× faster |
| zeros | 3 elements | 211.5 | 150.1 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,200.0 | 1.42× faster |
| sqrt | 1,024 elements | 1,148.8 | 805.8 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,977.3 | 11,112.9 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 609.8 | 422.5 | 1.44× faster |
| ceil | 1,024 elements | 703.6 | 483.8 | 1.45× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,119.0 | 8,989.4 | 1.46× faster |
| multiply | 3 elements | 407.7 | 277.0 | 1.47× faster |
| float64 | scalar 1,024 | 210.5 | 143.0 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,073.7 | 8,870.6 | 1.47× faster |
| floor | 1,024 elements | 708.9 | 480.5 | 1.48× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 885.5 | 598.8 | 1.48× faster |
| add | 3 elements | 414.6 | 280.1 | 1.48× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 702.3 | 472.8 | 1.49× faster |
| subtract | 3 elements | 412.8 | 277.7 | 1.49× faster |
| nvarray | 1,024 elements | 316.0 | 210.7 | 1.50× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,404.3 | 934.0 | 1.50× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,853.3 | 10,440.7 | 1.52× faster |
| subtract | 1,024 elements | 819.9 | 535.5 | 1.53× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,181.8 | 1,422.8 | 1.53× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 11,952.2 | 7,767.4 | 1.54× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,461.6 | 2,896.0 | 1.54× faster |
| isfinite | 1,024 elements | 642.0 | 413.3 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| float64 | scalar 3 | 219.0 | 139.5 | 1.57× faster |
| integer true divide | 1,024 elements, int64 | 2,576.2 | 1,626.6 | 1.58× faster |
| true divide | 1,024 elements | 976.9 | 616.0 | 1.59× faster |
| 2D vector addition | pre-existing rows | 442.8 | 279.2 | 1.59× faster |
| hypot | 1,024 elements | 10,024.2 | 6,297.6 | 1.59× faster |
| integer divide | 1,024 elements, int64 | 2,600.3 | 1,626.6 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| random.rand | 1,024 elements | 6,448.4 | 4,010.6 | 1.61× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,320.0 | 820.0 | 1.61× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,359.0 | 840.0 | 1.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,135.0 | 700.0 | 1.62× faster |
| iterable | 1,024 elements | 183.8 | 113.3 | 1.62× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 530.5 | 325.8 | 1.63× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 416,241.1 | 255,502.6 | 1.63× faster |
| sqrt out | 512 elements | 865.1 | 530.0 | 1.63× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,601.4 | 1,591.9 | 1.63× faster |
| 3D vector addition | pre-existing rows | 441.8 | 269.4 | 1.64× faster |
| divide | 1,024 elements | 1,000.8 | 608.6 | 1.64× faster |
| iterable | 3 elements | 183.5 | 111.5 | 1.65× faster |
| integer operator.negative | 1,024 elements, int64 | 619.8 | 375.0 | 1.65× faster |
| 3D vector component-wise multiplication | pre-existing rows | 439.1 | 265.6 | 1.65× faster |
| sinh | 3 elements | 430.0 | 258.3 | 1.66× faster |
| 2D vector component-wise multiplication | pre-existing rows | 438.8 | 263.5 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 488.5 | 292.3 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 890.1 | 1.67× faster |
| integer negative | 1,024 elements, int64 | 635.0 | 378.8 | 1.68× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,040.0 | 620.1 | 1.68× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 510.5 | 303.0 | 1.68× faster |
| Array method: copy | 3 elements | 286.1 | 169.4 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D vector subtraction | pre-existing rows | 436.4 | 257.1 | 1.70× faster |
| 3D vector subtraction | pre-existing rows | 443.0 | 260.5 | 1.70× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,409.8 | 2,004.3 | 1.70× faster |
| Array method: astype | 1,024 elements | 907.4 | 533.3 | 1.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,503.2 | 2,058.6 | 1.70× faster |
| log10 | 3 elements | 417.0 | 245.0 | 1.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,270.8 | 1,920.3 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 317.0 | 183.5 | 1.73× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 728.3 | 421.5 | 1.73× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 652.3 | 377.0 | 1.73× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 4,380.6 | 2,525.3 | 1.73× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 158,595.3 | 91,090.7 | 1.74× faster |
| less | 1,024 elements | 626.7 | 359.9 | 1.74× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 425.8 | 244.5 | 1.74× faster |
| integer mod | 3 elements, int64 | 424.8 | 243.2 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,193.3 | 681.8 | 1.75× faster |
| arctan2 | 3 elements | 453.0 | 258.8 | 1.75× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 625.0 | 356.3 | 1.75× faster |
| log1p | 3 elements | 429.8 | 245.0 | 1.75× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 563.8 | 321.3 | 1.75× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 158,402.0 | 90,087.4 | 1.76× faster |
| arcsinh | 3 elements | 474.8 | 269.5 | 1.76× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 698.0 | 395.5 | 1.76× faster |
| Array method: flatten | 3 elements | 310.3 | 175.8 | 1.77× faster |
| integer remainder | 3 elements, int64 | 431.2 | 244.2 | 1.77× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,891.3 | 11,818.7 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,475.4 | 1,964.5 | 1.77× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 19,072.6 | 10,749.4 | 1.77× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 456,921.5 | 257,080.8 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| expm1 | 3 elements | 445.8 | 250.5 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 535.1 | 300.1 | 1.78× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,949.3 | 11,682.9 | 1.79× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,068.2 | 6,707.6 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 583.0 | 323.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,489.5 | 825.8 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 654.7 | 361.7 | 1.81× faster |
| log2 | 3 elements | 426.3 | 235.5 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 580.0 | 320.0 | 1.81× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 565.8 | 312.0 | 1.81× faster |
| integer floor divide | 3 elements, int64 | 428.8 | 236.2 | 1.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,917.6 | 1,605.8 | 1.82× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,510.0 | 830.0 | 1.82× faster |
| Column-major output: less | 16 × 8, float64, transposed | 580.0 | 318.8 | 1.82× faster |
| arcsin | 3 elements | 433.8 | 238.3 | 1.82× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 586.8 | 322.3 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,640.7 | 897.7 | 1.83× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 581.3 | 317.5 | 1.83× faster |
| negative | 1,024 elements | 677.6 | 369.9 | 1.83× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 580.0 | 316.3 | 1.83× faster |
| Column-major output: add | 16 × 8, int64, transposed | 592.5 | 323.0 | 1.83× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 722.3 | 393.0 | 1.84× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 948.8 | 515.5 | 1.84× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 560.0 | 304.0 | 1.84× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 935.0 | 507.3 | 1.84× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 496,639.7 | 269,253.0 | 1.84× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,300.3 | 5,040.2 | 1.85× faster |
| log | 3 elements | 440.3 | 238.3 | 1.85× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 27,956.7 | 15,098.7 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,529.7 | 825.8 | 1.85× faster |
| Array method: max | 1,024 elements | 916.3 | 494.0 | 1.85× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 548.8 | 294.5 | 1.86× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,057.8 | 567.3 | 1.86× faster |
| integer operator.add | 1,024 elements, int64 | 800.7 | 429.4 | 1.86× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,625.0 | 870.0 | 1.87× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 568.0 | 304.0 | 1.87× faster |
| less equal | 1,024 elements | 623.6 | 333.2 | 1.87× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 954.5 | 509.8 | 1.87× faster |
| floor divide | 1,024 elements | 8,788.0 | 4,690.6 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 560.0 | 298.5 | 1.88× faster |
| arctan | 3 elements | 438.8 | 233.8 | 1.88× faster |
| integer operator.subtract | 1,024 elements, int64 | 804.4 | 428.4 | 1.88× faster |
| Column-major output: square | 16 × 8, float64, transposed | 511.5 | 272.3 | 1.88× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 588.8 | 313.3 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,381.7 | 735.2 | 1.88× faster |
| isfinite | 3 elements | 403.8 | 214.8 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,839.1 | 977.8 | 1.88× faster |
| frombuffer.writable | 3 elements | 321.3 | 170.8 | 1.88× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 557.8 | 296.3 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,412.1 | 750.0 | 1.88× faster |
| Arguments: empty like shape | 8 × 3, float64 | 526.5 | 279.5 | 1.88× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 848.3 | 450.3 | 1.88× faster |
| sin out | 8 elements | 490.0 | 260.1 | 1.88× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 532.8 | 282.0 | 1.89× faster |
| radians | 3 elements | 387.8 | 204.8 | 1.89× faster |
| sin | 3 elements | 382.4 | 201.9 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,523.9 | 803.9 | 1.90× faster |
| empty like | 3 elements | 350.8 | 185.0 | 1.90× faster |
| exp | 3 elements | 444.8 | 234.5 | 1.90× faster |
| arccos | 3 elements | 378.9 | 199.6 | 1.90× faster |
| integer abs | 1,024 elements, int64 | 697.4 | 367.3 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 371.3 | 195.3 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 581.0 | 305.3 | 1.90× faster |
| not equal | 1,024 elements | 631.3 | 330.9 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,175.0 | 615.2 | 1.91× faster |
| power | 3 elements | 451.5 | 236.3 | 1.91× faster |
| degrees | 3 elements | 394.0 | 206.2 | 1.91× faster |
| deg2rad | 3 elements | 393.9 | 206.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,406.7 | 735.2 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,368.8 | 714.9 | 1.91× faster |
| fmin | 1,024 elements | 981.8 | 512.3 | 1.92× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 602.8 | 314.5 | 1.92× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 36,045.7 | 18,727.4 | 1.92× faster |
| signbit | 1,024 elements | 606.0 | 314.8 | 1.93× faster |
| isinf | 1,024 elements | 637.3 | 331.0 | 1.93× faster |
| tan | 3 elements | 389.8 | 202.4 | 1.93× faster |
| greater equal | 1,024 elements | 634.0 | 329.1 | 1.93× faster |
| 2D vector component-wise division | pre-existing rows | 412.3 | 213.9 | 1.93× faster |
| integer absolute | 1,024 elements, int64 | 704.9 | 365.7 | 1.93× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 608.3 | 315.5 | 1.93× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 548.8 | 284.5 | 1.93× faster |
| concatenate | 1,024 elements | 1,300.0 | 673.3 | 1.93× faster |
| 3D vector component-wise division | pre-existing rows | 420.6 | 217.8 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,436.4 | 743.8 | 1.93× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 76,949.2 | 39,808.6 | 1.93× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 622.3 | 321.8 | 1.93× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 597.3 | 308.8 | 1.93× faster |
| where(condition): 1d | 8 elements | 465.0 | 240.1 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,155.1 | 596.1 | 1.94× faster |
| pow | 3 elements | 450.8 | 232.5 | 1.94× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 557.0 | 287.0 | 1.94× faster |
| rad2deg | 3 elements | 399.5 | 205.4 | 1.94× faster |
| greater | 1,024 elements | 649.0 | 333.4 | 1.95× faster |
| equal | 1,024 elements | 657.6 | 336.8 | 1.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,720.1 | 2,415.0 | 1.95× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 558.8 | 285.8 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 530.8 | 270.8 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 722.0 | 368.1 | 1.96× faster |
| integer add | 1,024 elements, int64 | 714.4 | 364.2 | 1.96× faster |
| cos | 3 elements | 393.9 | 200.6 | 1.96× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 582.8 | 295.8 | 1.97× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 668.5 | 338.8 | 1.97× faster |
| integer operator.absolute | 1,024 elements, int64 | 709.7 | 359.5 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,187.9 | 1,612.9 | 1.98× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 648.8 | 328.1 | 1.98× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 453,056.5 | 229,035.4 | 1.98× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 621.8 | 314.3 | 1.98× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 641.4 | 324.2 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 905.0 | 457.0 | 1.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,264.9 | 637.5 | 1.98× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 721.3 | 363.3 | 1.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,165.7 | 2,094.2 | 1.99× faster |
| random.uniform | 1,024 elements | 8,416.1 | 4,230.8 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,072.3 | 1,544.2 | 1.99× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 386.8 | 194.3 | 1.99× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 591.0 | 296.8 | 1.99× faster |
| Array method: all | 1,024 elements | 1,708.0 | 856.9 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,453.1 | 728.9 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,441.5 | 1,725.8 | 1.99× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 605.5 | 303.3 | 2.00× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,487.7 | 7,730.0 | 2.00× faster |
| Array method: min | 1,024 elements | 916.3 | 456.6 | 2.01× faster |
| interp.periodic | 1,024 elements | 39,719.4 | 19,770.1 | 2.01× faster |
| isscalar | 1,024 elements | 856.8 | 426.3 | 2.01× faster |
| multiply | 1,024 elements | 816.6 | 405.9 | 2.01× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,656.8 | 1,318.5 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,330.5 | 660.2 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 896.5 | 444.5 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,805.1 | 1,883.2 | 2.02× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 404.8 | 200.3 | 2.02× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 602.0 | 297.8 | 2.02× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 670.0 | 331.0 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,345.7 | 664.1 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,332.1 | 657.0 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,349.6 | 665.3 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,348.1 | 664.5 | 2.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,310.2 | 645.7 | 2.03× faster |
| Array method: astype | 3 elements | 414.8 | 203.9 | 2.03× faster |
| array | 3 elements | 366.8 | 179.9 | 2.04× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,355.7 | 13,902.0 | 2.04× faster |
| absolute | 1,024 elements | 708.2 | 347.2 | 2.04× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,003.9 | 4,413.1 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,386.0 | 678.1 | 2.04× faster |
| abs | 1,024 elements | 710.6 | 347.6 | 2.04× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 744.5 | 363.8 | 2.05× faster |
| signbit | 3 elements | 372.8 | 182.0 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 862.5 | 421.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,173.9 | 1,548.5 | 2.05× faster |
| operator.divmod | 3 elements | 1,029.9 | 502.4 | 2.05× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,133.1 | 2,014.7 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 614.5 | 299.5 | 2.05× faster |
| bitwise invert | 3 elements | 372.0 | 181.1 | 2.05× faster |
| isscalar | 3 elements | 876.3 | 425.3 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,398.1 | 677.4 | 2.06× faster |
| floor | 3 elements | 403.3 | 195.4 | 2.06× faster |
| invert | 3 elements | 369.0 | 178.6 | 2.07× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,467.5 | 709.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,973.5 | 1,436.0 | 2.07× faster |
| empty like | 1,024 elements | 381.0 | 183.8 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,905.9 | 1,884.0 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 896.5 | 432.3 | 2.07× faster |
| ceil | 3 elements | 407.7 | 196.3 | 2.08× faster |
| size | 1,024 elements | 318.5 | 153.3 | 2.08× faster |
| rint | 3 elements | 413.8 | 199.0 | 2.08× faster |
| bitwise not | 3 elements | 375.7 | 180.5 | 2.08× faster |
| isnan | 3 elements | 387.8 | 186.2 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,178.1 | 565.6 | 2.08× faster |
| integer operator.power | 3 elements, int64 | 462.8 | 222.0 | 2.08× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 434.3 | 208.3 | 2.08× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,650.6 | 3,188.1 | 2.09× faster |
| size | 3 elements | 320.0 | 153.3 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,374.2 | 657.0 | 2.09× faster |
| Array method: flatten | 1,024 elements | 528.8 | 252.7 | 2.09× faster |
| Output reuse: trunc | 512 × 3, float64 | 787.0 | 376.0 | 2.09× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 597.5 | 285.0 | 2.10× faster |
| isnan | 1,024 elements | 608.8 | 289.8 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,231.7 | 586.3 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,746.9 | 831.3 | 2.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,305.5 | 621.1 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.1 | 671.5 | 2.10× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 598.3 | 284.5 | 2.10× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,803.9 | 10,802.9 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,171.9 | 554.7 | 2.11× faster |
| Array method: copy | 1,024 elements | 524.8 | 248.4 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,217.6 | 575.8 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 901.3 | 426.0 | 2.12× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 121,129.7 | 57,238.9 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 436.3 | 206.1 | 2.12× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 579.0 | 273.3 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,234.8 | 582.8 | 2.12× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 592.5 | 279.3 | 2.12× faster |
| concatenate | 3 elements | 670.8 | 315.8 | 2.12× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,161.3 | 9,490.9 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 680.0 | 320.0 | 2.12× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,699.7 | 17,710.5 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 927.3 | 435.0 | 2.13× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 598.0 | 280.5 | 2.13× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 600.8 | 281.8 | 2.13× faster |
| hypot | 3 elements | 441.5 | 206.7 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,423.9 | 666.4 | 2.14× faster |
| logical and | 3 elements | 442.0 | 206.7 | 2.14× faster |
| integer divmod | 3 elements, int64 | 1,024.3 | 478.9 | 2.14× faster |
| integer operator.remainder | 3 elements, int64 | 496.8 | 232.1 | 2.14× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 36,068.2 | 16,841.5 | 2.14× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 361.3 | 168.5 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 559.5 | 260.8 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 941.0 | 438.5 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,354.0 | 1,561.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,269.2 | 1,521.1 | 2.15× faster |
| integer negative | 3 elements, int64 | 385.2 | 179.2 | 2.15× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,234.1 | 47,459.3 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 942.8 | 437.5 | 2.15× faster |
| Output reuse: isinf | 512 × 3, float64 | 637.8 | 295.8 | 2.16× faster |
| operator.floordiv | 3 elements | 484.7 | 224.7 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,146.9 | 531.6 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,152.8 | 1,924.6 | 2.16× faster |
| Output reuse: radians | 8 × 3, float64 | 387.5 | 179.5 | 2.16× faster |
| maximum | 3 elements | 425.6 | 197.0 | 2.16× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 121,126.4 | 56,029.6 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,366.1 | 1,555.9 | 2.16× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| fabs | 3 elements | 391.5 | 180.5 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,349.3 | 1,543.8 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,326.6 | 610.9 | 2.17× faster |
| sign | 3 elements | 384.3 | 176.9 | 2.17× faster |
| integer abs | 3 elements, int64 | 371.2 | 170.5 | 2.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,309.8 | 600.4 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,591.8 | 9,870.7 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,649.0 | 753.5 | 2.19× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,018.5 | 464.9 | 2.19× faster |
| left shift | 3 elements | 408.6 | 186.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,155.1 | 527.0 | 2.19× faster |
| frombuffer | 3 elements | 359.0 | 163.7 | 2.19× faster |
| Output reuse: add | 8 × 3, float64 | 559.8 | 254.8 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,160.6 | 1,893.0 | 2.20× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 610.3 | 277.5 | 2.20× faster |
| count nonzero | 16,384 values, packed bool | 1,172.0 | 532.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,900.5 | 5,400.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,666.8 | 755.8 | 2.21× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 683.8 | 310.0 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,159.0 | 525.4 | 2.21× faster |
| integer absolute | 3 elements, int64 | 377.4 | 170.7 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,277.0 | 577.4 | 2.21× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,621.7 | 4,345.9 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 709.8 | 320.5 | 2.21× faster |
| sqrt | 3 elements | 368.7 | 166.4 | 2.22× faster |
| integer greater | 1,024 elements, int64 | 785.8 | 354.4 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,000.0 | 5,400.0 | 2.22× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 900.0 | 2.22× faster |
| divide | 3 elements | 402.6 | 181.1 | 2.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 555.0 | 249.5 | 2.22× faster |
| isinf | 3 elements | 408.8 | 183.7 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 818.8 | 367.3 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 912.0 | 409.0 | 2.23× faster |
| integer less | 1,024 elements, int64 | 752.5 | 337.0 | 2.23× faster |
| Output reuse: greater | 512 × 3, float64 | 811.8 | 363.5 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,177.8 | 526.6 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,606.7 | 2,059.4 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 561.8 | 250.5 | 2.24× faster |
| squared length | 16,384 values, packed bool | 1,149.5 | 512.3 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,349.3 | 1,937.9 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,163.3 | 518.0 | 2.25× faster |
| Output reuse: isfinite | 512 × 3, float64 | 681.5 | 303.0 | 2.25× faster |
| maximum | 1,024 elements | 778.6 | 345.8 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 664.3 | 294.8 | 2.25× faster |
| integer less equal | 1,024 elements, int64 | 761.7 | 338.0 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,600.1 | 710.0 | 2.25× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,185.3 | 525.8 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,360.6 | 1,932.8 | 2.26× faster |
| minimum | 3 elements | 442.9 | 196.1 | 2.26× faster |
| trunc | 3 elements | 434.8 | 192.3 | 2.26× faster |
| positive | 3 elements | 381.6 | 168.4 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.3 | 534.4 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,925.4 | 1,290.3 | 2.27× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 641.3 | 282.8 | 2.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 576.0 | 254.0 | 2.27× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,574.8 | 694.0 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,288.3 | 567.2 | 2.27× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.6 | 557.8 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,353.9 | 594.5 | 2.28× faster |
| true divide | 3 elements | 405.3 | 177.4 | 2.28× faster |
| integer greater equal | 1,024 elements, int64 | 770.5 | 337.2 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,168.0 | 510.2 | 2.29× faster |
| atleast 2d | 3 elements | 614.8 | 268.3 | 2.29× faster |
| integer operator.less | 1,024 elements, int64 | 769.2 | 334.6 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,733.3 | 1,188.7 | 2.30× faster |
| trunc | 1,024 elements | 800.5 | 348.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 420.3 | 182.4 | 2.30× faster |
| Arguments: interp period | 512 elements | 18,205.3 | 7,900.2 | 2.30× faster |
| Arguments: tobytes order | 8 × 3, float64 | 499.0 | 216.5 | 2.30× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 725.3 | 314.5 | 2.31× faster |
| frombuffer | 1,024 elements | 371.3 | 160.8 | 2.31× faster |
| floor divide | 3 elements | 430.2 | 186.1 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,155.1 | 499.6 | 2.31× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 350.0 | 2.31× faster |
| integer minimum | 3 elements, int64 | 419.1 | 181.0 | 2.32× faster |
| fmin | 3 elements | 480.5 | 207.5 | 2.32× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 470.0 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,257.9 | 1,404.7 | 2.32× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 16,395.7 | 7,064.8 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,729.0 | 1,606.3 | 2.32× faster |
| copysign | 3 elements | 474.5 | 204.3 | 2.32× faster |
| integer operator.less equal | 1,024 elements, int64 | 773.5 | 332.9 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,409.8 | 1,895.3 | 2.33× faster |
| integer multiply | 1,024 elements, int64 | 817.1 | 350.8 | 2.33× faster |
| integer operator.greater | 1,024 elements, int64 | 780.5 | 335.0 | 2.33× faster |
| integer operator.greater equal | 1,024 elements, int64 | 782.6 | 335.2 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,168.4 | 500.4 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.6 | 500.0 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,448.9 | 1,903.9 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,416.5 | 1,883.6 | 2.34× faster |
| ndim | 3 elements | 290.0 | 123.5 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,522.7 | 1,923.5 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 386.8 | 164.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 959.8 | 408.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,539.1 | 1,928.2 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,180.9 | 501.6 | 2.35× faster |
| Arguments: fromiter count | 8 Python integers | 940.0 | 399.0 | 2.36× faster |
| atleast 1d | 3 elements | 330.5 | 140.2 | 2.36× faster |
| ndim | 1,024 elements | 284.8 | 120.8 | 2.36× faster |
| column stack | 1,024 elements | 3,621.3 | 1,534.8 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.9 | 528.9 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,201.8 | 508.8 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,450.5 | 9,500.0 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 387.9 | 164.1 | 2.36× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 663.8 | 280.5 | 2.37× faster |
| cumprod | 1,024 elements | 5,630.0 | 2,378.1 | 2.37× faster |
| absolute | 3 elements | 389.3 | 164.4 | 2.37× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,405.0 | 593.0 | 2.37× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,000.9 | 3,372.3 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,711.8 | 1,980.9 | 2.38× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 812.5 | 341.5 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.8 | 515.6 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,222.7 | 512.9 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,232.4 | 516.8 | 2.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 605.8 | 254.0 | 2.39× faster |
| integer equal | 1,024 elements, int64 | 696.6 | 291.7 | 2.39× faster |
| add | 1,024 elements | 874.7 | 366.2 | 2.39× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,782.1 | 2,420.5 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 389.4 | 162.9 | 2.39× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,189.5 | 496.9 | 2.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,203.5 | 502.4 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,420.1 | 1,010.0 | 2.40× faster |
| rint | 1,024 elements | 843.0 | 351.8 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,355.5 | 565.2 | 2.40× faster |
| logical not | 3 elements | 401.9 | 167.5 | 2.40× faster |
| sqrt out | 8 elements | 480.0 | 200.0 | 2.40× faster |
| fromiter | 3 elements | 827.0 | 344.3 | 2.40× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,516.7 | 3,954.6 | 2.41× faster |
| logical xor | 3 elements | 436.7 | 181.4 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,400.0 | 9,301.0 | 2.41× faster |
| Output reuse: add | 1,024 elements, packed float64 | 745.0 | 309.3 | 2.41× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 36,244.8 | 15,026.7 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,378.5 | 571.1 | 2.41× faster |
| abs | 3 elements | 399.9 | 165.6 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,205.5 | 498.4 | 2.42× faster |
| integer operator.multiply | 1,024 elements, int64 | 850.6 | 351.3 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,171.1 | 483.6 | 2.42× faster |
| integer positive | 3 elements, int64 | 405.0 | 167.2 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,356.3 | 559.0 | 2.43× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,805.6 | 1,977.5 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,900.5 | 12,300.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,387.1 | 570.3 | 2.43× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 415.5 | 170.8 | 2.43× faster |
| atleast 1d | 1,024 elements | 344.5 | 141.5 | 2.43× faster |
| Output reuse: equal | 512 × 3, float64 | 793.5 | 325.5 | 2.44× faster |
| bincount | 3 elements | 460.3 | 188.8 | 2.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 366.5 | 150.0 | 2.44× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 900.0 | 2.44× faster |
| integer power | 3 elements, int64 | 406.0 | 166.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,600.5 | 12,500.5 | 2.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,291.8 | 527.4 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,133.3 | 2,094.6 | 2.45× faster |
| remainder | 3 elements | 429.2 | 175.1 | 2.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.6 | 536.7 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.2 | 435.2 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.1 | 427.4 | 2.45× faster |
| result type | 1,024 elements | 269.2 | 109.6 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.9 | 484.4 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.0 | 482.8 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,175.1 | 1,699.2 | 2.46× faster |
| atleast 2d | 1,024 elements | 674.5 | 274.5 | 2.46× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 37,172.1 | 15,122.5 | 2.46× faster |
| minimum | 1,024 elements | 805.3 | 327.4 | 2.46× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,155.0 | 2,095.1 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,011.3 | 411.0 | 2.46× faster |
| integer not equal | 1,024 elements, int64 | 720.5 | 292.7 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,219.5 | 494.9 | 2.46× faster |
| integer operator.invert | 3 elements, int64 | 423.9 | 172.0 | 2.46× faster |
| Output reuse: less | 512 × 3, float64 | 792.5 | 321.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,700.5 | 8,800.0 | 2.47× faster |
| result type | 3 elements | 273.0 | 110.7 | 2.47× faster |
| integer operator.equal | 1,024 elements, int64 | 714.0 | 289.1 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,203.1 | 487.1 | 2.47× faster |
| negative | 3 elements | 413.0 | 167.2 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 804.5 | 325.5 | 2.47× faster |
| logical or | 3 elements | 439.1 | 177.6 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,951.0 | 11,700.0 | 2.47× faster |
| mod | 3 elements | 429.9 | 173.7 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,264.9 | 510.9 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,550.5 | 9,100.0 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.9 | 529.7 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,602.4 | 1,854.7 | 2.48× faster |
| matmul | 1,024 elements | 966.9 | 389.3 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,825.1 | 1,941.8 | 2.48× faster |
| invert | 1,024 elements | 648.1 | 260.7 | 2.49× faster |
| bitwise and | 3 elements | 402.7 | 161.9 | 2.49× faster |
| Output reuse: less equal | 512 × 3, float64 | 801.0 | 322.0 | 2.49× faster |
| fmax | 1,024 elements | 1,058.0 | 425.3 | 2.49× faster |
| integer pow | 3 elements, int64 | 414.4 | 166.4 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 401.3 | 161.1 | 2.49× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,260.9 | 2,914.5 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,700.0 | 8,300.5 | 2.49× faster |
| fmax | 3 elements | 510.0 | 204.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 924.0 | 370.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,500.0 | 9,001.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.4 | 476.6 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,298.9 | 519.5 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,369.9 | 547.7 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,331.7 | 532.0 | 2.50× faster |
| unravel index | 3 elements | 950.3 | 379.5 | 2.50× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 19,443.4 | 7,762.7 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,801.0 | 8,300.0 | 2.51× faster |
| integer less | 3 elements, int64 | 409.8 | 163.5 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,380.9 | 550.8 | 2.51× faster |
| bitwise not | 1,024 elements | 652.5 | 260.1 | 2.51× faster |
| logical and | 1,024 elements | 1,665.1 | 663.7 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,457.4 | 580.9 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,291.4 | 514.5 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,974.3 | 1,981.7 | 2.51× faster |
| bitwise and | 1,024 elements | 786.7 | 313.4 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,080.5 | 1,625.0 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,488.7 | 1,386.0 | 2.52× faster |
| bitwise or | 3 elements | 402.4 | 159.8 | 2.52× faster |
| 3D vector unary plus | pre-existing rows | 407.3 | 161.7 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,112.6 | 1,631.7 | 2.52× faster |
| integer equal | 3 elements, int64 | 413.7 | 164.1 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,913.0 | 1,948.5 | 2.52× faster |
| transpose | 1 × 3 | 517.8 | 205.0 | 2.53× faster |
| integer add | 3 elements, int64 | 405.4 | 160.5 | 2.53× faster |
| reshape | 1,024 elements | 894.3 | 353.8 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,069.5 | 818.5 | 2.53× faster |
| fmin.different | 1,024 elements | 910.5 | 360.0 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.4 | 1,186.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,330.5 | 525.8 | 2.53× faster |
| squared distance | 1,024 elements | 1,772.7 | 700.3 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,264.1 | 499.2 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,215.6 | 479.7 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,150.5 | 11,500.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,800.0 | 8,600.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,501.0 | 11,600.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,838.0 | 1,900.8 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,208.2 | 474.2 | 2.55× faster |
| shape | 1,024 elements | 294.5 | 115.5 | 2.55× faster |
| not equal | 3 elements | 422.6 | 165.6 | 2.55× faster |
| integer operator.negative | 3 elements, int64 | 436.0 | 170.7 | 2.55× faster |
| bitwise invert | 1,024 elements | 652.1 | 255.1 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.3 | 490.6 | 2.56× faster |
| integer minimum | 1,024 elements, int64 | 847.2 | 331.0 | 2.56× faster |
| shape | 3 elements | 295.3 | 115.3 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,963.8 | 1,937.1 | 2.56× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,107.3 | 432.0 | 2.56× faster |
| Array protocol: unpickle | 3 int64 elements | 5,076.0 | 1,973.1 | 2.57× faster |
| bool | scalar 3 | 317.3 | 123.3 | 2.57× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 771.1 | 299.6 | 2.57× faster |
| right shift | 1,024 elements | 826.2 | 321.0 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,089.1 | 1,588.3 | 2.57× faster |
| Output reuse: invert | 512 × 3, int64 | 729.8 | 283.3 | 2.58× faster |
| integer greater | 3 elements, int64 | 415.7 | 161.3 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,950.0 | 8,900.0 | 2.58× faster |
| equal | 3 elements | 423.7 | 164.3 | 2.58× faster |
| where | 1,024 elements | 1,842.9 | 714.6 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,801.0 | 11,550.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,306.3 | 505.5 | 2.58× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,440.8 | 557.0 | 2.59× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,975.0 | 1,150.0 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 848.0 | 326.8 | 2.59× faster |
| arange | 3 elements | 479.7 | 184.8 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,287.9 | 496.1 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,410.2 | 1,312.9 | 2.60× faster |
| integer multiply | 3 elements, int64 | 408.4 | 157.1 | 2.60× faster |
| right shift | 3 elements | 412.6 | 158.7 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,497.3 | 1,727.0 | 2.60× faster |
| integer subtract | 3 elements, int64 | 409.8 | 157.3 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 427.3 | 164.0 | 2.61× faster |
| less | 3 elements | 420.3 | 161.2 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,081.7 | 1,948.1 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,082.3 | 798.0 | 2.61× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 788.7 | 302.2 | 2.61× faster |
| squeeze | 1 × 3 | 361.0 | 138.3 | 2.61× faster |
| flip | 1,024 elements | 533.5 | 204.3 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 679.7 | 260.2 | 2.61× faster |
| transpose | 16 × 64 | 531.0 | 202.8 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,244.6 | 1,621.1 | 2.62× faster |
| integer maximum | 1,024 elements, int64 | 875.2 | 334.1 | 2.62× faster |
| bitwise xor | 3 elements | 423.6 | 161.7 | 2.62× faster |
| integer less equal | 3 elements, int64 | 426.3 | 162.6 | 2.62× faster |
| integer not equal | 3 elements, int64 | 428.4 | 163.1 | 2.63× faster |
| integer operator.positive | 3 elements, int64 | 425.1 | 161.8 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,348.5 | 511.3 | 2.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,091.5 | 413.5 | 2.64× faster |
| copysign | 1,024 elements | 1,458.8 | 552.3 | 2.64× faster |
| flip | 3 elements | 538.0 | 203.5 | 2.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 969.9 | 366.4 | 2.65× faster |
| integer operator.not equal | 1,024 elements, int64 | 772.6 | 291.6 | 2.65× faster |
| Output reuse: sign | 8 × 3, float64 | 340.3 | 128.3 | 2.65× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 977.5 | 368.5 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 988.8 | 372.5 | 2.65× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,043.0 | 4,908.3 | 2.66× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 18,998.6 | 7,148.5 | 2.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,271.9 | 1,230.5 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 677.4 | 254.7 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,096.6 | 1,916.0 | 2.66× faster |
| arange | 1,024 elements | 762.3 | 286.5 | 2.66× faster |
| column stack | 3 elements | 2,181.8 | 819.8 | 2.66× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,560.9 | 3,592.1 | 2.66× faster |
| integer greater equal | 3 elements, int64 | 432.6 | 162.5 | 2.66× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 993.0 | 373.0 | 2.66× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,880.0 | 4,838.1 | 2.66× faster |
| greater | 3 elements | 434.3 | 163.1 | 2.66× faster |
| operator.left shift | 1,024 elements | 781.8 | 292.7 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,551.0 | 10,300.0 | 2.67× faster |
| Output reuse: isnan | 512 × 3, float64 | 644.8 | 241.0 | 2.68× faster |
| bitwise or | 1,024 elements | 785.1 | 293.4 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,976.2 | 1,110.6 | 2.68× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 923.5 | 344.3 | 2.68× faster |
| Array method: prod | 3 elements | 807.0 | 300.8 | 2.68× faster |
| Output reuse: square | 512 × 3, float64 | 743.5 | 277.0 | 2.68× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 717.8 | 267.3 | 2.69× faster |
| operator.xor | 1,024 elements | 782.1 | 291.2 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| integer operator.invert | 1,024 elements, int64 | 661.1 | 245.9 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,329.7 | 493.8 | 2.69× faster |
| integer divide | 3 elements, int64 | 933.6 | 346.4 | 2.70× faster |
| less equal | 3 elements | 442.9 | 164.3 | 2.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,560.4 | 5,740.7 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.1 | 484.0 | 2.71× faster |
| searchsorted | 1,024 elements | 14,523.2 | 5,354.8 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,251.0 | 8,200.0 | 2.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,914.9 | 1,440.6 | 2.72× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,090.1 | 7,391.9 | 2.72× faster |
| 3D vector negation | pre-existing rows | 431.6 | 158.8 | 2.72× faster |
| sign | 1,024 elements | 1,248.6 | 459.4 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,377.3 | 506.5 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,633.8 | 5,741.1 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,201.0 | 10,350.5 | 2.72× faster |
| bool | scalar 1,024 | 335.3 | 123.0 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 715.6 | 262.5 | 2.73× faster |
| integer true divide | 3 elements, int64 | 951.4 | 348.6 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,750.0 | 8,700.0 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,303.5 | 477.3 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,400.0 | 8,199.9 | 2.73× faster |
| Output reuse: sign | 512 × 3, float64 | 1,546.0 | 565.8 | 2.73× faster |
| 2D vector negation | pre-existing rows | 432.3 | 158.2 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,500.5 | 7,500.5 | 2.73× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,230.1 | 450.0 | 2.73× faster |
| Output reuse: sqrt | 8 × 3, float64 | 353.5 | 129.3 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,750.5 | 8,300.0 | 2.74× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,562.8 | 1,298.5 | 2.74× faster |
| Output reuse: floor | 8 × 3, float64 | 376.0 | 136.8 | 2.75× faster |
| greater equal | 3 elements | 445.0 | 161.9 | 2.75× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,273.1 | 3,008.8 | 2.75× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,628.1 | 13,684.1 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,123.8 | 408.6 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 705.1 | 256.3 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,097.0 | 1,851.6 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,900.0 | 10,850.5 | 2.76× faster |
| bitwise xor | 1,024 elements | 783.1 | 283.8 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,598.1 | 1,665.7 | 2.76× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 7,064.5 | 2,558.5 | 2.76× faster |
| Output reuse: rint | 8 × 3, float64 | 327.3 | 118.5 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,483.3 | 1,621.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 397.7 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,900.5 | 10,800.0 | 2.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 16,450.7 | 5,941.9 | 2.77× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,009.5 | 364.5 | 2.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 16,457.7 | 5,940.7 | 2.77× faster |
| reshape | 3 elements | 902.3 | 325.5 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,031.7 | 371.9 | 2.77× faster |
| argmax | 1,024 elements | 1,687.3 | 607.5 | 2.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,552.6 | 5,959.1 | 2.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,308.6 | 2,988.9 | 2.78× faster |
| operator.right shift | 1,024 elements | 863.8 | 310.5 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,092.3 | 1,470.3 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.9 | 406.3 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 485.5 | 174.3 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.5 | 395.7 | 2.79× faster |
| normalize | 1,024 elements | 3,419.7 | 1,226.0 | 2.79× faster |
| operator.matmul | 1,024 elements | 828.5 | 297.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,600.5 | 8,100.5 | 2.79× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,337.1 | 2,987.7 | 2.79× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,326.1 | 2,983.3 | 2.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,140.0 | 408.3 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.7 | 371.9 | 2.79× faster |
| outer | 1,024 elements | 11,195.9 | 4,008.6 | 2.79× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,299.4 | 2,971.2 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.7 | 377.4 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,294.9 | 463.3 | 2.79× faster |
| left shift | 1,024 elements | 833.7 | 298.1 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.7 | 406.3 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,312.9 | 468.8 | 2.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 372.5 | 133.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,264.9 | 451.2 | 2.80× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,348.7 | 2,977.8 | 2.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,660.4 | 5,933.7 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,960.2 | 1,053.5 | 2.81× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,630.3 | 935.8 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,838.7 | 1,365.6 | 2.81× faster |
| around.decimals | 3 elements | 3,204.1 | 1,137.8 | 2.82× faster |
| isclose | 128 × 128, strided float64, broadcast column | 76,562.5 | 27,148.2 | 2.82× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,316.2 | 2,948.0 | 2.82× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,002.1 | 3,544.6 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,198.5 | 1,840.7 | 2.82× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 748.8 | 265.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,048.8 | 371.1 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,325.8 | 469.1 | 2.83× faster |
| Output reuse: signbit | 8 × 3, float64 | 342.0 | 121.0 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 718.0 | 253.9 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,280.6 | 1,865.0 | 2.83× faster |
| round.decimals | 3 elements | 3,225.1 | 1,139.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| Output reuse: hypot | 8 × 3, float64 | 739.3 | 260.8 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,098.5 | 1,796.5 | 2.84× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,660.0 | 1,640.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,001.0 | 9,500.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,150.5 | 9,550.5 | 2.84× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,114.8 | 8,120.4 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.1 | 396.1 | 2.85× faster |
| Output reuse: invert | 8 × 3, int64 | 345.5 | 121.3 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,889.9 | 1,364.5 | 2.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,315.3 | 1,862.8 | 2.85× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,841.3 | 7,989.0 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,007.8 | 352.4 | 2.86× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,394.0 | 487.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,455.1 | 1,556.3 | 2.86× faster |
| Output reuse: concatenate | 8 × 3, float64 | 843.0 | 294.3 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,500.0 | 9,600.0 | 2.86× faster |
| Output reuse: clip | 512 × 3, float64 | 3,502.8 | 1,222.3 | 2.87× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,720.1 | 600.0 | 2.87× faster |
| interp.unordered | 3 elements | 967.3 | 337.3 | 2.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,048.5 | 365.6 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 735.2 | 256.3 | 2.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 360.0 | 125.5 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.5 | 394.1 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 742.0 | 258.3 | 2.87× faster |
| logical xor | 1,024 elements | 1,653.1 | 575.2 | 2.87× faster |
| integer operator.equal | 3 elements, int64 | 464.2 | 161.5 | 2.87× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 685.0 | 238.3 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.4 | 385.2 | 2.87× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 15,353.4 | 5,339.9 | 2.88× faster |
| square | 1,024 elements | 830.5 | 288.8 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,300.5 | 7,400.5 | 2.88× faster |
| count nonzero | 3 elements | 390.0 | 135.3 | 2.88× faster |
| integer positive | 1,024 elements, int64 | 675.3 | 234.2 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.1 | 383.6 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,150.5 | 9,400.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,275.1 | 1,133.2 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,470.0 | 1,200.0 | 2.89× faster |
| diagonal | 1 × 3 | 900.3 | 311.0 | 2.89× faster |
| Output reuse: isfinite | 8 × 3, float64 | 345.8 | 119.3 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.8 | 370.3 | 2.90× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,100.4 | 7,603.8 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,070.8 | 1,742.6 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,455.5 | 1,529.3 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,225.1 | 1,449.6 | 2.91× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 46,174.0 | 15,819.0 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.6 | 459.0 | 2.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 751.6 | 257.2 | 2.92× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,539.9 | 12,840.0 | 2.92× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 6,866.6 | 2,348.4 | 2.92× faster |
| Array protocol: pickle | 3 int64 elements | 7,624.0 | 2,605.4 | 2.93× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,520.1 | 1,886.3 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,368.0 | 1,491.8 | 2.93× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,400.0 | 2.93× faster |
| diagonal | 32 × 32 | 899.3 | 307.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,563.4 | 1,557.1 | 2.93× faster |
| fmin.different | 3 elements | 453.0 | 154.5 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,820.0 | 1,298.9 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,366.9 | 1,482.4 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| isclose | 128 × 128, strided int64, broadcast column | 78,174.5 | 26,513.4 | 2.95× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,117.2 | 378.9 | 2.95× faster |
| dot | 1,024 elements | 811.0 | 274.9 | 2.95× faster |
| Output reuse: isinf | 8 × 3, float64 | 346.8 | 117.5 | 2.95× faster |
| integer operator.positive | 1,024 elements, int64 | 691.6 | 234.2 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,627.8 | 1,565.7 | 2.96× faster |
| logical not | 1,024 elements | 1,146.6 | 387.8 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,273.1 | 430.5 | 2.96× faster |
| interp | 3 elements | 1,010.8 | 341.3 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,310.6 | 442.2 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,366.1 | 1,471.9 | 2.97× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 10,581.3 | 3,564.9 | 2.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,712.9 | 576.6 | 2.97× faster |
| fliplr | 1,024 elements | 462.0 | 155.5 | 2.97× faster |
| diff | 1,024 elements | 3,484.3 | 1,172.5 | 2.97× faster |
| integer operator.less | 3 elements, int64 | 464.3 | 156.2 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.5 | 427.0 | 2.97× faster |
| integer operator.greater equal | 3 elements, int64 | 467.9 | 157.3 | 2.97× faster |
| nonzero | 3 elements | 733.3 | 246.5 | 2.97× faster |
| Arguments: take clip | 512 × 3, float64 | 2,770.1 | 930.1 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.9 | 1,274.6 | 2.98× faster |
| Output reuse: positive | 8 × 3, float64 | 339.0 | 113.8 | 2.98× faster |
| Output reuse: abs | 8 × 3, float64 | 330.8 | 111.0 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,164.5 | 390.6 | 2.98× faster |
| Output reuse: negative | 8 × 3, float64 | 352.8 | 118.3 | 2.98× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,869.8 | 626.8 | 2.98× faster |
| allclose | 128 × 128, strided float64, broadcast column | 82,392.8 | 27,611.2 | 2.98× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,597.3 | 1,540.0 | 2.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,043.4 | 349.2 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,419.2 | 1,477.4 | 2.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,452.8 | 1,154.3 | 2.99× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,819.6 | 1,609.8 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,608.3 | 1,205.1 | 2.99× faster |
| intp | scalar 1,024 | 361.8 | 120.7 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,159.8 | 386.7 | 3.00× faster |
| integer operator.greater | 3 elements, int64 | 467.6 | 155.9 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place power | 1,024 elements | 900.0 | 300.0 | 3.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,017.8 | 5,338.4 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 471.1 | 157.0 | 3.00× faster |
| fliplr | 3 elements | 469.5 | 156.3 | 3.00× faster |
| operator.right shift | 3 elements | 460.4 | 153.1 | 3.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,766.9 | 1,252.4 | 3.01× faster |
| int64 | scalar 1,024 | 362.0 | 120.3 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,816.1 | 1,267.2 | 3.01× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 9,029.6 | 2,994.7 | 3.02× faster |
| intp | scalar 3 | 363.5 | 120.5 | 3.02× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 36,035.1 | 11,943.8 | 3.02× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,427.5 | 473.0 | 3.02× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 9,004.1 | 2,982.1 | 3.02× faster |
| where(condition): 2d | 512 × 2 | 5,680.1 | 1,880.1 | 3.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,324.8 | 767.8 | 3.03× faster |
| integer operator.not equal | 3 elements, int64 | 474.5 | 156.6 | 3.03× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,472.2 | 4,772.8 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,098.1 | 1,681.3 | 3.03× faster |
| sort | 3 elements, non-monotonic | 1,043.8 | 344.0 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,073.5 | 1,670.3 | 3.04× faster |
| integer operator.bitwise and | 3 elements, int64 | 464.9 | 152.9 | 3.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| integer operator.bitwise or | 3 elements, int64 | 461.6 | 151.6 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,471.1 | 1,137.5 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,859.0 | 1,264.5 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,192.2 | 390.6 | 3.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,072.5 | 4,608.8 | 3.05× faster |
| vecdot | 1,024 elements | 860.0 | 281.5 | 3.06× faster |
| integer operator.add | 3 elements, int64 | 466.3 | 152.6 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,750.5 | 8,750.5 | 3.06× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,715.0 | 560.0 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.4 | 393.8 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,700.7 | 4,137.3 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,450.5 | 2,100.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,739.1 | 1,542.2 | 3.07× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,890.0 | 940.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,706.3 | 1,203.5 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,038.4 | 337.1 | 3.08× faster |
| copy | 3 elements | 575.5 | 186.8 | 3.08× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 9,181.1 | 2,980.0 | 3.08× faster |
| Array method: max | 3 elements | 666.4 | 216.1 | 3.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,407.1 | 1,428.5 | 3.09× faster |
| integer operator.subtract | 3 elements, int64 | 464.3 | 150.4 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.7 | 387.9 | 3.09× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,984.1 | 2,585.0 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.8 | 415.2 | 3.09× faster |
| operator.left shift | 3 elements | 468.0 | 151.4 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.9 | 378.1 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.4 | 384.4 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,305.9 | 421.1 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.1 | 421.1 | 3.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,683.6 | 542.2 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,297.3 | 417.6 | 3.11× faster |
| integer operator.multiply | 3 elements, int64 | 469.2 | 151.0 | 3.11× faster |
| diag | 3 elements | 1,326.3 | 426.0 | 3.11× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 62,181.7 | 19,966.6 | 3.11× faster |
| frombuffer.offset | 3 elements | 722.8 | 232.0 | 3.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,741.3 | 557.3 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,622.7 | 1,159.4 | 3.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,186.4 | 1,019.5 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.8 | 429.3 | 3.13× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,686.5 | 539.5 | 3.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 360.8 | 115.3 | 3.13× faster |
| operator.xor | 3 elements | 479.5 | 153.1 | 3.13× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,007.3 | 320.5 | 3.14× faster |
| integer operator.true divide | 3 elements, int64 | 1,002.9 | 318.7 | 3.15× faster |
| Array method: min | 3 elements | 669.3 | 212.6 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 733.8 | 232.8 | 3.15× faster |
| inner | 1,024 elements | 1,023.3 | 324.5 | 3.15× faster |
| eye | 32 × 32 | 3,519.1 | 1,115.3 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,050.5 | 1,600.5 | 3.16× faster |
| Array method: prod | 1,024 elements | 1,926.8 | 610.5 | 3.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,770.1 | 560.0 | 3.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 720.0 | 3.17× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 31,213.5 | 9,845.7 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,329.7 | 1,049.6 | 3.17× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,368.0 | 430.8 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,186.0 | 372.7 | 3.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.7 | 411.7 | 3.19× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,835.1 | 3,400.1 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.2 | 425.8 | 3.19× faster |
| diag | 32 elements | 1,784.5 | 557.3 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,256.7 | 392.2 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,235.2 | 385.2 | 3.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,065.6 | 1,890.9 | 3.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,601.0 | 8,600.0 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.1 | 417.2 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,750.5 | 4,900.0 | 3.21× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,253.5 | 389.9 | 3.21× faster |
| random.rand | 3 elements | 749.5 | 233.0 | 3.22× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 22,373.6 | 6,951.9 | 3.22× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 20,261.3 | 6,292.9 | 3.22× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,988.0 | 925.3 | 3.23× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 9,744.4 | 3,017.3 | 3.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,950.0 | 3.23× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 12,860.7 | 3,979.0 | 3.23× faster |
| squared length | 1,024 elements | 866.7 | 268.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,284.1 | 1,323.5 | 3.24× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 9,754.3 | 3,010.5 | 3.24× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,798.6 | 1,171.5 | 3.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,469.2 | 1,376.2 | 3.25× faster |
| int64 | scalar 3 | 399.3 | 122.8 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.0 | 409.4 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,950.0 | 4,900.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,400.0 | 4,400.0 | 3.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.5 | 1,100.0 | 3.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,055.5 | 322.3 | 3.27× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,283.8 | 392.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,050.5 | 4,900.5 | 3.28× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 12,877.5 | 3,922.0 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,300.1 | 700.0 | 3.29× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,542.8 | 469.5 | 3.29× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 12,802.2 | 3,892.3 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,008.7 | 306.6 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,651.0 | 4,450.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.8 | 407.8 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,594.6 | 1,389.1 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 9,869.8 | 2,983.8 | 3.31× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,022.4 | 308.6 | 3.31× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,005.3 | 302.8 | 3.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,800.0 | 3,250.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,800.0 | 4,450.5 | 3.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.1 | 1,307.8 | 3.33× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,289.0 | 387.5 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 986.2 | 295.7 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,850.5 | 4,450.5 | 3.34× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,197.8 | 358.8 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,807.5 | 1,139.1 | 3.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,736.0 | 818.3 | 3.34× faster |
| isneginf | 1,024 elements | 2,043.5 | 610.8 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,136.0 | 1,236.0 | 3.35× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,266.4 | 377.7 | 3.35× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,585.6 | 1,367.6 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,100.0 | 4,800.5 | 3.35× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,057.7 | 315.1 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,271.9 | 378.9 | 3.36× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,796.0 | 13,324.0 | 3.36× faster |
| interp | 1,024 elements | 6,667.4 | 1,981.3 | 3.37× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,027.2 | 305.2 | 3.37× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,392.7 | 3,977.4 | 3.37× faster |
| random.randint | 1,024 elements | 15,328.5 | 4,551.8 | 3.37× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 35,806.8 | 10,613.4 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 998.2 | 295.4 | 3.38× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 32,662.0 | 9,655.2 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,159.1 | 1,228.5 | 3.39× faster |
| round.decimals | 1,024 elements | 4,909.1 | 1,448.5 | 3.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,206.3 | 1,241.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,750.5 | 4,350.0 | 3.39× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 982.4 | 289.6 | 3.39× faster |
| copy | 1,024 elements | 876.5 | 258.0 | 3.40× faster |
| Output reuse: fmin | 8 × 3, float64 | 587.3 | 172.8 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,195.4 | 1,233.6 | 3.40× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,867.8 | 4,658.1 | 3.41× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 672.0 | 197.0 | 3.41× faster |
| eye | 2 × 2 | 1,475.5 | 432.3 | 3.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,022.3 | 299.1 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 803.4 | 235.0 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,057.2 | 308.7 | 3.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.4 | 1,052.4 | 3.42× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,082.3 | 315.5 | 3.43× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.1 | 650.0 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,016.5 | 295.6 | 3.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 565.0 | 164.3 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,801.0 | 4,300.0 | 3.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,170.1 | 630.0 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,900.0 | 4,900.0 | 3.45× faster |
| trace | 32 × 32 | 1,400.5 | 405.8 | 3.45× faster |
| Output reuse: fmax | 8 × 3, float64 | 609.3 | 176.5 | 3.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,050.0 | 3,200.0 | 3.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,280.0 | 660.0 | 3.45× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,153.0 | 623.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,359.1 | 1,548.1 | 3.46× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.4 | 371.1 | 3.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,095.3 | 313.8 | 3.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 470.3 | 134.4 | 3.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,300.0 | 3,800.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| all | 1,024 elements | 2,887.2 | 824.4 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 487.5 | 139.1 | 3.50× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,026.3 | 292.8 | 3.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,630.1 | 750.0 | 3.51× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 713.8 | 203.5 | 3.51× faster |
| around.decimals | 1,024 elements | 4,989.8 | 1,415.3 | 3.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,966.9 | 1,687.9 | 3.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,117.0 | 315.8 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,000.0 | 4,800.0 | 3.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,547.0 | 1,565.6 | 3.54× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,036.3 | 292.2 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,833.7 | 1,362.9 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 773.0 | 217.9 | 3.55× faster |
| ravel multi index | 3 elements | 1,103.8 | 311.0 | 3.55× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,164.1 | 1,735.0 | 3.55× faster |
| Array method: sum | 1,024 elements | 998.0 | 280.9 | 3.55× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 9,372.6 | 2,637.9 | 3.55× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,812.0 | 6,137.3 | 3.55× faster |
| ptp | 1,024 elements | 3,242.1 | 910.3 | 3.56× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 12,261.4 | 3,440.9 | 3.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,650.5 | 1,300.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,210.2 | 896.1 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,200.0 | 4,800.5 | 3.58× faster |
| divmod | 3 elements | 1,029.1 | 286.7 | 3.59× faster |
| Array method: any | 3 elements | 1,568.5 | 436.8 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,100.0 | 4,200.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,100.0 | 4,200.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,861.0 | 1,073.5 | 3.60× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,096.1 | 5,306.8 | 3.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,883.3 | 6,352.9 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,820.0 | 1,060.0 | 3.60× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 78,585.0 | 21,795.4 | 3.61× faster |
| Arguments: searchsorted right | 512 elements | 1,300.0 | 360.0 | 3.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,979.0 | 824.8 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,273.1 | 1,182.8 | 3.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,100.0 | 3,900.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,981.7 | 1,377.4 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,300.0 | 3,950.0 | 3.62× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,472.2 | 2,615.1 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,700.0 | 2,400.0 | 3.62× faster |
| integer operator.power | 1,024 elements, int64 | 2,094.4 | 577.6 | 3.63× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 306.2 | 84.4 | 3.63× faster |
| rad2deg | 1,024 elements | 1,845.5 | 508.6 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,800.5 | 4,900.0 | 3.63× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,189.6 | 6,381.2 | 3.63× faster |
| trace | 1 × 3 | 1,410.3 | 387.8 | 3.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.5 | 1,400.0 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,378.2 | 1,475.0 | 3.65× faster |
| vstack | 1,024 elements | 3,515.6 | 964.0 | 3.65× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 307.8 | 84.4 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,675.2 | 2,925.0 | 3.65× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 23,207.1 | 6,350.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,850.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,751.0 | 4,300.0 | 3.66× faster |
| squared length | 128 values, packed bool | 325.3 | 88.8 | 3.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,298.5 | 1,445.3 | 3.67× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,800.0 | 2,400.0 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,213.3 | 330.9 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,594.2 | 1,251.6 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,581.7 | 1,246.1 | 3.68× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 494.5 | 134.4 | 3.68× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,889.3 | 784.8 | 3.68× faster |
| positive | 1,024 elements | 895.1 | 243.1 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,787.3 | 485.3 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,800.0 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,848.1 | 1,042.2 | 3.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,350.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.5 | 1,700.0 | 3.71× faster |
| degrees | 1,024 elements | 1,844.5 | 497.6 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,600.5 | 4,200.0 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,635.1 | 440.0 | 3.72× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,478.0 | 397.5 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,950.0 | 1,600.0 | 3.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,279.2 | 4,641.5 | 3.72× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,843.6 | 1,836.3 | 3.73× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,994.9 | 1,876.5 | 3.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,350.5 | 1,700.0 | 3.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 309.4 | 82.8 | 3.74× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 36,505.8 | 9,765.9 | 3.74× faster |
| broadcast arrays | 3 elements | 1,733.0 | 463.0 | 3.74× faster |
| broadcast arrays | 1,024 elements | 1,708.0 | 456.3 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,246.1 | 332.8 | 3.74× faster |
| Output reuse: minimum | 8 × 3, float64 | 583.8 | 155.8 | 3.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,901.0 | 3,700.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,050.5 | 1,600.0 | 3.78× faster |
| 3D vector addition | existing row, tuple as left operand | 843.1 | 222.9 | 3.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,176.2 | 310.9 | 3.78× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 301.6 | 79.7 | 3.78× faster |
| logical or | 1,024 elements | 1,660.6 | 438.8 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,520.4 | 1,193.4 | 3.79× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,372.0 | 362.0 | 3.79× faster |
| ix  | 1,024 elements | 3,144.7 | 829.5 | 3.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.5 | 1,250.5 | 3.80× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,503.8 | 2,756.9 | 3.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.5 | 1,600.0 | 3.81× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 998.1 | 261.7 | 3.81× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 311.0 | 81.3 | 3.83× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 49,651.5 | 12,968.2 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,260.6 | 328.9 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,091.4 | 284.4 | 3.84× faster |
| distance | 1,024 elements | 3,025.5 | 786.6 | 3.85× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,350.1 | 1,390.0 | 3.85× faster |
| cumsum | 1,024 elements | 4,409.8 | 1,145.3 | 3.85× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,375.0 | 356.5 | 3.86× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,724.1 | 4,073.6 | 3.86× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,036.2 | 4,672.0 | 3.86× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,129.3 | 292.3 | 3.86× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,140.4 | 2,622.3 | 3.87× faster |
| 2D vector addition | existing row, tuple as left operand | 812.2 | 209.9 | 3.87× faster |
| Output reuse: maximum | 8 × 3, float64 | 598.5 | 154.5 | 3.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,600.0 | 3.88× faster |
| vstack | 3 elements | 2,508.8 | 646.8 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,300.0 | 4,200.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,301.0 | 4,200.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| ix  | 3 elements | 3,181.1 | 818.6 | 3.89× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,199.1 | 1,852.3 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,000.0 | 3,600.0 | 3.89× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,325.4 | 4,453.8 | 3.89× faster |
| flatnonzero | 3 elements | 1,381.0 | 354.8 | 3.89× faster |
| rollaxis | 1 × 3 | 836.3 | 214.8 | 3.89× faster |
| matmul | 3 elements | 853.3 | 218.8 | 3.90× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 310.9 | 79.7 | 3.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 16,400.0 | 4,200.0 | 3.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,401.0 | 4,200.0 | 3.91× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 525.0 | 134.4 | 3.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,892.8 | 484.0 | 3.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,300.5 | 6,200.0 | 3.92× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,458.5 | 372.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,468.0 | 374.0 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,057.4 | 269.1 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,500.0 | 3.93× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,323.8 | 336.5 | 3.93× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,688.0 | 429.0 | 3.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,401.0 | 6,200.0 | 3.94× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,691.8 | 2,715.3 | 3.94× faster |
| full | 1,024 elements | 1,257.8 | 318.5 | 3.95× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,200.0 | 4,100.0 | 3.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,500.0 | 6,200.5 | 3.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,464.5 | 622.8 | 3.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,074.2 | 271.1 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,650.0 | 4,200.5 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 1,400.0 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 801.3 | 202.0 | 3.97× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 982.0 | 247.5 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,789.5 | 1,459.0 | 3.97× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,730.1 | 940.0 | 3.97× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,573.4 | 2,662.3 | 3.97× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 521.9 | 131.3 | 3.97× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,151.8 | 289.5 | 3.98× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 49,999.8 | 12,554.0 | 3.98× faster |
| rollaxis | 16 × 64 | 872.3 | 219.0 | 3.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,150.5 | 3,300.0 | 3.98× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 523.4 | 131.3 | 3.99× faster |
| variable-count repeat | 512 elements, int64, reversed | 17,150.5 | 4,300.0 | 3.99× faster |
| Output reuse: equal | 8 × 3, float64 | 572.5 | 143.5 | 3.99× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 10,123.1 | 2,535.1 | 3.99× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,464.8 | 366.8 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,115.3 | 278.9 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,200.0 | 4,300.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| fromiter | 1,024 elements | 21,749.3 | 5,437.3 | 4.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 561.3 | 140.3 | 4.00× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 61,022.7 | 15,250.0 | 4.00× faster |
| where | 3 elements | 895.4 | 222.8 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,193.0 | 296.5 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,022.3 | 253.9 | 4.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.3 | 261.7 | 4.03× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,505.0 | 870.0 | 4.03× faster |
| argmin | 1,024 elements | 1,693.3 | 420.3 | 4.03× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 8,969.1 | 2,220.8 | 4.04× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 61,248.0 | 15,164.0 | 4.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 818.1 | 202.5 | 4.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,450.0 | 6,050.0 | 4.04× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 13,202.1 | 3,263.7 | 4.05× faster |
| diff | 3 elements | 2,754.8 | 679.8 | 4.05× faster |
| array equal | 1,024 elements | 2,128.8 | 524.5 | 4.06× faster |
| integer power | 1,024 elements, int64 | 2,070.4 | 510.1 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 872.1 | 214.4 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,044.5 | 256.3 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,364.9 | 334.0 | 4.09× faster |
| integer pow | 1,024 elements, int64 | 2,086.7 | 510.6 | 4.09× faster |
| Output reuse: less | 8 × 3, float64 | 565.5 | 138.3 | 4.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,693.8 | 1,392.2 | 4.09× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 13,166.5 | 3,217.1 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,359.0 | 332.0 | 4.09× faster |
| clip | 16 × 16, int64, broadcast array bounds | 4,074.3 | 995.3 | 4.09× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 13,138.7 | 3,207.9 | 4.10× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 13,266.2 | 3,238.7 | 4.10× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 894.3 | 218.0 | 4.10× faster |
| isposinf | 1,024 elements | 2,516.3 | 613.0 | 4.10× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 843.7 | 205.4 | 4.11× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,162.9 | 282.8 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.1 | 260.9 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 818.3 | 198.3 | 4.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,000.5 | 6,300.0 | 4.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,001.0 | 6,300.0 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.4 | 274.6 | 4.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,801.0 | 6,000.0 | 4.13× faster |
| nanmax | 1,024 elements, finite/NaN | 4,124.1 | 996.0 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,150.5 | 6,300.0 | 4.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,401.0 | 1,300.0 | 4.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 18,383.5 | 4,414.9 | 4.16× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,116.0 | 268.0 | 4.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,250.5 | 6,300.0 | 4.17× faster |
| vecdot | 3 elements | 752.3 | 180.5 | 4.17× faster |
| Arguments: take clip | 8 × 3, float64 | 1,506.8 | 361.5 | 4.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,245.7 | 298.4 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,487.5 | 356.0 | 4.18× faster |
| full | 3 elements | 812.8 | 194.5 | 4.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,284.8 | 1,024.2 | 4.18× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,268.6 | 1,259.3 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 855.4 | 204.4 | 4.18× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,130.1 | 269.5 | 4.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,794.6 | 1,381.3 | 4.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.1 | 327.0 | 4.20× faster |
| 3D vector subtraction | existing row, tuple as right operand | 845.8 | 201.4 | 4.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,801.0 | 5,900.0 | 4.20× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,327.5 | 2,455.9 | 4.21× faster |
| nanmin | 1,024 elements, finite/NaN | 3,985.8 | 946.3 | 4.21× faster |
| 3D vector addition | existing row, tuple as right operand | 909.3 | 214.8 | 4.23× faster |
| Output reuse: greater equal | 8 × 3, float64 | 589.8 | 139.3 | 4.23× faster |
| array equiv | 1,024 elements | 2,756.5 | 651.0 | 4.23× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,025.1 | 1,420.0 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.2 | 296.1 | 4.25× faster |
| Output reuse: less equal | 8 × 3, float64 | 592.8 | 139.0 | 4.26× faster |
| array equiv | 3 elements | 1,976.5 | 463.3 | 4.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,600.5 | 6,000.5 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,601.0 | 6,000.0 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.9 | 288.3 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 874.6 | 204.7 | 4.27× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,095.1 | 490.0 | 4.28× faster |
| Output reuse: greater | 8 × 3, float64 | 594.5 | 139.0 | 4.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,296.4 | 4,274.7 | 4.28× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,154.7 | 269.5 | 4.28× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 350.0 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 886.3 | 206.6 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 864.5 | 201.3 | 4.29× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,708.5 | 397.8 | 4.29× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 67,384.6 | 15,686.7 | 4.30× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,309.1 | 769.0 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,400.5 | 5,900.5 | 4.30× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,185.6 | 8,169.9 | 4.31× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,339.2 | 2,632.8 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.9 | 296.9 | 4.31× faster |
| Arguments: unique equal nan | 512 elements | 15,295.3 | 3,550.1 | 4.31× faster |
| full like | 1,024 elements | 1,521.0 | 353.0 | 4.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,045.0 | 936.7 | 4.32× faster |
| hstack | 1,024 elements | 2,449.2 | 566.9 | 4.32× faster |
| bincount | 1,024 elements | 1,399.5 | 323.3 | 4.33× faster |
| Output reuse: positive | 512 × 3, float64 | 977.0 | 225.5 | 4.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,500.5 | 1,500.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.3 | 291.0 | 4.34× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,579.9 | 1,515.3 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,271.5 | 292.2 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,759.3 | 1,322.3 | 4.36× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,805.1 | 2,480.1 | 4.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,212.5 | 278.1 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,290.6 | 295.3 | 4.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,806.1 | 1,328.3 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,730.6 | 1,307.4 | 4.38× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 78,574.8 | 17,925.5 | 4.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,277.8 | 290.6 | 4.40× faster |
| Arguments: searchsorted right | 8 elements | 1,298.8 | 295.3 | 4.40× faster |
| integer operator.matmul | 3 elements, int64 | 860.5 | 195.2 | 4.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,451.0 | 6,000.0 | 4.41× faster |
| ones | 1,024 elements | 1,326.2 | 300.7 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,150.5 | 4.43× faster |
| array equal | 3 elements | 1,641.3 | 369.8 | 4.44× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 97,064.3 | 21,848.6 | 4.44× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 29,878.5 | 6,720.6 | 4.45× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 527.3 | 118.5 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,450.0 | 1,000.0 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,900.0 | 2,000.0 | 4.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,352.8 | 303.9 | 4.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,300.0 | 5,900.0 | 4.46× faster |
| interp.unordered | 1,024 elements | 58,219.7 | 13,055.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,250.5 | 1,400.0 | 4.46× faster |
| repeat | 1,024 elements | 2,864.3 | 641.5 | 4.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,400.0 | 5,900.0 | 4.47× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,830.6 | 1,750.0 | 4.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,566.1 | 1,242.5 | 4.48× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,450.5 | 4.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,782.6 | 1,066.5 | 4.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 1,950.5 | 4.49× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 8,799.9 | 1,961.0 | 4.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 2,000.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,000.5 | 2,000.0 | 4.50× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 624.0 | 138.3 | 4.51× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,301.6 | 288.3 | 4.51× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 598,203.8 | 132,362.4 | 4.52× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,473.1 | 8,051.3 | 4.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| stack | 1,024 elements | 3,680.2 | 810.4 | 4.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,300.0 | 2,700.0 | 4.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,300.0 | 1,600.0 | 4.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,172.8 | 474.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,782.5 | 607.0 | 4.58× faster |
| count nonzero | 1,024 elements | 906.5 | 197.3 | 4.59× faster |
| Column-major output: add | 128 × 256, float64, transposed | 16,390.9 | 3,565.9 | 4.60× faster |
| count nonzero | 128 values, packed bool | 341.3 | 74.2 | 4.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,450.0 | 750.0 | 4.60× faster |
| squared length | 128 values, stepped bool | 406.0 | 88.0 | 4.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,400.0 | 1,600.0 | 4.62× faster |
| radians | 1,024 elements | 1,841.3 | 397.5 | 4.63× faster |
| deg2rad | 1,024 elements | 1,842.1 | 397.3 | 4.64× faster |
| Array method: any | 1,024 elements | 2,051.3 | 442.0 | 4.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,485.1 | 965.0 | 4.65× faster |
| identity | 32 × 32 | 2,984.8 | 640.8 | 4.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| Array method: sum | 3 elements | 662.6 | 141.9 | 4.67× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,285.2 | 1,770.0 | 4.68× faster |
| zeros like: dtype=bool | 8 elements | 1,360.0 | 290.0 | 4.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.5 | 1,300.0 | 4.69× faster |
| Array protocol: iter | 1,024 int64 elements | 37,418.1 | 7,965.6 | 4.70× faster |
| Array protocol: repr | 1,024 int64 elements | 51,798.2 | 11,005.7 | 4.71× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,600.8 | 340.0 | 4.71× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 17,641.4 | 3,744.4 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,499.8 | 318.0 | 4.72× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,336.8 | 283.0 | 4.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,201.0 | 1,100.0 | 4.73× faster |
| take | 1,024 elements | 2,700.0 | 570.5 | 4.73× faster |
| repeat | 3 elements | 1,090.0 | 230.0 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 16,798.5 | 3,534.5 | 4.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,375.1 | 919.2 | 4.76× faster |
| full like | 3 elements | 1,126.0 | 235.8 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,372.6 | 1,334.5 | 4.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 1,060.8 | 220.3 | 4.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,281.7 | 887.5 | 4.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,100.1 | 1,055.0 | 4.83× faster |
| amax | 1,024 elements | 2,066.8 | 427.3 | 4.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,380.1 | 900.1 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,801.0 | 1,600.0 | 4.88× faster |
| broadcast shapes | 1,024 elements | 1,516.5 | 311.0 | 4.88× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 680.5 | 139.5 | 4.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,980.1 | 1,020.0 | 4.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,030.1 | 620.0 | 4.89× faster |
| broadcast shapes | 3 elements | 1,536.0 | 314.0 | 4.89× faster |
| zeros like: dtype=int | 8 elements | 1,370.1 | 280.0 | 4.89× faster |
| Arguments: index range | 512 × 3, float64 | 28,055.4 | 5,730.1 | 4.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 35,505.6 | 7,220.1 | 4.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 750.5 | 4.93× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,826.9 | 4,832.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,900.2 | 3,020.1 | 4.93× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,453.1 | 293.7 | 4.95× faster |
| Output reuse: round | 512 × 3, float64 | 2,249.3 | 454.5 | 4.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 675.3 | 136.0 | 4.97× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,206.4 | 1,652.5 | 4.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 35,760.6 | 7,200.1 | 4.97× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,450.5 | 1,500.0 | 4.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 699.0 | 140.5 | 4.98× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,463.7 | 293.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,000.0 | 2,000.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| zeros like: dtype=float | 8 elements | 1,350.0 | 270.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,515.7 | 903.1 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,500.5 | 1,500.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.5 | 1,400.0 | 5.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,680.2 | 2,135.0 | 5.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 697.8 | 139.0 | 5.02× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,235.0 | 245.8 | 5.02× faster |
| Output reuse: sum | 512 × 3, float64 | 9,638.7 | 1,917.3 | 5.03× faster |
| linalg.norm | 1,024 elements | 1,772.4 | 352.4 | 5.03× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 24,635.2 | 4,892.7 | 5.04× faster |
| cross | 1,024 × 3 | 30,339.5 | 6,021.5 | 5.04× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,608.7 | 2,303.8 | 5.04× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 64,412.0 | 12,769.0 | 5.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,705.5 | 6,670.1 | 5.05× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,492.2 | 5,232.8 | 5.06× faster |
| 2D vector cross product | pre-existing rows | 559.8 | 110.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,600.0 | 1,500.0 | 5.07× faster |
| linspace: dtype=int64 | 512 samples | 8,415.2 | 1,660.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,550.5 | 700.0 | 5.07× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 635.8 | 125.3 | 5.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,900.0 | 1,950.0 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,794.2 | 352.4 | 5.09× faster |
| inner | 3 elements | 828.0 | 162.5 | 5.10× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 620.8 | 121.8 | 5.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,714.6 | 1,701.5 | 5.12× faster |
| Output reuse: radians | 512 × 3, float64 | 2,513.8 | 490.5 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,768.4 | 344.9 | 5.13× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,848.1 | 555.1 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 1,500.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,700.0 | 1,500.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,800.5 | 2,100.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.5 | 700.0 | 5.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,860.0 | 750.0 | 5.15× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 15,300.7 | 2,962.6 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,850.5 | 2,100.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,750.5 | 1,500.0 | 5.17× faster |
| identity | 2 × 2 | 2,491.8 | 481.8 | 5.17× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,250.3 | 241.5 | 5.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 1,068.7 | 206.3 | 5.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 2,100.0 | 5.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| clip | 1,024 elements | 3,261.3 | 626.8 | 5.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 682.8 | 131.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,700.0 | 2,050.5 | 5.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,418.6 | 846.0 | 5.22× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,292.0 | 247.3 | 5.22× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,690.6 | 1,086.3 | 5.24× faster |
| zeros like: dtype=bool | 512 elements | 1,520.0 | 290.0 | 5.24× faster |
| around | 1,024 elements | 2,154.3 | 411.0 | 5.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,855.1 | 735.1 | 5.24× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,050.5 | 200.0 | 5.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,763.4 | 905.1 | 5.26× faster |
| amin | 1,024 elements | 2,108.6 | 399.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| outer | 3 elements | 1,982.5 | 375.0 | 5.29× faster |
| operator.matmul | 3 elements | 798.8 | 151.0 | 5.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,718.0 | 887.5 | 5.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,780.1 | 710.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,000.0 | 1,500.0 | 5.33× faster |
| fabs | 1,024 elements | 1,848.5 | 346.0 | 5.34× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,593.8 | 297.7 | 5.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,750.5 | 700.0 | 5.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,750.5 | 699.9 | 5.36× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,454.6 | 1,017.0 | 5.36× faster |
| nonzero | 1,024 elements | 3,232.6 | 602.3 | 5.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,670.1 | 870.0 | 5.37× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,776.8 | 889.5 | 5.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,210.2 | 1,715.0 | 5.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,712.2 | 1,063.3 | 5.37× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 96,246.0 | 17,886.3 | 5.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,100.0 | 1,500.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,350.0 | 2,100.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,350.5 | 2,100.0 | 5.41× faster |
| Output reuse: stack | 8 × 3, float64 | 3,015.3 | 557.5 | 5.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,305.0 | 610.0 | 5.42× faster |
| stack | 3 elements | 2,685.4 | 495.2 | 5.42× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,122.6 | 1,497.5 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.5 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,801.0 | 700.0 | 5.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,293.4 | 606.3 | 5.43× faster |
| Output reuse: add | 32,768 elements, packed float64 | 15,623.2 | 2,869.7 | 5.44× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 4,174.8 | 766.8 | 5.44× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,588.5 | 291.5 | 5.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.5 | 1,000.0 | 5.45× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 75,693.2 | 13,868.5 | 5.46× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,976.8 | 728.3 | 5.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,700.5 | 1,400.0 | 5.50× faster |
| zeros like: dtype=int | 512 elements | 1,715.0 | 310.0 | 5.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,136.8 | 566.3 | 5.54× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 550.0 | 5.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,446.9 | 260.9 | 5.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,550.5 | 1,000.0 | 5.55× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 19,921.1 | 3,588.1 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,421.9 | 796.1 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.5 | 1,400.5 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.5 | 600.0 | 5.58× faster |
| zeros like: dtype=float | 512 elements | 1,740.0 | 310.0 | 5.61× faster |
| ones like | 1,024 elements | 1,855.8 | 330.3 | 5.62× faster |
| round | 1,024 elements | 1,977.1 | 351.5 | 5.62× faster |
| flatnonzero | 1,024 elements | 4,002.6 | 710.8 | 5.63× faster |
| linspace: dtype=bool | 512 samples | 7,830.1 | 1,390.0 | 5.63× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,759.1 | 844.5 | 5.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.5 | 1,100.0 | 5.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,024.3 | 1,245.3 | 5.64× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,338.3 | 414.5 | 5.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,331.7 | 766.0 | 5.65× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,395.2 | 1,660.0 | 5.66× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 10,320.9 | 1,823.3 | 5.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,654.7 | 292.2 | 5.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,345.0 | 766.8 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,900.0 | 2,100.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,721.5 | 479.7 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 650.5 | 5.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,000.0 | 1,400.0 | 5.71× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,836.9 | 1,545.3 | 5.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,049.7 | 531.7 | 5.74× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 4,216.3 | 733.5 | 5.75× faster |
| linspace: dtype=float64 | 512 samples | 7,035.1 | 1,220.0 | 5.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,750.0 | 650.0 | 5.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.5 | 900.0 | 5.78× faster |
| moveaxis | 1 × 3 | 3,703.8 | 638.8 | 5.80× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 46,633.5 | 8,021.9 | 5.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,463.0 | 936.7 | 5.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,200.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,000.0 | 1,200.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.5 | 600.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 650.0 | 5.85× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,240.3 | 724.5 | 5.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,800.0 | 2,000.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 600.0 | 5.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,550.5 | 600.0 | 5.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,550.5 | 600.0 | 5.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 650.0 | 5.92× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,349.4 | 1,239.3 | 5.93× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,314.1 | 726.8 | 5.94× faster |
| array | 1,024 elements | 28,784.5 | 4,839.0 | 5.95× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,322.6 | 722.3 | 5.98× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,780.9 | 296.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.5 | 500.0 | 6.00× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,383.8 | 726.8 | 6.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24,453.9 | 4,045.0 | 6.05× faster |
| broadcast to | 1,024 elements | 3,055.3 | 505.0 | 6.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,450.0 | 900.0 | 6.06× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,735.6 | 4,071.9 | 6.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,650.5 | 600.0 | 6.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,650.5 | 600.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,417.7 | 724.6 | 6.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,724.6 | 1,429.8 | 6.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,918.4 | 641.0 | 6.11× faster |
| moveaxis | 16 × 64 | 3,880.3 | 634.3 | 6.12× faster |
| 3D vector dot product | pre-existing rows | 678.3 | 110.7 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,203.2 | 522.3 | 6.13× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| broadcast to | 3 elements | 3,148.8 | 510.5 | 6.17× faster |
| ravel multi index | 1,024 elements | 5,238.1 | 848.5 | 6.17× faster |
| ones | 3 elements | 960.2 | 155.4 | 6.18× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,585.0 | 580.0 | 6.18× faster |
| Arguments: interp period | 8 elements | 11,776.4 | 1,901.8 | 6.19× faster |
| argwhere | 1,024 elements | 6,615.9 | 1,068.4 | 6.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| prod | 1,024 elements | 3,195.3 | 515.3 | 6.20× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,162.1 | 26,120.7 | 6.21× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 6,262.1 | 1,003.3 | 6.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,750.0 | 600.0 | 6.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,100.0 | 6.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,605.6 | 1,052.0 | 6.28× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 2,500.0 | 6.28× faster |
| dot | 3 elements | 694.7 | 110.2 | 6.30× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,834.1 | 607.3 | 6.31× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,730.0 | 590.0 | 6.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,202.8 | 347.5 | 6.34× faster |
| linspace | 1,024 elements | 6,935.5 | 1,093.8 | 6.34× faster |
| unique: return index | 512 elements | 15,090.2 | 2,370.1 | 6.37× faster |
| Output reuse: stack | 512 × 3, float64 | 7,998.4 | 1,253.0 | 6.38× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,514.9 | 1,175.5 | 6.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,649.3 | 1,039.5 | 6.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,000.0 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,850.5 | 600.0 | 6.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,680.2 | 1,350.0 | 6.43× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,434.3 | 222.8 | 6.44× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,770.1 | 740.0 | 6.45× faster |
| 2D vector dot product | pre-existing rows | 695.2 | 107.8 | 6.45× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,793.4 | 277.7 | 6.46× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,116.8 | 3,259.8 | 6.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,685.1 | 720.0 | 6.51× faster |
| determinant | 32 × 32 | 10,797.2 | 1,659.2 | 6.51× faster |
| linalg.det | 32 × 32 | 10,769.2 | 1,652.1 | 6.52× faster |
| Array method: mean | 1,024 elements | 3,522.6 | 540.3 | 6.52× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,776.6 | 272.3 | 6.52× faster |
| indices | 32 × 32 | 4,615.6 | 704.5 | 6.55× faster |
| searchsorted | 3 elements | 1,262.0 | 192.5 | 6.56× faster |
| argsort | 3 elements, non-monotonic | 1,623.8 | 247.5 | 6.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.5 | 800.0 | 6.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,223.1 | 642.2 | 6.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,450.5 | 2,500.0 | 6.58× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,000.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.5 | 500.0 | 6.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,883.3 | 588.0 | 6.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,945.1 | 1,050.1 | 6.61× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,786.2 | 10,670.2 | 6.63× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.8 | 421.9 | 6.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,730.8 | 410.5 | 6.65× faster |
| linspace: endpoint=False | 512 samples | 5,660.1 | 850.0 | 6.66× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,000.0 | 1,200.0 | 6.67× faster |
| ones like | 3 elements | 1,361.0 | 204.0 | 6.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,869.6 | 429.7 | 6.68× faster |
| take | 3 elements | 1,260.5 | 188.5 | 6.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,040.1 | 750.0 | 6.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,365.3 | 3,027.3 | 6.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,746.6 | 853.1 | 6.74× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 795.5 | 118.0 | 6.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,598.9 | 1,422.0 | 6.75× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,730.0 | 550.0 | 6.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| remainder | 1,024 elements | 7,810.5 | 1,146.2 | 6.81× faster |
| mod | 1,024 elements | 7,805.2 | 1,143.4 | 6.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,271.1 | 10,110.1 | 6.85× faster |
| ptp | 3 elements | 2,575.5 | 375.5 | 6.86× faster |
| around | 3 elements | 1,518.8 | 221.3 | 6.86× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,767.9 | 1,422.3 | 6.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,697.3 | 246.9 | 6.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,415.0 | 640.0 | 6.90× faster |
| meshgrid | two 32-element vectors | 19,902.6 | 2,883.8 | 6.90× faster |
| Arguments: index range | 8 × 3, float64 | 3,274.5 | 473.3 | 6.92× faster |
| linspace: retstep=True | 512 samples | 6,455.1 | 930.0 | 6.94× faster |
| 2D vector squared length | pre-existing rows | 728.4 | 104.2 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,400.0 | 1,200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,400.0 | 1,200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| Array method: mean | 3 elements | 3,001.3 | 426.3 | 7.04× faster |
| zeros like | 1,024 elements | 1,547.9 | 219.7 | 7.05× faster |
| 3D vector squared length | pre-existing rows | 740.8 | 104.9 | 7.06× faster |
| squared length | 3 elements | 747.4 | 105.7 | 7.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,045.2 | 1,700.1 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 900.5 | 7.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 900.0 | 7.11× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 56,436.7 | 7,934.6 | 7.11× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,380.2 | 1,740.0 | 7.12× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,256.3 | 457.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,401.0 | 1,600.0 | 7.13× faster |
| random.uniform | 3 elements | 2,069.5 | 289.8 | 7.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,730.1 | 242.2 | 7.14× faster |
| hstack | 3 elements | 1,786.2 | 248.9 | 7.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,500.0 | 1,600.0 | 7.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,621.0 | 8,530.2 | 7.22× faster |
| zeros like | 3 elements | 1,147.1 | 158.3 | 7.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,129.3 | 430.5 | 7.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,650.5 | 500.0 | 7.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,050.0 | 1,500.0 | 7.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,621.9 | 625.8 | 7.39× faster |
| array split | 1,024 elements | 9,212.4 | 1,247.3 | 7.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 1,500.0 | 7.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,700.1 | 500.0 | 7.40× faster |
| Output reuse: amax | 512 × 3, float64 | 19,559.1 | 2,642.8 | 7.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.5 | 500.0 | 7.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.5 | 500.0 | 7.40× faster |
| isneginf | 3 elements | 1,398.0 | 188.8 | 7.40× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,250.2 | 1,110.1 | 7.43× faster |
| interp.periodic | 3 elements | 11,849.2 | 1,594.0 | 7.43× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,240.0 | 570.0 | 7.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 900.0 | 7.44× faster |
| Array protocol: contains | 1,024 int64 elements | 2,518.6 | 336.5 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,501.0 | 600.0 | 7.50× faster |
| argmin | 3 elements | 1,478.5 | 196.8 | 7.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 1,500.0 | 7.53× faster |
| split | 1,024 elements | 10,215.7 | 1,354.8 | 7.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,150.0 | 550.0 | 7.55× faster |
| argmax | 3 elements | 1,475.5 | 195.0 | 7.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| Output reuse: mean | 512 × 3, float64 | 13,081.7 | 1,723.8 | 7.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,966.1 | 653.9 | 7.59× faster |
| expand dims | 1,024 elements | 2,213.0 | 291.3 | 7.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,490.1 | 590.0 | 7.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 800.0 | 7.62× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,060.1 | 270.0 | 7.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,484.8 | 325.0 | 7.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,280.1 | 690.0 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| operator.divmod | 1,024 elements | 9,640.8 | 1,246.5 | 7.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 800.0 | 7.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,880.0 | 500.0 | 7.76× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 450.0 | 7.78× faster |
| Output reuse: amin | 512 × 3, float64 | 19,683.8 | 2,526.0 | 7.79× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| squared length | 16,384 values, stepped bool | 5,850.1 | 743.0 | 7.87× faster |
| round | 3 elements | 1,354.9 | 172.0 | 7.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,000.5 | 3,300.0 | 7.88× faster |
| sum | 1,024 elements | 2,198.0 | 277.5 | 7.92× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,230.1 | 660.0 | 7.92× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,061.0 | 8,075.1 | 7.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,625.4 | 961.0 | 7.93× faster |
| Arguments: std correction | 512 × 3, float64 | 28,890.4 | 3,640.1 | 7.94× faster |
| array split | 3 elements | 8,318.4 | 1,042.8 | 7.98× faster |
| integer divmod | 1,024 elements, int64 | 9,673.3 | 1,210.9 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 500.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| expand dims | 3 elements | 2,291.3 | 284.8 | 8.05× faster |
| diagflat | 32 elements | 5,112.6 | 635.0 | 8.05× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,730.0 | 214.8 | 8.05× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,045.8 | 129.8 | 8.06× faster |
| Output reuse: take | 512 × 3, float64 | 4,270.6 | 528.8 | 8.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,500.5 | 800.0 | 8.13× faster |
| split | 3 elements | 9,303.2 | 1,143.3 | 8.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| indices | 2 × 2 | 3,012.5 | 364.3 | 8.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,065.0 | 975.0 | 8.27× faster |
| meshgrid | two 3-element vectors | 16,984.5 | 2,045.0 | 8.31× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,550.1 | 1,390.1 | 8.31× faster |
| cumsum | 3 elements | 1,866.0 | 224.3 | 8.32× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 33,396.0 | 4,010.1 | 8.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,855.9 | 342.2 | 8.35× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,610.5 | 3,780.1 | 8.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 550.0 | 8.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,908.7 | 942.2 | 8.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 500.0 | 8.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 500.0 | 8.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 754.7 | 89.1 | 8.47× faster |
| diagflat | 3 elements | 4,539.8 | 535.5 | 8.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,092.3 | 953.9 | 8.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.5 | 8.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,250.5 | 500.0 | 8.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 758.6 | 89.1 | 8.51× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 763.3 | 89.1 | 8.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 764.1 | 89.1 | 8.58× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,230.0 | 260.0 | 8.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 500.0 | 8.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 500.0 | 8.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 500.0 | 8.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.5 | 500.0 | 8.60× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 14,239.7 | 1,654.8 | 8.61× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,710.5 | 3,680.1 | 8.62× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,375.6 | 3,640.0 | 8.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 31,900.0 | 3,700.0 | 8.62× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,403.8 | 507.0 | 8.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,171.5 | 248.3 | 8.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.5 | 400.0 | 8.75× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 45,787.0 | 5,213.8 | 8.78× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,490.1 | 509.5 | 8.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,050.5 | 800.0 | 8.81× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 764.1 | 86.7 | 8.81× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,076.3 | 234.3 | 8.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,550.5 | 400.0 | 8.88× faster |
| Output reuse: std | 512 × 3, float64 | 32,591.5 | 3,670.3 | 8.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,089.5 | 1,698.5 | 8.88× faster |
| linspace: dtype=int64 | 8 samples | 7,105.1 | 790.0 | 8.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| unique with inverse indices | 512 elements, int64, reversed | 32,501.0 | 3,600.0 | 9.03× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,655.0 | 182.8 | 9.05× faster |
| isposinf | 3 elements | 1,700.5 | 187.8 | 9.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,775.5 | 3,060.1 | 9.08× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 796.1 | 87.5 | 9.10× faster |
| clip | 3 elements | 2,533.7 | 277.9 | 9.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,911.1 | 7,065.1 | 9.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,687.8 | 183.5 | 9.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,615.1 | 610.0 | 9.21× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,350.1 | 580.1 | 9.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| Array method: all | 3 elements | 1,326.6 | 143.4 | 9.25× faster |
| linspace: dtype=float64 | 8 samples | 6,230.1 | 670.0 | 9.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 600.5 | 9.33× faster |
| unique: return index | 8 elements | 5,890.1 | 630.0 | 9.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,542.8 | 1,554.7 | 9.35× faster |
| Arguments: var correction | 512 × 3, float64 | 29,355.5 | 3,130.1 | 9.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,556.0 | 271.0 | 9.43× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,766.3 | 395.8 | 9.52× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,650.5 | 3,200.0 | 9.58× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 69,661.1 | 7,210.1 | 9.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,190.1 | 640.0 | 9.67× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 291,907.9 | 30,123.7 | 9.69× faster |
| tile | 1,024 elements | 4,698.8 | 484.5 | 9.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,568.4 | 264.8 | 9.70× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,878.8 | 193.0 | 9.73× faster |
| cumprod | 3 elements | 1,961.2 | 200.2 | 9.80× faster |
| linspace: dtype=bool | 8 samples | 6,700.1 | 680.1 | 9.85× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 32,686.3 | 3,308.6 | 9.88× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 751.5 | 75.8 | 9.91× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 729.8 | 73.5 | 9.93× faster |
| Output reuse: var | 512 × 3, float64 | 31,393.5 | 3,144.6 | 9.98× faster |
| prod | 3 elements | 1,905.8 | 190.0 | 10.03× faster |
| Output reuse: round | 8 × 3, float64 | 1,303.0 | 129.3 | 10.08× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 34,290.6 | 3,400.1 | 10.09× faster |
| Output reuse: sum | 8 × 3, float64 | 2,477.3 | 245.5 | 10.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 3,034.8 | 298.5 | 10.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,924.7 | 287.5 | 10.17× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,552.5 | 248.8 | 10.26× faster |
| linspace: endpoint=False | 8 samples | 5,150.1 | 500.0 | 10.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,859.0 | 277.4 | 10.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,271.1 | 317.2 | 10.31× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 72,316.1 | 7,000.1 | 10.33× faster |
| Output reuse: prod | 8 × 3, float64 | 2,327.8 | 224.5 | 10.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,973.1 | 286.7 | 10.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,640.1 | 640.0 | 10.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,250.1 | 600.0 | 10.42× faster |
| std | 1,024 elements | 14,560.0 | 1,389.8 | 10.48× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,297.5 | 123.8 | 10.48× faster |
| Output reuse: amax | 8 × 3, float64 | 2,602.8 | 248.0 | 10.50× faster |
| var | 1,024 elements | 14,056.0 | 1,337.3 | 10.51× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,296.1 | 6,600.1 | 10.65× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,668.5 | 156.5 | 10.66× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,630.1 | 620.0 | 10.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,346.1 | 312.1 | 10.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,710.1 | 625.1 | 10.73× faster |
| Output reuse: all | 512 × 3, float64 | 9,019.6 | 839.5 | 10.74× faster |
| linspace: retstep=True | 8 samples | 5,825.1 | 540.0 | 10.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,810.1 | 260.0 | 10.81× faster |
| Output reuse: amin | 8 × 3, float64 | 2,663.5 | 245.0 | 10.87× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,588.8 | 237.5 | 10.90× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,115.3 | 1,660.0 | 10.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,213.5 | 1,382.8 | 11.00× faster |
| squared distance | 3 elements | 1,230.8 | 111.6 | 11.03× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,946.1 | 357.0 | 11.05× faster |
| 3D vector squared distance | pre-existing rows | 1,229.3 | 110.9 | 11.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,600.0 | 1,400.0 | 11.14× faster |
| 2D vector squared distance | pre-existing rows | 1,231.5 | 110.1 | 11.19× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,800.1 | 250.0 | 11.20× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,957.6 | 1,865.8 | 11.23× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 3,096.8 | 275.3 | 11.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,267.8 | 1,263.7 | 11.29× faster |
| determinant | 3 × 3 | 3,350.4 | 296.5 | 11.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,850.0 | 1,400.0 | 11.32× faster |
| linalg.det | 3 × 3 | 3,361.0 | 296.7 | 11.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,900.0 | 1,400.0 | 11.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,050.5 | 1,500.0 | 11.37× faster |
| integer remainder | 1,024 elements, int64 | 8,049.3 | 703.5 | 11.44× faster |
| Output reuse: prod | 512 × 3, float64 | 9,388.4 | 820.3 | 11.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,200.0 | 1,500.0 | 11.47× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,509.6 | 392.5 | 11.49× faster |
| Arguments: unique options | 512 elements | 36,335.6 | 3,150.0 | 11.54× faster |
| any | 3 elements | 2,870.0 | 247.3 | 11.61× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,078.9 | 693.9 | 11.64× faster |
| integer mod | 1,024 elements, int64 | 8,128.8 | 696.1 | 11.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,793.2 | 1,263.7 | 11.71× faster |
| mean | 1,024 elements | 4,423.8 | 377.5 | 11.72× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,736.5 | 230.8 | 11.86× faster |
| Output reuse: all | 8 × 3, float64 | 2,538.5 | 213.8 | 11.87× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,798.5 | 235.5 | 11.88× faster |
| amax | 3 elements | 1,752.7 | 146.8 | 11.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,900.5 | 1,400.0 | 12.07× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.5 | 500.0 | 12.10× faster |
| operator.floordiv | 1,024 elements | 8,084.5 | 667.7 | 12.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 499.9 | 12.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,786.0 | 5,060.1 | 12.21× faster |
| amin | 3 elements | 1,781.8 | 145.9 | 12.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,100.0 | 1,400.0 | 12.21× faster |
| Output reuse: any | 8 × 3, float64 | 2,600.0 | 212.5 | 12.24× faster |
| integer floor divide | 1,024 elements, int64 | 8,141.5 | 665.0 | 12.24× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,300.1 | 430.0 | 12.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,260.2 | 670.0 | 12.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,366.0 | 5,040.1 | 12.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,261.9 | 1,150.8 | 12.39× faster |
| 2D vector distance | pre-existing rows | 2,175.6 | 174.8 | 12.45× faster |
| Output reuse: take | 8 × 3, float64 | 2,066.3 | 165.8 | 12.46× faster |
| 3D vector distance | pre-existing rows | 2,204.7 | 176.8 | 12.47× faster |
| distance | 3 elements | 2,221.1 | 178.1 | 12.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,249.1 | 1,136.4 | 12.54× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,193.2 | 251.6 | 12.69× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,950.1 | 390.0 | 12.69× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,751.7 | 768.3 | 12.69× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,070.6 | 2,820.1 | 12.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 550.0 | 12.91× faster |
| isclose | 1,024 elements | 22,349.4 | 1,727.0 | 12.94× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 58,885.9 | 4,540.1 | 12.97× faster |
| random.seed | seed value | 1,627.8 | 125.3 | 12.99× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,920.6 | 1,595.5 | 13.11× faster |
| linalg.norm | 3 elements | 1,639.2 | 124.3 | 13.19× faster |
| sum | 3 elements | 1,899.7 | 143.9 | 13.20× faster |
| 3D vector length (norm) | pre-existing rows | 1,645.6 | 124.2 | 13.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,641.0 | 4,790.1 | 13.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 4,372.3 | 328.0 | 13.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,317.3 | 322.5 | 13.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,701.0 | 500.0 | 13.40× faster |
| Output reuse: clip | 8 × 3, float64 | 2,591.3 | 193.3 | 13.41× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,720.3 | 128.3 | 13.41× faster |
| unravel index | 1,024 elements | 15,569.7 | 1,160.5 | 13.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 32,200.0 | 2,400.0 | 13.42× faster |
| any | 1,024 elements | 3,396.1 | 251.5 | 13.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,501.0 | 2,100.0 | 13.57× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,626.1 | 4,760.1 | 13.58× faster |
| 2D vector length (norm) | pre-existing rows | 1,687.9 | 124.2 | 13.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,591.0 | 4,450.1 | 13.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,700.5 | 2,100.0 | 13.67× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,393.1 | 247.8 | 13.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,866.0 | 4,570.1 | 13.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,386.0 | 4,590.1 | 14.03× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 3,361.1 | 237.3 | 14.16× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,650.5 | 2,300.0 | 14.20× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,770.1 | 262.5 | 14.36× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,787.3 | 257.5 | 14.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,551.3 | 240.5 | 14.77× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 3,305.8 | 222.0 | 14.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,100.0 | 1,000.0 | 15.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,100.0 | 1,000.0 | 15.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,150.0 | 1,000.0 | 15.15× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 12,016.4 | 792.0 | 15.17× faster |
| allclose | 1,024 elements | 26,990.9 | 1,777.3 | 15.19× faster |
| Output reuse: any | 512 × 3, float64 | 8,295.1 | 546.0 | 15.19× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,800.0 | 250.0 | 15.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,200.5 | 1,000.0 | 15.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,732.5 | 244.5 | 15.27× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,371.3 | 154.8 | 15.32× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,658.3 | 238.8 | 15.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 24,275.4 | 1,580.0 | 15.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,834.0 | 246.1 | 15.58× faster |
| mean | 3 elements | 3,764.3 | 241.5 | 15.59× faster |
| normalize | 3 elements | 2,493.6 | 158.9 | 15.69× faster |
| argwhere | 3 elements | 3,148.0 | 199.6 | 15.77× faster |
| nansum | 1,024 elements, finite/NaN | 9,544.2 | 602.0 | 15.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,250.0 | 1,000.0 | 16.25× faster |
| 2D vector normalization | pre-existing rows | 2,562.1 | 157.0 | 16.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,350.0 | 1,000.0 | 16.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,350.0 | 1,000.0 | 16.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,896.5 | 237.5 | 16.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,550.5 | 1,000.0 | 16.55× faster |
| 3D vector normalization | pre-existing rows | 2,625.1 | 158.3 | 16.58× faster |
| all | 3 elements | 2,501.7 | 149.8 | 16.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 400.0 | 16.75× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 18,301.5 | 1,092.3 | 16.76× faster |
| linspace: array endpoints, axis=1 | 512 samples | 31,485.5 | 1,870.0 | 16.84× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,435.1 | 260.0 | 17.06× faster |
| tile | 3 elements | 4,045.1 | 235.3 | 17.19× faster |
| linspace | 3 elements | 5,628.0 | 321.2 | 17.52× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,750.5 | 1,400.0 | 17.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 1,400.0 | 18.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,610.4 | 1,460.0 | 18.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 27,350.0 | 1,500.0 | 18.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,960.3 | 2,010.3 | 18.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 29,745.5 | 1,610.1 | 18.47× faster |
| sum | 16,384 values, packed bool | 10,426.9 | 559.3 | 18.64× faster |
| roll | 1,024 elements | 10,953.4 | 582.0 | 18.82× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,070.3 | 322.3 | 18.83× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 229,572.4 | 12,132.4 | 18.92× faster |
| nanmax | 3 elements, finite/NaN | 3,395.8 | 178.5 | 19.02× faster |
| Array protocol: contains | 3 int64 elements | 1,944.0 | 101.5 | 19.15× faster |
| nanmin | 3 elements, finite/NaN | 3,504.1 | 182.8 | 19.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,955.4 | 1,440.0 | 19.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,600.0 | 700.0 | 19.43× faster |
| random.randint | 3 elements | 7,440.6 | 381.3 | 19.51× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,161.8 | 162.0 | 19.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 358,710.7 | 18,355.3 | 19.54× faster |
| unique: axis=0, return counts | 512 × 2 | 249,789.0 | 12,455.2 | 20.05× faster |
| in-place mod | 1,024 elements | 8,050.5 | 400.0 | 20.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,200.0 | 700.0 | 20.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,250.0 | 700.0 | 20.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,301.0 | 700.0 | 20.43× faster |
| sum | 128 values, packed bool | 2,973.3 | 144.5 | 20.58× faster |
| unique: axis=0, return index | 512 × 2 | 261,829.2 | 12,615.2 | 20.76× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 283,309.5 | 13,465.2 | 21.04× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,224.4 | 294.3 | 21.15× faster |
| unique | 1,024 elements | 12,930.2 | 610.5 | 21.18× faster |
| Output reuse: mean | 8 × 3, float64 | 5,266.1 | 242.3 | 21.73× faster |
| linspace: array endpoints, axis=1 | 8 samples | 22,785.3 | 1,030.0 | 22.12× faster |
| roll | 3 elements | 10,499.2 | 466.3 | 22.52× faster |
| Output reuse: std | 8 × 3, float64 | 12,740.0 | 565.8 | 22.52× faster |
| Arguments: unique equal nan | 8 elements | 11,864.2 | 523.8 | 22.65× faster |
| Output reuse: var | 8 × 3, float64 | 12,030.9 | 523.8 | 22.97× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,661.1 | 2,790.1 | 23.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,151.1 | 2,750.1 | 23.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 63,251.0 | 2,640.1 | 23.96× faster |
| mean method: out | 512 × 4 × 3, float64 | 63,486.0 | 2,630.1 | 24.14× faster |
| Arguments: var ddof | 8 × 3, float64 | 13,289.5 | 549.5 | 24.18× faster |
| unique: return counts | 8 elements | 12,130.2 | 500.1 | 24.26× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 35,036.3 | 1,428.3 | 24.53× faster |
| allclose | 16 × 16, strided float64, broadcast column | 29,012.2 | 1,158.8 | 25.04× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,900.9 | 2,340.0 | 25.17× faster |
| Arguments: var correction | 8 × 3, float64 | 12,893.7 | 506.3 | 25.47× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 17,850.5 | 700.0 | 25.50× faster |
| Arguments: std correction | 8 × 3, float64 | 12,568.5 | 491.5 | 25.57× faster |
| Arguments: unique options | 8 elements | 23,212.4 | 896.8 | 25.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,803.7 | 491.0 | 26.08× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 7,470.4 | 281.3 | 26.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,212.9 | 454.5 | 26.87× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,230.3 | 820.0 | 27.11× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,762.7 | 503.0 | 27.36× faster |
| unique with inverse indices | 8 elements, int64, reversed | 16,650.0 | 600.0 | 27.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 19,500.0 | 700.0 | 27.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 7,004.6 | 247.0 | 28.36× faster |
| isclose | 16 × 16, strided float64, broadcast column | 25,446.9 | 891.3 | 28.55× faster |
| nansum | 3 elements, finite/NaN | 5,571.8 | 194.0 | 28.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,300.9 | 2,050.1 | 29.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,566.0 | 2,000.1 | 29.78× faster |
| unique | 3 elements | 9,100.0 | 301.5 | 30.18× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,711.0 | 1,950.1 | 31.65× faster |
| isclose | 16 × 16, strided int64, broadcast column | 26,943.7 | 845.3 | 31.87× faster |
| unique with inverse indices | 8 elements, float64, reversed | 19,950.0 | 600.0 | 33.25× faster |
| isclose | 3 elements | 17,491.5 | 515.5 | 33.93× faster |
| unique: return counts | 512 elements | 15,620.2 | 450.0 | 34.71× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 239,334.8 | 5,418.1 | 44.17× faster |
| std | 3 elements | 12,467.5 | 242.3 | 51.45× faster |
| allclose | 3 elements | 21,737.3 | 391.8 | 55.48× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 58,413.9 | 964.5 | 60.56× faster |
| var | 3 elements | 11,662.4 | 187.8 | 62.10× faster |
| unique: axis=0, return index | 8 × 2 | 46,770.7 | 730.0 | 64.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 66,771.0 | 960.0 | 69.55× faster |
| unique: axis=0, return counts | 8 × 2 | 54,615.8 | 735.0 | 74.31× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,960.2 | 247.2 | 125.24× faster |
| 3D vector cross product | pre-existing rows | 21,968.4 | 164.1 | 133.87× faster |
| cross | 3 elements | 22,553.4 | 164.1 | 137.44× faster |
| Array protocol: repr | 3 int64 elements | 36,234.6 | 169.9 | 213.27× faster |
| coplanar | 4 points | 30,829.7 | 75.2 | 409.97× faster |
| coplanar | 1,024 points | 1,400,625.3 | 1,906.5 | 734.66× faster |
| get vector math | Python setting | — | 85.5 | — |
| set vector math | Python setting | — | 91.3 | — |
| vector math | Python setting | — | 1,997.2 | — |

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
