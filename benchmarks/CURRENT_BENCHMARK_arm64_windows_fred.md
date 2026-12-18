# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-17 20:46 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2265/2291**
Output reuse at or above 2.0× NumPy: **189/272**
Median nvarray vs NumPy: **3.08× faster** · Average nvarray vs NumPy: **4.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,325.8 | 10,618.5 | 1.99× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,490.2 | 10,172.2 | 1.85× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,276.5 | 9,552.3 | 1.81× slower |
| isclose **NumPy wins** | 128 × 128, strided int64, broadcast column | 51,615.0 | 82,447.2 | 1.60× slower |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,845.7 | 13,420.2 | 1.24× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,755.7 | 4,643.7 | 1.24× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,192.1 | 10,031.1 | 1.22× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,508.8 | 6,054.2 | 1.10× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,758.8 | 4,105.6 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 76.8 | 81.8 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,796.5 | 7,067.2 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.8 | 1.04× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,728.3 | 9,036.8 | 1.04× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,894.7 | 6,058.1 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,784.8 | 10,034.8 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 4,741.0 | 4,843.5 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,729.3 | 6,836.5 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 6,600.0 | 6,699.9 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 6,849.0 | 6,939.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,858.5 | 6,940.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.0 | 51.2 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,131.7 | 7,149.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.0 | 51.1 | 1.00× slower |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| arccos | 1,024 elements | 4,387.0 | 4,352.0 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,141.0 | 10,047.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,133.7 | 6,073.0 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,445.7 | 4,400.5 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,032.5 | 6,958.5 | 1.01× faster |
| sinh | 1,024 elements | 4,937.5 | 4,885.2 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,155.3 | 5,100.0 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,480.0 | 4,427.2 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,327.7 | 4,256.7 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,197.2 | 3,127.5 | 1.02× faster |
| log1p | 1,024 elements | 4,872.5 | 4,765.7 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.1 | 8,900.1 | 1.02× faster |
| arctan2 | 1,024 elements | 8,689.2 | 8,497.0 | 1.02× faster |
| log | 1,024 elements | 3,174.5 | 3,101.3 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,300.1 | 8,099.9 | 1.02× faster |
| arcsin | 1,024 elements | 4,249.8 | 4,144.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,100.0 | 1.03× faster |
| arctan | 1,024 elements | 3,614.5 | 3,517.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 199.3 | 193.9 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,899.9 | 6,700.1 | 1.03× faster |
| log2 | 1,024 elements | 3,151.0 | 3,057.7 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.1 | 9,000.1 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,462.5 | 5,281.3 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,540.0 | 4,371.5 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,422.0 | 10,993.0 | 1.04× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,418.6 | 5,214.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,148.5 | 3,986.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,501.0 | 4,312.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 9,150.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,450.0 | 9,000.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,045.5 | 2,896.2 | 1.05× faster |
| exp | 1,024 elements | 2,331.8 | 2,212.2 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,543.9 | 13,721.2 | 1.06× faster |
| sin | 1,024 elements | 4,135.9 | 3,900.5 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,270.0 | 2,133.5 | 1.06× faster |
| tan | 1,024 elements | 3,730.2 | 3,505.1 | 1.06× faster |
| Array method: tolist | 3 elements | 104.3 | 97.7 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,599.9 | 8,050.0 | 1.07× faster |
| sin out | 512 elements | 2,760.0 | 2,570.0 | 1.07× faster |
| cos | 1,024 elements | 2,875.8 | 2,650.6 | 1.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,800.1 | 1.09× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 712.7 | 652.3 | 1.09× faster |
| Array method: tobytes | 3 elements | 84.6 | 77.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,249.8 | 44,627.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,106.3 | 48,723.2 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 94.5 | 83.5 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 96.0 | 84.0 | 1.14× faster |
| Array method: transpose | 3 elements | 179.3 | 156.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,511.5 | 9,981.2 | 1.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,399.9 | 7,200.1 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,406.8 | 1,203.6 | 1.17× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 470.2 | 401.8 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.2 | 136.3 | 1.18× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,894.3 | 4,979.2 | 1.18× faster |
| Array method: transpose | 1,024 elements | 174.2 | 147.0 | 1.19× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,525.0 | 7,183.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 214.2 | 179.9 | 1.19× faster |
| Array method: reshape | 1,024 elements | 154.6 | 129.5 | 1.19× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.0 | 99.8 | 1.20× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,646.4 | 7,134.1 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,039.5 | 4,072.3 | 1.24× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 383.5 | 309.0 | 1.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 399.9 | 1.25× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 389.5 | 308.8 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 362.0 | 286.5 | 1.26× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,503.2 | 6,688.0 | 1.27× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,513.3 | 6,687.8 | 1.27× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 391.5 | 307.0 | 1.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,899.9 | 1.29× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,364.2 | 19,555.9 | 1.30× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,688.3 | 2,061.8 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.1 | 6,800.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,943.5 | 4,534.7 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 104.5 | 79.7 | 1.31× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 314.5 | 239.5 | 1.31× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,775.5 | 2,869.4 | 1.32× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,116.2 | 39,560.3 | 1.32× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 319.0 | 242.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,985.0 | 4,528.3 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,364.0 | 38,797.5 | 1.32× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,388.2 | 1,047.5 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,060.7 | 19,655.5 | 1.33× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,978.5 | 39,905.5 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.1 | 6,850.0 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,951.3 | 35,268.5 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 799.9 | 600.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 154.4 | 115.6 | 1.34× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 890.5 | 661.5 | 1.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,300.0 | 6,900.1 | 1.35× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 891.3 | 661.0 | 1.35× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,012.3 | 3,712.5 | 1.35× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 309.8 | 228.5 | 1.36× faster |
| Array method: ravel | 3 elements | 108.2 | 79.6 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 739.2 | 543.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 108.0 | 79.2 | 1.36× faster |
| float64 | scalar 1,024 | 107.7 | 78.5 | 1.37× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 289.5 | 211.0 | 1.37× faster |
| float64 | scalar 3 | 108.2 | 78.5 | 1.38× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 321.5 | 232.5 | 1.38× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,387.1 | 6,058.7 | 1.38× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,390.5 | 147,500.0 | 1.39× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 267.5 | 190.0 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 7,899.9 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,593.6 | 1,118.7 | 1.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.7 | 203.5 | 1.44× faster |
| iterable | 3 elements | 109.2 | 75.5 | 1.45× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 286.0 | 197.7 | 1.45× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.5 | 185.8 | 1.45× faster |
| negative | 1,024 elements | 445.3 | 305.8 | 1.46× faster |
| iterable | 1,024 elements | 109.0 | 74.7 | 1.46× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 7,900.1 | 1.47× faster |
| zeros | 1,024 elements | 244.3 | 166.2 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 332.7 | 225.5 | 1.48× faster |
| squared length | 128 values, packed bool | 207.8 | 140.7 | 1.48× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 253.0 | 170.5 | 1.48× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,033.8 | 11,374.7 | 1.50× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 332.0 | 221.5 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 8,000.1 | 1.52× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,296.7 | 5,457.5 | 1.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 8,100.1 | 1.53× faster |
| nvarray | 1,024 elements | 244.0 | 157.9 | 1.55× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,999.2 | 3,209.0 | 1.56× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,971.5 | 10,179.0 | 1.57× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,304.2 | 5,279.6 | 1.57× faster |
| interp.periodic | 1,024 elements | 26,030.5 | 16,528.8 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,778.5 | 1,111.5 | 1.60× faster |
| integer add | 1,024 elements, int64 | 510.4 | 318.1 | 1.60× faster |
| sin out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| nvarray | 3 elements | 134.8 | 83.3 | 1.62× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 305.0 | 188.2 | 1.62× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 404.7 | 248.5 | 1.63× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 550.0 | 1.64× faster |
| sqrt | 1,024 elements | 636.3 | 388.5 | 1.64× faster |
| frombuffer.writable | 3 elements | 170.0 | 103.7 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,960.5 | 1,188.3 | 1.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,958.6 | 1,186.7 | 1.65× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 331.0 | 200.3 | 1.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,966.8 | 1,186.7 | 1.66× faster |
| empty | 3 elements | 134.8 | 81.2 | 1.66× faster |
| zeros | 3 elements | 134.8 | 81.2 | 1.66× faster |
| integer operator.add | 1,024 elements, int64 | 504.1 | 303.6 | 1.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,971.9 | 1,186.7 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| absolute | 1,024 elements | 441.7 | 265.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 173.0 | 103.7 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 281.0 | 168.0 | 1.67× faster |
| abs | 1,024 elements | 443.7 | 265.1 | 1.67× faster |
| sqrt out | 512 elements | 470.0 | 280.0 | 1.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,988.7 | 1,183.2 | 1.68× faster |
| sinh | 3 elements | 292.7 | 173.8 | 1.68× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 287.5 | 170.2 | 1.69× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 407.0 | 240.2 | 1.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 8,399.9 | 1.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 8,750.0 | 1.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 8,300.1 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,027.3 | 1,184.4 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,667.7 | 2,136.5 | 1.72× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 212.8 | 123.5 | 1.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 681.3 | 395.3 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 265.9 | 154.2 | 1.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 8,750.0 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.7 | 179.5 | 1.73× faster |
| arcsinh | 3 elements | 297.2 | 171.5 | 1.73× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 329.7 | 190.2 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,384.4 | 1,371.9 | 1.74× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,797.7 | 2,182.5 | 1.74× faster |
| arcsin | 3 elements | 284.0 | 162.8 | 1.74× faster |
| frombuffer | 1,024 elements | 173.7 | 98.8 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 952.3 | 541.4 | 1.76× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 871.5 | 495.2 | 1.76× faster |
| frombuffer | 3 elements | 173.5 | 98.5 | 1.76× faster |
| arctan | 3 elements | 290.0 | 164.5 | 1.76× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,250.0 | 5,240.2 | 1.77× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 524.3 | 297.0 | 1.77× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,780.5 | 5,533.2 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 719.5 | 406.3 | 1.77× faster |
| expm1 | 3 elements | 286.8 | 161.5 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 534.4 | 300.0 | 1.78× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,079.8 | 1,726.8 | 1.78× faster |
| size | 1,024 elements | 184.5 | 103.3 | 1.79× faster |
| size | 3 elements | 184.2 | 103.0 | 1.79× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 380.0 | 1.79× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 407.5 | 227.5 | 1.79× faster |
| log1p | 3 elements | 292.2 | 163.0 | 1.79× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,580.0 | 880.0 | 1.80× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 358.0 | 199.3 | 1.80× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,278.2 | 4,601.0 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.1 | 7,500.1 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 7,600.1 | 1.80× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 258.2 | 143.2 | 1.80× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,984.1 | 3,312.2 | 1.81× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.0 | 178.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 722.7 | 399.2 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,094.9 | 1,157.0 | 1.81× faster |
| empty | 1,024 elements | 159.2 | 87.9 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.4 | 436.7 | 1.81× faster |
| exp | 3 elements | 280.5 | 154.5 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,104.3 | 1,159.0 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,098.0 | 1,154.7 | 1.82× faster |
| log2 | 3 elements | 283.3 | 155.0 | 1.83× faster |
| arctan2 | 3 elements | 288.9 | 158.0 | 1.83× faster |
| ones | 1,024 elements | 761.8 | 416.0 | 1.83× faster |
| log | 3 elements | 281.0 | 153.3 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,118.0 | 1,154.7 | 1.83× faster |
| log10 | 3 elements | 290.7 | 157.5 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,357.7 | 734.0 | 1.85× faster |
| add | 1,024 elements | 508.7 | 274.9 | 1.85× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 408.2 | 220.5 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 775.4 | 418.7 | 1.85× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,640.0 | 4,664.4 | 1.85× faster |
| integer remainder | 3 elements, int64 | 269.2 | 145.1 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 556.6 | 299.6 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 720.3 | 387.5 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 298.0 | 160.3 | 1.86× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,235.5 | 162,177.7 | 1.86× faster |
| subtract | 1,024 elements | 510.0 | 273.5 | 1.86× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,313.0 | 7,664.0 | 1.87× faster |
| multiply | 1,024 elements | 513.1 | 274.4 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 408.0 | 218.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,930.1 | 1,031.2 | 1.87× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,266.0 | 4,943.3 | 1.87× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,455.7 | 6,641.1 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 303.0 | 161.3 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 793.7 | 422.3 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 683.6 | 363.3 | 1.88× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 852.5 | 452.7 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 796.1 | 422.7 | 1.88× faster |
| Array method: prod | 1,024 elements | 1,737.2 | 922.3 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,983.6 | 1,051.2 | 1.89× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,395.0 | 739.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 406.3 | 215.0 | 1.89× faster |
| Column-major output: square | 16 × 8, float64, transposed | 352.5 | 186.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.8 | 507.8 | 1.89× faster |
| arccos | 3 elements | 251.7 | 133.1 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 795.3 | 420.3 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,927.3 | 1,018.4 | 1.89× faster |
| integer mod | 3 elements, int64 | 273.3 | 144.4 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 304.2 | 160.3 | 1.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 692.6 | 364.8 | 1.90× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 380.2 | 199.8 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 539.0 | 282.0 | 1.91× faster |
| 2D vector component-wise division | pre-existing rows | 279.0 | 145.9 | 1.91× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,226.8 | 1,164.0 | 1.91× faster |
| Array method: max | 3 elements | 424.6 | 221.7 | 1.92× faster |
| Column-major output: add | 16 × 8, float64, transposed | 381.2 | 199.0 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 675.3 | 352.5 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,922.9 | 2,047.5 | 1.92× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 417.3 | 217.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 754.7 | 392.2 | 1.92× faster |
| square | 3 elements | 282.0 | 146.5 | 1.92× faster |
| isscalar | 1,024 elements | 441.5 | 229.2 | 1.93× faster |
| copysign | 1,024 elements | 759.7 | 394.3 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,399.9 | 1.93× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 383.0 | 198.5 | 1.93× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 328.0 | 169.7 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 965.7 | 499.5 | 1.93× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 305.5 | 158.0 | 1.93× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 282.7 | 146.2 | 1.93× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 769.1 | 397.7 | 1.93× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 331.0 | 171.0 | 1.94× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 331.8 | 171.0 | 1.94× faster |
| divmod | 1,024 elements | 7,913.0 | 4,076.6 | 1.94× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 10,300.0 | 1.94× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 968.3 | 498.5 | 1.94× faster |
| Array method: flatten | 3 elements | 173.8 | 89.4 | 1.94× faster |
| isinf | 1,024 elements | 465.0 | 239.0 | 1.95× faster |
| isscalar | 3 elements | 442.0 | 226.7 | 1.95× faster |
| tan | 3 elements | 248.8 | 127.5 | 1.95× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 10,400.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,988.7 | 1,018.4 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.2 | 405.5 | 1.95× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 750.2 | 383.5 | 1.96× faster |
| sin | 3 elements | 251.9 | 128.7 | 1.96× faster |
| cos | 3 elements | 246.2 | 125.6 | 1.96× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 755.0 | 384.3 | 1.96× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 754.8 | 384.0 | 1.97× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 275.0 | 139.8 | 1.97× faster |
| Array method: copy | 3 elements | 173.6 | 88.2 | 1.97× faster |
| integer operator.power | 3 elements, int64 | 282.4 | 143.4 | 1.97× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,288.3 | 1,161.3 | 1.97× faster |
| true divide | 1,024 elements | 502.7 | 255.1 | 1.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,243.4 | 1,138.3 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 986.5 | 500.5 | 1.97× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 756.0 | 383.3 | 1.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,245.3 | 1,137.9 | 1.97× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,247.7 | 1,139.1 | 1.97× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,696.2 | 4,405.4 | 1.97× faster |
| divide | 1,024 elements | 508.3 | 257.1 | 1.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 728.1 | 368.0 | 1.98× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,252.7 | 1,138.3 | 1.98× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 759.0 | 382.8 | 1.98× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 761.0 | 383.3 | 1.99× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,260.9 | 1,138.3 | 1.99× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,579.2 | 794.8 | 1.99× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.5 | 140.5 | 1.99× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 790.2 | 396.9 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 837.5 | 420.3 | 1.99× faster |
| isnan | 1,024 elements | 470.8 | 236.0 | 1.99× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,678.7 | 4,345.2 | 2.00× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 376.0 | 188.2 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 799.9 | 400.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 799.9 | 400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| ndim | 1,024 elements | 156.0 | 78.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 449.9 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 758.6 | 378.1 | 2.01× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,011.3 | 1,002.3 | 2.01× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 346.2 | 172.5 | 2.01× faster |
| ndim | 3 elements | 157.2 | 78.3 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 842.6 | 419.5 | 2.01× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 843.0 | 419.5 | 2.01× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 842.2 | 418.8 | 2.01× faster |
| full | 1,024 elements | 730.0 | 363.0 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 730.1 | 362.5 | 2.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,403.9 | 1,193.4 | 2.01× faster |
| Array method: copy | 1,024 elements | 351.5 | 174.4 | 2.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,399.2 | 1,186.3 | 2.02× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,702.0 | 4,297.3 | 2.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,396.5 | 1,183.2 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,184.4 | 2.03× faster |
| Array method: flatten | 1,024 elements | 357.8 | 176.4 | 2.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,403.9 | 1,184.0 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 713.7 | 351.2 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,284.8 | 1,122.7 | 2.04× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 383.8 | 188.5 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,764.5 | 1,352.7 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| minimum | 1,024 elements | 511.0 | 249.6 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,771.9 | 1,352.3 | 2.05× faster |
| isinf | 3 elements | 287.2 | 140.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,427.0 | 1,182.8 | 2.05× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 356.7 | 173.8 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 733.2 | 357.0 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 725.8 | 353.1 | 2.06× faster |
| signbit | 3 elements | 282.7 | 137.5 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 716.4 | 348.4 | 2.06× faster |
| right shift | 1,024 elements | 545.3 | 264.1 | 2.06× faster |
| empty like | 3 elements | 228.2 | 110.5 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 256.5 | 123.8 | 2.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 226.5 | 109.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 360.2 | 173.4 | 2.08× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 844.5 | 406.3 | 2.08× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,237.7 | 3,962.2 | 2.08× faster |
| square | 1,024 elements | 480.5 | 231.0 | 2.08× faster |
| Array method: astype | 3 elements | 245.1 | 117.8 | 2.08× faster |
| maximum | 1,024 elements | 513.8 | 246.9 | 2.08× faster |
| Output reuse: invert | 512 × 3, int64 | 425.8 | 204.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,800.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,071.5 | 993.7 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.1 | 4,699.9 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 705.1 | 337.9 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 5,099.9 | 2.09× faster |
| Column-major output: add | 16 × 8, int64, transposed | 377.2 | 180.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 694.9 | 332.0 | 2.09× faster |
| isfinite | 3 elements | 280.5 | 134.0 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 753.1 | 359.4 | 2.10× faster |
| operator.divmod | 3 elements | 591.0 | 281.9 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,150.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 703.5 | 335.2 | 2.10× faster |
| Output reuse: copysign | 512 × 3, float64 | 946.0 | 450.7 | 2.10× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 365,083.7 | 173,843.5 | 2.10× faster |
| isnan | 3 elements | 288.8 | 137.3 | 2.10× faster |
| array | 3 elements | 237.1 | 112.7 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 759.0 | 360.5 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 843.0 | 399.2 | 2.11× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 351.8 | 166.5 | 2.11× faster |
| logical and | 3 elements | 278.2 | 131.4 | 2.12× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,041.0 | 963.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 744.9 | 351.6 | 2.12× faster |
| nanmin | 1,024 elements, finite/NaN | 1,927.3 | 909.0 | 2.12× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 573.0 | 270.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,800.0 | 2.12× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,137.0 | 26,865.8 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,006.6 | 943.0 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,774.7 | 6,000.0 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 723.8 | 339.8 | 2.13× faster |
| Output reuse: floor divide | 8 × 3, float64 | 586.5 | 275.3 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,500.0 | 2.13× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,050.0 | 2.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,776.7 | 7,393.0 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,798.5 | 7,402.0 | 2.13× faster |
| nanmax | 1,024 elements, finite/NaN | 1,937.5 | 907.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,099.9 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 366.4 | 171.1 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 772.7 | 360.2 | 2.15× faster |
| operator.floordiv | 3 elements | 283.4 | 132.1 | 2.15× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,904.0 | 7,412.2 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,486.7 | 1,158.6 | 2.15× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,785.5 | 7,818.8 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 365.0 | 170.0 | 2.15× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 277.0 | 129.0 | 2.15× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,927.7 | 7,416.3 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.0 | 4,400.0 | 2.15× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,534.5 | 5,835.7 | 2.15× faster |
| degrees | 3 elements | 241.4 | 112.3 | 2.15× faster |
| where(condition): 1d | 8 elements | 280.0 | 130.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| hypot | 3 elements | 268.8 | 124.8 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 731.3 | 339.5 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,221.1 | 1,030.5 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 368.8 | 171.1 | 2.16× faster |
| Output reuse: radians | 8 × 3, float64 | 228.2 | 105.8 | 2.16× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 559.0 | 259.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 712.5 | 330.1 | 2.16× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 440.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 713.7 | 330.5 | 2.16× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 860.0 | 2.16× faster |
| fromiter | 3 elements | 399.7 | 184.8 | 2.16× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,442.1 | 3,896.8 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,505.9 | 1,155.5 | 2.17× faster |
| rint | 3 elements | 271.3 | 125.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 713.7 | 328.5 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,510.9 | 1,154.7 | 2.17× faster |
| left shift | 1,024 elements | 531.4 | 244.2 | 2.18× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 393.2 | 180.5 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,514.1 | 1,153.9 | 2.18× faster |
| isfinite | 1,024 elements | 461.5 | 211.8 | 2.18× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 355.3 | 163.0 | 2.18× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 354.8 | 162.7 | 2.18× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 379.5 | 174.0 | 2.18× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 370.7 | 169.8 | 2.18× faster |
| full like | 1,024 elements | 886.8 | 406.2 | 2.18× faster |
| integer divmod | 3 elements, int64 | 582.5 | 266.7 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 754.7 | 345.3 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,519.5 | 1,152.3 | 2.19× faster |
| pow | 3 elements | 286.0 | 130.8 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,453.5 | 1,121.9 | 2.19× faster |
| Arguments: interp period | 512 elements | 11,045.0 | 5,050.0 | 2.19× faster |
| radians | 3 elements | 241.1 | 110.2 | 2.19× faster |
| deg2rad | 3 elements | 241.6 | 110.4 | 2.19× faster |
| fmax | 1,024 elements | 572.0 | 261.2 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,049.9 | 2.19× faster |
| rad2deg | 3 elements | 249.8 | 114.0 | 2.19× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 354.0 | 161.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 721.1 | 328.9 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 958.3 | 435.8 | 2.20× faster |
| signbit | 1,024 elements | 457.5 | 208.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 358.2 | 162.8 | 2.20× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 362.0 | 164.3 | 2.20× faster |
| fmin | 1,024 elements | 574.5 | 260.7 | 2.20× faster |
| operator.right shift | 1,024 elements | 559.1 | 253.6 | 2.20× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 375.5 | 170.2 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 580.0 | 2.21× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 372.8 | 168.7 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,164.1 | 979.3 | 2.21× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.0 | 178.7 | 2.21× faster |
| Column-major output: less | 16 × 8, float64, transposed | 373.0 | 168.7 | 2.21× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.5 | 139.5 | 2.21× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 381.0 | 172.2 | 2.21× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,375.6 | 2,427.2 | 2.21× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 355.8 | 160.5 | 2.22× faster |
| result type | 1,024 elements | 151.9 | 68.5 | 2.22× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 269.5 | 121.5 | 2.22× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,181.0 | 6,839.2 | 2.22× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 359.7 | 162.0 | 2.22× faster |
| linspace: dtype=float64 | 512 samples | 3,465.0 | 1,560.0 | 2.22× faster |
| result type | 3 elements | 152.0 | 68.4 | 2.22× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 372.8 | 167.7 | 2.22× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 374.7 | 168.5 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 727.3 | 327.0 | 2.22× faster |
| integer negative | 3 elements, int64 | 242.0 | 108.8 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,240.2 | 1,006.3 | 2.23× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,406.0 | 3,768.2 | 2.23× faster |
| power | 3 elements | 291.6 | 130.7 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.9 | 1,141.0 | 2.23× faster |
| bitwise not | 3 elements | 244.2 | 109.3 | 2.23× faster |
| invert | 3 elements | 244.2 | 109.3 | 2.23× faster |
| concatenate | 3 elements | 453.2 | 202.5 | 2.24× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 378.7 | 169.2 | 2.24× faster |
| bitwise invert | 3 elements | 245.2 | 109.5 | 2.24× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 384.0 | 171.2 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 502.5 | 223.7 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,552.3 | 1,135.9 | 2.25× faster |
| shape | 1,024 elements | 175.3 | 78.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 779.3 | 346.1 | 2.25× faster |
| copysign | 3 elements | 304.7 | 135.3 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 596.9 | 264.8 | 2.25× faster |
| around.decimals | 3 elements | 1,558.7 | 690.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 740.2 | 327.3 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,569.9 | 1,135.9 | 2.26× faster |
| shape | 3 elements | 176.5 | 78.0 | 2.26× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 348.2 | 153.8 | 2.26× faster |
| operator.left shift | 1,024 elements | 531.0 | 234.4 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 344.0 | 151.7 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,577.0 | 1,135.9 | 2.27× faster |
| Arguments: fromiter count | 8 Python integers | 494.2 | 217.8 | 2.27× faster |
| bitwise xor | 1,024 elements | 483.8 | 213.2 | 2.27× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 404.0 | 178.0 | 2.27× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 350.5 | 154.3 | 2.27× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,956.2 | 4,817.8 | 2.27× faster |
| ones like | 1,024 elements | 1,014.3 | 446.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,583.6 | 1,135.9 | 2.27× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,237.5 | 2,738.5 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 728.9 | 319.9 | 2.28× faster |
| Output reuse: fmax | 512 × 3, float64 | 811.8 | 356.0 | 2.28× faster |
| reshape | 1,024 elements | 472.5 | 207.2 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 716.4 | 314.1 | 2.28× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,518.3 | 1,103.9 | 2.28× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,014.2 | 444.5 | 2.28× faster |
| Output reuse: fmin | 512 × 3, float64 | 806.5 | 353.3 | 2.28× faster |
| transpose | 1 × 3 | 290.5 | 127.2 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 721.9 | 316.0 | 2.28× faster |
| fmin.different | 1,024 elements | 545.0 | 238.3 | 2.29× faster |
| minimum | 3 elements | 270.9 | 118.4 | 2.29× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,809.0 | 1,664.5 | 2.29× faster |
| Array method: min | 1,024 elements | 530.5 | 231.6 | 2.29× faster |
| trunc | 3 elements | 282.5 | 123.3 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 538.5 | 235.0 | 2.29× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 205.0 | 2.29× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,040.7 | 1,326.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 719.5 | 313.7 | 2.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 375.0 | 163.3 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,265.2 | 985.9 | 2.30× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,492.4 | 2,382.9 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 743.8 | 322.7 | 2.30× faster |
| round.decimals | 3 elements | 1,536.3 | 666.3 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,463.0 | 633.5 | 2.31× faster |
| integer negative | 1,024 elements, int64 | 439.4 | 190.2 | 2.31× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| transpose | 16 × 64 | 294.5 | 127.3 | 2.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 762.9 | 329.7 | 2.31× faster |
| bitwise or | 1,024 elements | 494.3 | 213.6 | 2.31× faster |
| integer maximum | 3 elements, int64 | 264.8 | 114.4 | 2.31× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 589.3 | 254.5 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.0 | 241.4 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 442.9 | 190.8 | 2.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.6 | 240.6 | 2.32× faster |
| maximum | 3 elements | 275.2 | 118.5 | 2.32× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,371.0 | 7,048.5 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,141.8 | 1,352.3 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,144.5 | 1,352.7 | 2.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 238.5 | 102.5 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 282.6 | 121.4 | 2.33× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,503.9 | 2,362.7 | 2.33× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 889.0 | 381.3 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 225.7 | 96.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 531.0 | 227.5 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,146.3 | 3,488.8 | 2.33× faster |
| trunc | 1,024 elements | 472.3 | 202.2 | 2.34× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.3 | 261.7 | 2.34× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 373,847.7 | 159,918.7 | 2.34× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,505.3 | 2,354.4 | 2.34× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 304.5 | 129.8 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,300.0 | 2.35× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,435.3 | 2,316.1 | 2.35× faster |
| integer abs | 3 elements, int64 | 244.3 | 104.0 | 2.35× faster |
| floor | 1,024 elements | 434.4 | 184.9 | 2.35× faster |
| integer abs | 1,024 elements, int64 | 448.2 | 190.7 | 2.35× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,355.2 | 6,107.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.5 | 1,157.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 551.8 | 234.5 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,730.1 | 1,159.4 | 2.35× faster |
| integer absolute | 3 elements, int64 | 244.7 | 103.9 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.4 | 1,157.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 721.9 | 306.3 | 2.36× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,142.8 | 1,757.7 | 2.36× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 338.5 | 143.5 | 2.36× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 809.0 | 342.8 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,366.4 | 1,002.3 | 2.36× faster |
| rint | 1,024 elements | 481.8 | 203.8 | 2.36× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 601.5 | 254.3 | 2.37× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 689.7 | 291.3 | 2.37× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 460.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,734.4 | 1,153.9 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,199.9 | 1,350.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 733.6 | 309.4 | 2.37× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 411,838.0 | 173,669.3 | 2.37× faster |
| positive | 3 elements | 246.0 | 103.7 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,738.3 | 1,154.3 | 2.37× faster |
| bitwise and | 1,024 elements | 507.3 | 213.8 | 2.37× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,917.6 | 2,493.6 | 2.37× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 420.5 | 177.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 538.3 | 226.5 | 2.38× faster |
| ceil | 1,024 elements | 434.1 | 182.6 | 2.38× faster |
| logical xor | 3 elements | 264.2 | 111.1 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 564.8 | 237.5 | 2.38× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,589.1 | 2,348.5 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,337.0 | 1,402.0 | 2.38× faster |
| empty like | 1,024 elements | 252.5 | 106.0 | 2.38× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,704.0 | 7,005.2 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,381.3 | 997.7 | 2.39× faster |
| bitwise invert | 1,024 elements | 442.7 | 185.4 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 905.5 | 378.9 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,509.0 | 5,230.5 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 602.7 | 252.0 | 2.39× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 589.7 | 246.5 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,699.9 | 2,800.0 | 2.39× faster |
| bitwise not | 1,024 elements | 444.0 | 185.4 | 2.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 332.5 | 138.8 | 2.40× faster |
| integer subtract | 1,024 elements, int64 | 514.8 | 214.8 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 543.0 | 226.5 | 2.40× faster |
| Array protocol: unpickle | 3 int64 elements | 1,929.2 | 804.2 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 441.5 | 183.9 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,217.6 | 923.4 | 2.40× faster |
| Array protocol: pickle | 3 int64 elements | 3,174.1 | 1,321.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 552.3 | 229.7 | 2.40× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 620.3 | 257.8 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 712.9 | 296.1 | 2.41× faster |
| arange | 1,024 elements | 490.0 | 203.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 753.1 | 311.7 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 227.3 | 2.42× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,925.0 | 1,210.0 | 2.42× faster |
| Output reuse: sqrt | 8 × 3, float64 | 208.8 | 86.3 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 552.0 | 228.1 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,325.4 | 1,372.7 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.9 | 249.2 | 2.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,825.0 | 6,530.0 | 2.42× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 560.5 | 230.5 | 2.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,930.0 | 6,550.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 615.6 | 253.1 | 2.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,744.9 | 717.2 | 2.43× faster |
| prod | 1,024 elements | 2,169.7 | 891.8 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,010.0 | 1,647.0 | 2.43× faster |
| invert | 1,024 elements | 451.2 | 185.3 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 548.3 | 225.0 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 250.8 | 2.44× faster |
| sign | 3 elements | 249.6 | 102.3 | 2.44× faster |
| Output reuse: add | 512 × 3, float64 | 622.0 | 254.8 | 2.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,120.0 | 6,600.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 762.5 | 311.7 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.0 | 247.7 | 2.45× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,746.2 | 10,504.8 | 2.45× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,361.2 | 2,186.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 527.5 | 215.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 562.1 | 228.9 | 2.46× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 499.5 | 203.4 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.6 | 226.6 | 2.46× faster |
| around.decimals | 1,024 elements | 2,199.3 | 895.3 | 2.46× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.3 | 203.2 | 2.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.2 | 227.0 | 2.46× faster |
| round.decimals | 1,024 elements | 2,173.8 | 884.0 | 2.46× faster |
| integer minimum | 3 elements, int64 | 277.7 | 112.9 | 2.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 319.8 | 130.0 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 228.9 | 2.46× faster |
| integer positive | 3 elements, int64 | 243.9 | 99.0 | 2.46× faster |
| Array method: max | 1,024 elements | 566.7 | 230.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 243.5 | 98.8 | 2.46× faster |
| sqrt | 3 elements | 240.3 | 97.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 534.5 | 216.7 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 603.1 | 244.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,200.0 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 659.4 | 267.2 | 2.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 624.5 | 253.0 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,211.3 | 895.3 | 2.47× faster |
| integer multiply | 1,024 elements, int64 | 818.0 | 331.1 | 2.47× faster |
| fmin | 3 elements | 318.0 | 128.7 | 2.47× faster |
| sort | 16 × 64, bool, strided axis 0 | 17,315.8 | 7,006.0 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.5 | 231.2 | 2.47× faster |
| fmax | 3 elements | 314.7 | 127.3 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 515.0 | 208.3 | 2.47× faster |
| fabs | 3 elements | 280.7 | 113.5 | 2.47× faster |
| linspace: retstep=True | 512 samples | 3,240.0 | 1,310.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,100.0 | 2.48× faster |
| unravel index | 3 elements | 539.3 | 217.7 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 614.5 | 247.7 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 541.5 | 218.0 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 226.6 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 527.2 | 212.0 | 2.49× faster |
| operator.divmod | 1,024 elements | 1,961.9 | 788.0 | 2.49× faster |
| count nonzero | 3 elements | 230.5 | 92.5 | 2.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 626.8 | 251.0 | 2.50× faster |
| negative | 3 elements | 247.5 | 99.1 | 2.50× faster |
| integer greater equal | 1,024 elements, int64 | 457.8 | 183.3 | 2.50× faster |
| absolute | 3 elements | 247.8 | 99.2 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,499.9 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,499.9 | 2,200.0 | 2.50× faster |
| abs | 3 elements | 248.5 | 99.4 | 2.50× faster |
| concatenate | 1,024 elements | 948.0 | 379.2 | 2.50× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,201.2 | 480.0 | 2.50× faster |
| Output reuse: negative | 8 × 3, float64 | 217.0 | 86.7 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| logical or | 3 elements | 277.2 | 110.5 | 2.51× faster |
| Output reuse: floor | 8 × 3, float64 | 214.2 | 85.3 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,860.5 | 1,139.1 | 2.51× faster |
| integer equal | 1,024 elements, int64 | 460.3 | 183.2 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 726.8 | 289.2 | 2.51× faster |
| integer operator.subtract | 1,024 elements, int64 | 509.3 | 202.6 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.5 | 1,135.9 | 2.51× faster |
| integer less equal | 1,024 elements, int64 | 465.5 | 185.1 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 623.0 | 247.7 | 2.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,340.0 | 930.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,859.4 | 1,136.3 | 2.52× faster |
| bincount | 3 elements | 292.7 | 116.3 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.5 | 246.9 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,600.0 | 5,800.0 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 562.0 | 223.0 | 2.52× faster |
| 2D vector absolute value | pre-existing rows | 248.0 | 98.4 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,872.7 | 1,138.7 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 719.5 | 285.2 | 2.52× faster |
| integer less | 1,024 elements, int64 | 466.7 | 184.9 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 570.3 | 225.8 | 2.53× faster |
| Output reuse: sign | 8 × 3, float64 | 223.7 | 88.5 | 2.53× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 846.0 | 334.5 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.6 | 247.7 | 2.53× faster |
| 3D vector absolute value | pre-existing rows | 251.2 | 99.3 | 2.53× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,265.7 | 3,266.6 | 2.53× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.5 | 262.5 | 2.53× faster |
| integer operator.negative | 1,024 elements, int64 | 455.2 | 179.8 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,700.0 | 5,800.0 | 2.53× faster |
| Output reuse: invert | 8 × 3, int64 | 215.5 | 85.0 | 2.54× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,963.7 | 2,352.2 | 2.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,400.0 | 2.54× faster |
| Output reuse: rint | 8 × 3, float64 | 209.2 | 82.5 | 2.54× faster |
| remainder | 1,024 elements | 7,522.9 | 2,962.8 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.2 | 179.6 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,750.0 | 5,800.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| integer greater | 1,024 elements, int64 | 467.1 | 183.3 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.5 | 246.5 | 2.55× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,014.2 | 6,672.3 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,743.4 | 683.6 | 2.55× faster |
| where | 1,024 elements | 1,134.8 | 444.9 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 547.3 | 214.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 5,800.0 | 2.55× faster |
| operator.xor | 1,024 elements | 518.5 | 202.8 | 2.56× faster |
| frombuffer.offset | 3 elements | 350.5 | 137.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,956.6 | 1,155.5 | 2.56× faster |
| mod | 1,024 elements | 7,514.3 | 2,936.4 | 2.56× faster |
| column stack | 1,024 elements | 2,384.0 | 931.5 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 571.9 | 223.4 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,967.2 | 1,158.6 | 2.56× faster |
| true divide | 3 elements | 261.8 | 102.2 | 2.56× faster |
| floor | 3 elements | 246.7 | 96.2 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 352.2 | 137.0 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 389.5 | 151.5 | 2.57× faster |
| divide | 3 elements | 262.8 | 102.2 | 2.57× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,660.3 | 6,087.5 | 2.57× faster |
| Output reuse: abs | 8 × 3, float64 | 222.2 | 86.3 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,969.5 | 1,152.7 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,699.9 | 2,600.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 3,900.0 | 2.58× faster |
| Output reuse: concatenate | 8 × 3, float64 | 546.5 | 212.0 | 2.58× faster |
| bool | scalar 1,024 | 199.5 | 77.3 | 2.58× faster |
| linspace: dtype=bool | 512 samples | 3,950.0 | 1,530.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 655.5 | 253.9 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,725.0 | 668.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,976.2 | 1,151.6 | 2.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.4 | 209.4 | 2.59× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,305.2 | 3,210.7 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 679.8 | 262.5 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,400.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,555.1 | 985.2 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.1 | 4,200.0 | 2.60× faster |
| bool | scalar 3 | 200.0 | 77.0 | 2.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 213.0 | 82.0 | 2.60× faster |
| Output reuse: isfinite | 8 × 3, float64 | 217.0 | 83.5 | 2.60× faster |
| logical not | 3 elements | 249.0 | 95.8 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,014.5 | 1,159.0 | 2.60× faster |
| Output reuse: signbit | 8 × 3, float64 | 212.0 | 81.5 | 2.60× faster |
| isclose | 1,024 elements | 11,163.3 | 4,290.5 | 2.60× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 399.8 | 153.5 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.8 | 236.7 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 747.7 | 286.7 | 2.61× faster |
| integer divmod | 1,024 elements, int64 | 1,962.7 | 752.1 | 2.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 831.8 | 318.7 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,472.5 | 564.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 772.7 | 295.3 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 726.2 | 277.3 | 2.62× faster |
| floor divide | 3 elements | 292.0 | 111.5 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,700.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.1 | 4,000.0 | 2.63× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,631.1 | 3,284.9 | 2.63× faster |
| unravel index | 1,024 elements | 1,930.8 | 734.2 | 2.63× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 398.5 | 151.5 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| Output reuse: isnan | 8 × 3, float64 | 217.5 | 82.5 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.1 | 4,400.0 | 2.64× faster |
| atleast 1d | 1,024 elements | 233.8 | 88.5 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 259.1 | 98.0 | 2.64× faster |
| Output reuse: isinf | 8 × 3, float64 | 217.0 | 82.0 | 2.65× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,620.0 | 990.0 | 2.65× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,237.0 | 10,286.8 | 2.65× faster |
| diagonal | 1 × 3 | 482.0 | 182.0 | 2.65× faster |
| atleast 1d | 3 elements | 234.5 | 88.5 | 2.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 212.5 | 2.65× faster |
| integer operator.positive | 1,024 elements, int64 | 466.4 | 175.8 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 250.4 | 94.3 | 2.66× faster |
| integer operator.invert | 3 elements, int64 | 260.0 | 97.9 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,409.4 | 1,283.6 | 2.66× faster |
| Output reuse: divide | 8 × 3, float64 | 364.0 | 137.0 | 2.66× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 440.0 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,027.7 | 1,138.3 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 211.7 | 2.66× faster |
| ceil | 3 elements | 245.1 | 92.0 | 2.66× faster |
| normalize | 1,024 elements | 2,009.6 | 753.6 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 749.9 | 2.67× faster |
| in-place right shift | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.4 | 212.1 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,044.1 | 1,138.3 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.3 | 203.9 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 925.8 | 346.1 | 2.67× faster |
| integer not equal | 1,024 elements, int64 | 489.9 | 183.1 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.3 | 244.5 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,044.1 | 1,137.5 | 2.68× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.5 | 244.9 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 732.0 | 273.4 | 2.68× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.0 | 234.0 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 666.0 | 248.4 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.9 | 231.2 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 479.7 | 178.9 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,049.6 | 1,136.7 | 2.68× faster |
| integer operator.invert | 1,024 elements, int64 | 465.0 | 173.2 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 210.9 | 2.69× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 584.2 | 217.5 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 206.2 | 2.69× faster |
| add | 3 elements | 266.8 | 99.3 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 627.0 | 233.2 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 244.5 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,058.6 | 1,136.7 | 2.69× faster |
| subtract | 3 elements | 267.2 | 99.3 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 232.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.7 | 211.7 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.4 | 231.2 | 2.70× faster |
| multiply | 3 elements | 266.7 | 98.9 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 630.1 | 233.6 | 2.70× faster |
| diagonal | 32 × 32 | 487.0 | 180.5 | 2.70× faster |
| fliplr | 1,024 elements | 286.0 | 106.0 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 624.2 | 231.2 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| fliplr | 3 elements | 286.5 | 106.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,998.0 | 739.1 | 2.70× faster |
| integer floor divide | 1,024 elements, int64 | 1,428.8 | 528.1 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 630.1 | 232.8 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 203.9 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 488.3 | 179.7 | 2.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 466.4 | 171.2 | 2.72× faster |
| Arguments: bincount weights | 8 elements | 367.0 | 134.7 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 481.3 | 176.6 | 2.73× faster |
| reshape | 3 elements | 498.0 | 182.7 | 2.73× faster |
| Array method: all | 1,024 elements | 1,202.4 | 441.1 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 243.8 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 556.2 | 203.5 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.5 | 242.2 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,341.4 | 490.3 | 2.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 242.6 | 2.74× faster |
| Output reuse: positive | 8 × 3, float64 | 218.2 | 79.5 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,499.9 | 2,000.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 1,999.9 | 2.75× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,014.2 | 5,454.5 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| atleast 2d | 1,024 elements | 414.0 | 150.0 | 2.76× faster |
| atleast 2d | 3 elements | 415.2 | 150.2 | 2.76× faster |
| linspace: dtype=int64 | 512 samples | 4,290.0 | 1,550.0 | 2.77× faster |
| integer remainder | 1,024 elements, int64 | 1,424.1 | 514.5 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,599.9 | 1,300.0 | 2.77× faster |
| integer operator.equal | 1,024 elements, int64 | 473.2 | 170.8 | 2.77× faster |
| fmin.different | 3 elements | 293.0 | 105.7 | 2.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 563.0 | 203.0 | 2.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: ceil | 8 × 3, float64 | 214.0 | 77.0 | 2.78× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,630.2 | 3,105.1 | 2.78× faster |
| less equal | 3 elements | 273.0 | 98.1 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 370.0 | 2.78× faster |
| sort | 1,024 elements, non-monotonic, repeated | 10,971.0 | 3,934.2 | 2.79× faster |
| integer operator.absolute | 3 elements, int64 | 260.0 | 93.2 | 2.79× faster |
| integer operator.less | 1,024 elements, int64 | 478.5 | 171.5 | 2.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,503.9 | 896.9 | 2.79× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 462.3 | 165.5 | 2.79× faster |
| integer add | 3 elements, int64 | 264.3 | 94.6 | 2.79× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,630.6 | 3,792.1 | 2.80× faster |
| integer mod | 1,024 elements, int64 | 1,431.2 | 510.3 | 2.80× faster |
| integer equal | 3 elements, int64 | 266.5 | 95.0 | 2.81× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 360.0 | 2.81× faster |
| arange | 3 elements | 293.1 | 104.4 | 2.81× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 658.2 | 234.4 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 200.0 | 2.81× faster |
| integer operator.less equal | 1,024 elements, int64 | 481.5 | 171.3 | 2.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 239.5 | 85.2 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,650.0 | 4,499.9 | 2.81× faster |
| integer greater equal | 3 elements, int64 | 266.3 | 94.7 | 2.81× faster |
| diag | 32 elements | 1,002.5 | 355.8 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 674.2 | 238.7 | 2.82× faster |
| integer operator.greater | 1,024 elements, int64 | 483.9 | 171.3 | 2.82× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 642.0 | 227.2 | 2.83× faster |
| integer less equal | 3 elements, int64 | 271.6 | 96.1 | 2.83× faster |
| integer not equal | 3 elements, int64 | 269.0 | 95.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| left shift | 3 elements | 264.1 | 93.1 | 2.84× faster |
| not equal | 3 elements | 273.4 | 96.3 | 2.84× faster |
| matmul | 1,024 elements | 924.4 | 325.6 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,005.0 | 1,057.7 | 2.84× faster |
| right shift | 3 elements | 265.4 | 93.4 | 2.84× faster |
| integer power | 3 elements, int64 | 264.7 | 93.1 | 2.84× faster |
| integer pow | 3 elements, int64 | 264.6 | 93.0 | 2.85× faster |
| flip | 1,024 elements | 360.0 | 126.5 | 2.85× faster |
| Output reuse: add | 8 × 3, float64 | 372.3 | 130.8 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,951.2 | 685.5 | 2.85× faster |
| nonzero | 3 elements | 411.5 | 144.5 | 2.85× faster |
| copy | 1,024 elements | 542.5 | 190.5 | 2.85× faster |
| operator.floordiv | 1,024 elements | 1,445.3 | 507.3 | 2.85× faster |
| equal | 3 elements | 274.7 | 96.4 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 707.0 | 247.7 | 2.85× faster |
| integer less | 3 elements, int64 | 274.1 | 96.0 | 2.86× faster |
| 2D vector unary plus | pre-existing rows | 260.5 | 91.2 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,999.9 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| integer greater | 3 elements, int64 | 270.0 | 94.5 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 261.0 | 91.3 | 2.86× faster |
| greater equal | 3 elements | 274.8 | 96.1 | 2.86× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 474.0 | 165.7 | 2.86× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 660.9 | 230.5 | 2.87× faster |
| integer operator.positive | 3 elements, int64 | 261.9 | 91.3 | 2.87× faster |
| bitwise and | 3 elements | 267.7 | 93.3 | 2.87× faster |
| bitwise or | 3 elements | 268.0 | 93.4 | 2.87× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,111.0 | 1,083.7 | 2.87× faster |
| greater | 3 elements | 276.2 | 96.2 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 673.0 | 234.4 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,937.8 | 1,020.0 | 2.88× faster |
| Array method: min | 3 elements | 420.0 | 145.7 | 2.88× faster |
| bitwise xor | 3 elements | 268.1 | 93.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 230.5 | 2.88× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,260.0 | 1,130.0 | 2.88× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,480.0 | 2.89× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,041.3 | 1,400.4 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 666.4 | 230.5 | 2.89× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 567.5 | 196.0 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 662.9 | 228.9 | 2.90× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,990.7 | 3,784.1 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 4,200.0 | 2.90× faster |
| flip | 3 elements | 366.0 | 126.0 | 2.90× faster |
| 2D vector addition | indexed row, tuple as right operand | 557.7 | 191.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 5,250.0 | 2.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 590.5 | 202.5 | 2.92× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,149.0 | 1,763.5 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,305.8 | 1,132.0 | 2.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,431.2 | 489.9 | 2.92× faster |
| allclose | 1,024 elements | 12,341.5 | 4,222.7 | 2.92× faster |
| sign | 1,024 elements | 981.5 | 335.8 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 264.7 | 90.5 | 2.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,543.0 | 59,655.2 | 2.93× faster |
| less | 3 elements | 285.0 | 97.4 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.3 | 229.7 | 2.93× faster |
| squeeze | 1 × 3 | 282.5 | 96.5 | 2.93× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 16,013.7 | 5,469.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 559.7 | 191.1 | 2.93× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 655.3 | 223.7 | 2.93× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,812.7 | 59,629.5 | 2.93× faster |
| Output reuse: subtract | 8 × 3, float64 | 373.2 | 127.0 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 501.3 | 170.5 | 2.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 565.4 | 192.3 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 5,300.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,300.0 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.9 | 227.3 | 2.95× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,189.3 | 7,527.7 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,050.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,050.0 | 5,100.0 | 2.95× faster |
| Output reuse: multiply | 8 × 3, float64 | 374.7 | 126.8 | 2.96× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 698.0 | 236.2 | 2.96× faster |
| integer multiply | 3 elements, int64 | 277.2 | 93.8 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 679.0 | 229.2 | 2.96× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 664.0 | 224.0 | 2.96× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,251.9 | 3,457.4 | 2.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 679.5 | 229.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.0 | 230.5 | 2.97× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 614.5 | 207.0 | 2.97× faster |
| 3D vector negation | pre-existing rows | 263.1 | 88.6 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.8 | 227.3 | 2.97× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,849.5 | 3,647.8 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.5 | 228.1 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 4,150.0 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 4,300.0 | 2.98× faster |
| column stack | 3 elements | 1,324.7 | 445.0 | 2.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,289.5 | 1,103.9 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 5,000.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 5,100.0 | 2.98× faster |
| int64 | scalar 1,024 | 223.7 | 75.0 | 2.98× faster |
| intp | scalar 3 | 224.0 | 75.0 | 2.99× faster |
| intp | scalar 1,024 | 224.0 | 75.0 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,407.0 | 1,140.6 | 2.99× faster |
| diag | 3 elements | 775.7 | 259.3 | 2.99× faster |
| outer | 1,024 elements | 7,229.8 | 2,416.7 | 2.99× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 671.7 | 224.5 | 2.99× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,300.3 | 7,453.3 | 2.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 703.9 | 235.2 | 2.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 580.3 | 193.9 | 2.99× faster |
| integer pow | 1,024 elements, int64 | 1,328.0 | 443.4 | 3.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 578.5 | 193.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 380.2 | 126.8 | 3.00× faster |
| integer subtract | 3 elements, int64 | 281.4 | 93.8 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 4,200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.8 | 133.6 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.1 | 2,300.0 | 3.00× faster |
| int64 | scalar 3 | 224.2 | 74.7 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,228.1 | 742.2 | 3.00× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 812.5 | 270.5 | 3.00× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,547.0 | 2,835.0 | 3.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 558.1 | 185.1 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,998.0 | 661.7 | 3.02× faster |
| integer power | 1,024 elements, int64 | 1,329.0 | 440.0 | 3.02× faster |
| eye | 32 × 32 | 1,048.2 | 347.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,399.9 | 3.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 4,200.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,200.0 | 3.02× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,462.5 | 3,460.0 | 3.02× faster |
| clip | 1,024 elements | 1,960.2 | 647.5 | 3.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,469.8 | 815.5 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 404.7 | 133.6 | 3.03× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,280.1 | 2,731.9 | 3.03× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,320.2 | 4,394.5 | 3.03× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,321.5 | 4,394.2 | 3.03× faster |
| Array method: any | 3 elements | 784.5 | 258.5 | 3.03× faster |
| linspace: endpoint=False | 512 samples | 3,040.0 | 1,000.0 | 3.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 565.5 | 186.0 | 3.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 552.0 | 181.5 | 3.04× faster |
| Array method: sum | 1,024 elements | 613.2 | 201.6 | 3.04× faster |
| mod | 3 elements | 294.9 | 96.8 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 569.2 | 186.6 | 3.05× faster |
| 2D vector negation | pre-existing rows | 268.1 | 87.8 | 3.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 576.3 | 188.7 | 3.05× faster |
| linalg.norm | 1,024 elements | 1,252.0 | 409.8 | 3.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 530.0 | 3.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,981.0 | 1,302.3 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 800.0 | 3.06× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,232.4 | 4,319.6 | 3.06× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,277.7 | 2,700.1 | 3.07× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,102.3 | 8,507.7 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 727.0 | 236.7 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,999.9 | 650.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,483.6 | 1,131.6 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,206.2 | 716.4 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 374.2 | 121.5 | 3.08× faster |
| remainder | 3 elements | 296.4 | 96.2 | 3.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,950.0 | 4,200.0 | 3.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,950.0 | 4,200.0 | 3.08× faster |
| sort | 3 elements, non-monotonic | 632.5 | 205.0 | 3.09× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 405.5 | 131.3 | 3.09× faster |
| random.rand | 1,024 elements | 3,818.5 | 1,234.3 | 3.09× faster |
| count nonzero | 128 values, packed bool | 207.5 | 67.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 557.5 | 180.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,199.6 | 708.6 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.9 | 221.1 | 3.11× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,789.0 | 573.8 | 3.12× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,192.3 | 6,154.8 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 4,200.0 | 3.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 691.0 | 221.5 | 3.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,409.8 | 1,091.8 | 3.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,499.9 | 800.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 584.9 | 186.9 | 3.13× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,786.8 | 570.0 | 3.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 574.3 | 183.0 | 3.14× faster |
| Array method: astype | 1,024 elements | 690.0 | 219.6 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 735.0 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 702.5 | 223.5 | 3.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 589.7 | 187.4 | 3.15× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,713.5 | 6,580.3 | 3.15× faster |
| Array method: prod | 3 elements | 478.5 | 152.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,299.9 | 2,000.0 | 3.15× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,352.4 | 6,142.1 | 3.15× faster |
| squared distance | 1,024 elements | 1,408.0 | 446.7 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,300.0 | 3,900.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,950.0 | 3.15× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 29,448.2 | 9,330.5 | 3.16× faster |
| eye | 2 × 2 | 764.8 | 242.3 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,963.7 | 934.4 | 3.17× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 17,167.5 | 5,407.8 | 3.17× faster |
| floor divide | 1,024 elements | 7,522.2 | 2,364.2 | 3.18× faster |
| logical and | 1,024 elements | 1,043.8 | 327.4 | 3.19× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,289.1 | 2,599.7 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,699.9 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.1 | 2,100.0 | 3.19× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,805.5 | 565.2 | 3.19× faster |
| matmul | 3 elements | 497.2 | 155.6 | 3.20× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 586.1 | 183.3 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 2,250.0 | 3.20× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 832.0 | 259.5 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,430.0 | 755.0 | 3.22× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,462.5 | 453.5 | 3.22× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,288.7 | 2,566.8 | 3.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 714.1 | 221.1 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,199.6 | 680.5 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,579.7 | 1,107.4 | 3.23× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,290.8 | 2,563.7 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 340.0 | 3.24× faster |
| determinant | 32 × 32 | 6,379.0 | 1,971.3 | 3.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,049.6 | 631.3 | 3.25× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 465.3 | 143.2 | 3.25× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 457.2 | 140.7 | 3.25× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 842.0 | 258.5 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 3,800.0 | 3.26× faster |
| Arguments: index tuple | 8 × 3, float64 | 937.0 | 287.0 | 3.26× faster |
| Arguments: index tuple | 512 × 3, float64 | 980.0 | 300.0 | 3.27× faster |
| less equal | 1,024 elements | 606.3 | 185.5 | 3.27× faster |
| copy | 3 elements | 345.0 | 105.5 | 3.27× faster |
| greater equal | 1,024 elements | 601.1 | 183.8 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.0 | 1,360.0 | 3.27× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,300.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D vector addition | existing row, tuple as right operand | 462.6 | 141.2 | 3.28× faster |
| linalg.det | 32 × 32 | 6,426.9 | 1,961.5 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 369.0 | 112.5 | 3.28× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 630.0 | 191.8 | 3.28× faster |
| 3D vector component-wise division | pre-existing rows | 279.1 | 84.9 | 3.29× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.1 | 85.8 | 3.29× faster |
| operator.matmul | 1,024 elements | 951.2 | 289.0 | 3.29× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,502.3 | 2,582.2 | 3.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,010.0 | 610.0 | 3.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,285.5 | 693.5 | 3.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 464.3 | 140.7 | 3.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,195.0 | 2,180.0 | 3.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 661.7 | 200.4 | 3.30× faster |
| equal | 1,024 elements | 606.6 | 183.6 | 3.30× faster |
| greater | 1,024 elements | 605.6 | 183.2 | 3.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 462.2 | 139.7 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 753.9 | 227.7 | 3.31× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 9,798.8 | 2,955.5 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| not equal | 1,024 elements | 609.1 | 183.6 | 3.32× faster |
| 3D vector addition | pre-existing rows | 288.4 | 86.9 | 3.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,098.0 | 933.2 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,999.9 | 1,800.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 669.5 | 200.8 | 3.33× faster |
| 2D vector addition | pre-existing rows | 285.5 | 85.6 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 3,799.9 | 3.34× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.0 | 290.0 | 3.34× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.6 | 201.6 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 821.0 | 245.3 | 3.35× faster |
| repeat | 1,024 elements | 1,742.8 | 520.7 | 3.35× faster |
| cumprod | 1,024 elements | 4,283.1 | 1,276.6 | 3.36× faster |
| 2D vector component-wise multiplication | pre-existing rows | 284.6 | 84.7 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.1 | 3,300.0 | 3.36× faster |
| diff | 3 elements | 1,321.5 | 392.5 | 3.37× faster |
| less | 1,024 elements | 618.5 | 183.6 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,561.8 | 2,536.7 | 3.38× faster |
| count nonzero | 1,024 elements | 586.3 | 173.7 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.1 | 2,100.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 768.7 | 227.3 | 3.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 811.8 | 239.8 | 3.39× faster |
| logical or | 1,024 elements | 1,046.0 | 308.8 | 3.39× faster |
| 2D vector subtraction | pre-existing rows | 289.3 | 85.4 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,099.9 | 1,800.0 | 3.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,006.2 | 591.4 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,800.0 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| random.rand | 3 elements | 454.0 | 133.5 | 3.40× faster |
| count nonzero | 16,384 values, packed bool | 791.7 | 232.3 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.1 | 2,199.9 | 3.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 464.3 | 135.8 | 3.42× faster |
| 2D vector addition | existing row, tuple as left operand | 465.0 | 136.0 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,577.5 | 1,045.7 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 465.9 | 136.1 | 3.42× faster |
| 3D vector subtraction | pre-existing rows | 296.5 | 86.6 | 3.42× faster |
| 3D vector subtraction | existing row, tuple as right operand | 489.0 | 142.8 | 3.42× faster |
| rollaxis | 1 × 3 | 534.3 | 156.0 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,587.2 | 1,045.3 | 3.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,064.8 | 601.6 | 3.43× faster |
| 3D vector addition | existing row, tuple as right operand | 489.5 | 142.5 | 3.44× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 679.0 | 197.5 | 3.44× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,929.0 | 561.0 | 3.44× faster |
| operator.left shift | 3 elements | 283.8 | 82.5 | 3.44× faster |
| rollaxis | 16 × 64 | 536.0 | 155.8 | 3.44× faster |
| all | 1,024 elements | 1,581.5 | 459.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.7 | 82.0 | 3.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 489.3 | 141.8 | 3.45× faster |
| operator.right shift | 3 elements | 283.0 | 82.0 | 3.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,212.5 | 930.5 | 3.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.2 | 197.3 | 3.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 695.0 | 3.45× faster |
| integer operator.bitwise or | 3 elements, int64 | 283.4 | 82.0 | 3.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,957.8 | 566.4 | 3.46× faster |
| operator.xor | 3 elements | 283.0 | 81.8 | 3.46× faster |
| integer operator.add | 3 elements, int64 | 282.8 | 81.7 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.1 | 2,050.0 | 3.46× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 3,100.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,250.0 | 1,800.0 | 3.47× faster |
| array equiv | 3 elements | 1,142.5 | 329.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,949.9 | 2,000.0 | 3.47× faster |
| integer true divide | 3 elements, int64 | 576.9 | 166.0 | 3.48× faster |
| logical xor | 1,024 elements | 942.3 | 270.6 | 3.48× faster |
| diff | 1,024 elements | 1,621.5 | 465.5 | 3.48× faster |
| integer operator.equal | 3 elements, int64 | 285.1 | 81.6 | 3.49× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 23,700.3 | 6,780.1 | 3.50× faster |
| integer operator.greater | 3 elements, int64 | 286.3 | 81.9 | 3.50× faster |
| squared length | 16,384 values, packed bool | 790.8 | 226.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,966.5 | 1,133.5 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 700.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 200.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.1 | 2,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 728.1 | 207.8 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 711.7 | 203.1 | 3.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 483.2 | 137.8 | 3.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 463.6 | 132.1 | 3.51× faster |
| 3D vector addition | existing row, tuple as left operand | 482.0 | 137.3 | 3.51× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 650.4 | 185.2 | 3.51× faster |
| integer operator.multiply | 3 elements, int64 | 281.4 | 80.1 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,192.2 | 908.6 | 3.51× faster |
| integer operator.greater equal | 3 elements, int64 | 286.2 | 81.4 | 3.52× faster |
| trace | 32 × 32 | 773.8 | 220.0 | 3.52× faster |
| integer operator.not equal | 3 elements, int64 | 288.3 | 81.8 | 3.52× faster |
| Arguments: unique equal nan | 512 elements | 7,900.0 | 2,240.0 | 3.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 649.2 | 184.0 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 653.5 | 185.2 | 3.53× faster |
| integer divide | 3 elements, int64 | 595.7 | 168.7 | 3.53× faster |
| Arguments: searchsorted right | 8 elements | 657.0 | 186.0 | 3.53× faster |
| 3D vector subtraction | existing row, tuple as left operand | 488.4 | 138.2 | 3.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,440.0 | 690.0 | 3.54× faster |
| integer operator.less equal | 3 elements, int64 | 289.7 | 81.9 | 3.54× faster |
| integer operator.less | 3 elements, int64 | 289.8 | 81.9 | 3.54× faster |
| array equal | 3 elements | 974.2 | 275.2 | 3.54× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,842.5 | 1,084.5 | 3.54× faster |
| broadcast arrays | 1,024 elements | 882.3 | 249.0 | 3.54× faster |
| broadcast arrays | 3 elements | 880.0 | 248.3 | 3.54× faster |
| inner | 1,024 elements | 983.7 | 277.5 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 737.1 | 207.8 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 540.0 | 3.56× faster |
| dot | 1,024 elements | 854.7 | 240.3 | 3.56× faster |
| integer operator.subtract | 3 elements, int64 | 286.4 | 80.5 | 3.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 466.0 | 130.9 | 3.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,275.0 | 1,200.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,049.2 | 575.0 | 3.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 478.3 | 133.9 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,993.7 | 556.3 | 3.58× faster |
| Output reuse: positive | 512 × 3, float64 | 753.8 | 210.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,763.3 | 1,046.9 | 3.59× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,204.9 | 6,725.0 | 3.60× faster |
| vstack | 1,024 elements | 2,048.2 | 568.2 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 360.0 | 3.61× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 464.3 | 128.1 | 3.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,059.4 | 567.6 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,425.4 | 668.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,899.9 | 1,900.0 | 3.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.8 | 183.6 | 3.63× faster |
| divmod | 3 elements | 594.4 | 163.6 | 3.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.2 | 183.6 | 3.63× faster |
| identity | 32 × 32 | 1,352.7 | 372.2 | 3.63× faster |
| trace | 1 × 3 | 758.7 | 208.7 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 622.3 | 171.1 | 3.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,447.0 | 1,496.3 | 3.64× faster |
| Output reuse: prod | 512 × 3, float64 | 3,811.3 | 1,046.8 | 3.64× faster |
| ravel multi index | 3 elements | 684.3 | 187.5 | 3.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.2 | 152.3 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,776.2 | 1,033.6 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,311.7 | 905.9 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,027.3 | 2,467.6 | 3.66× faster |
| Array protocol: iter | 3 int64 elements | 395.5 | 108.1 | 3.66× faster |
| positive | 1,024 elements | 673.8 | 184.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,540.2 | 2,605.1 | 3.66× faster |
| ix  | 1,024 elements | 1,537.1 | 419.5 | 3.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 552.7 | 150.8 | 3.67× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,370.5 | 373.9 | 3.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,674.2 | 1,002.3 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 644.9 | 175.8 | 3.67× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 723.3 | 197.0 | 3.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 664.1 | 180.5 | 3.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 376.2 | 102.2 | 3.68× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 481.0 | 130.6 | 3.68× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,372.0 | 3,358.8 | 3.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,867.6 | 1,049.2 | 3.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 799.9 | 3.69× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,127.0 | 1,659.8 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 649.2 | 175.8 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 649.2 | 175.8 | 3.69× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,205.0 | 55,562.8 | 3.69× faster |
| cross | 1,024 × 3 | 17,150.5 | 4,639.3 | 3.70× faster |
| integer operator.matmul | 3 elements, int64 | 498.4 | 134.8 | 3.70× faster |
| logical not | 1,024 elements | 706.4 | 191.0 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,147.3 | 2,471.9 | 3.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,884.0 | 1,049.2 | 3.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 150.0 | 3.70× faster |
| argsort | 64 × 64, bool, strided axis 0 | 31,183.7 | 8,411.5 | 3.71× faster |
| interp.unordered | 3 elements | 673.0 | 181.5 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,616.4 | 705.5 | 3.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 151.2 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,051.2 | 3.71× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,934.3 | 3,483.5 | 3.71× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,299.5 | 3,309.5 | 3.72× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,810.2 | 2,639.5 | 3.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 148.4 | 3.72× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 558.6 | 150.0 | 3.72× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 192.2 | 51.6 | 3.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,063.3 | 553.9 | 3.73× faster |
| Output reuse: maximum | 8 × 3, float64 | 379.2 | 101.7 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,731.2 | 2,600.8 | 3.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,319.1 | 886.3 | 3.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 187.5 | 50.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 674.2 | 179.7 | 3.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 193.8 | 51.6 | 3.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 191.4 | 50.8 | 3.77× faster |
| vecdot | 3 elements | 500.3 | 132.5 | 3.78× faster |
| Arguments: take clip | 8 × 3, float64 | 719.7 | 190.5 | 3.78× faster |
| vstack | 3 elements | 1,383.3 | 365.7 | 3.78× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 195.3 | 51.6 | 3.78× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 635.2 | 167.6 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,470.0 | 3.80× faster |
| array equiv | 1,024 elements | 1,577.3 | 415.5 | 3.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,399.6 | 895.3 | 3.80× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,253.8 | 329.5 | 3.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,691.8 | 969.5 | 3.81× faster |
| squared length | 1,024 elements | 877.9 | 230.5 | 3.81× faster |
| squared length | 128 values, stepped bool | 255.0 | 66.8 | 3.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,723.0 | 712.9 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 639.8 | 167.2 | 3.83× faster |
| ix  | 3 elements | 1,537.1 | 401.1 | 3.83× faster |
| Arguments: index range | 512 × 3, float64 | 17,170.0 | 4,480.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,880.0 | 490.0 | 3.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 185.9 | 48.4 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 381.2 | 99.2 | 3.84× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 910.0 | 3.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 379.7 | 98.7 | 3.85× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,084.8 | 1,060.0 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 644.5 | 167.2 | 3.85× faster |
| distance | 1,024 elements | 1,881.8 | 488.1 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| array equal | 1,024 elements | 1,411.5 | 365.8 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 644.1 | 166.8 | 3.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 750.0 | 3.87× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,895.0 | 490.0 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,467.6 | 895.7 | 3.87× faster |
| Output reuse: less | 8 × 3, float64 | 383.3 | 99.0 | 3.87× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,850.0 | 2,800.0 | 3.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: equal | 8 × 3, float64 | 382.5 | 98.5 | 3.88× faster |
| Output reuse: greater | 8 × 3, float64 | 381.5 | 98.2 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,387.0 | 4,989.6 | 3.89× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,714.7 | 1,470.5 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,318.0 | 853.5 | 3.89× faster |
| argmax | 1,024 elements | 1,221.5 | 313.5 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 643.0 | 164.8 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,755.1 | 705.9 | 3.90× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 695.3 | 178.1 | 3.90× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,207.5 | 3,126.9 | 3.90× faster |
| Output reuse: not equal | 8 × 3, float64 | 383.5 | 98.2 | 3.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,942.5 | 751.2 | 3.92× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,370.7 | 1,114.8 | 3.92× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,295.5 | 839.2 | 3.93× faster |
| flatnonzero | 3 elements | 776.8 | 197.8 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,960.0 | 5,064.3 | 3.94× faster |
| identity | 2 × 2 | 1,064.7 | 270.0 | 3.94× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,650.0 | 2,700.0 | 3.94× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,305.8 | 330.5 | 3.95× faster |
| interp | 3 elements | 677.8 | 171.5 | 3.95× faster |
| full like | 3 elements | 696.0 | 174.3 | 3.99× faster |
| in-place left shift | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 150.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 920.0 | 230.0 | 4.00× faster |
| stack | 1,024 elements | 1,856.1 | 463.2 | 4.01× faster |
| where | 3 elements | 508.6 | 126.4 | 4.02× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,623.3 | 1,645.8 | 4.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 390.0 | 4.03× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 895.7 | 222.0 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 710.2 | 175.8 | 4.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 733.8 | 180.5 | 4.07× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,625.0 | 9,963.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,899.9 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,617.7 | 8,966.3 | 4.08× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,662.2 | 12,136.5 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 723.0 | 176.6 | 4.09× faster |
| interp.unordered | 1,024 elements | 41,890.5 | 10,224.8 | 4.10× faster |
| Array protocol: repr | 1,024 int64 elements | 15,957.0 | 3,892.7 | 4.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| searchsorted | 3 elements | 621.3 | 150.5 | 4.13× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,588.8 | 384.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| integer operator.true divide | 3 elements, int64 | 592.9 | 142.3 | 4.17× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,662.5 | 14,545.5 | 4.17× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,518.7 | 364.0 | 4.17× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,344.0 | 321.8 | 4.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,397.3 | 812.1 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,287.1 | 782.0 | 4.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,391.8 | 568.7 | 4.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,289.5 | 781.3 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 700.8 | 166.4 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,271.1 | 300.0 | 4.24× faster |
| rad2deg | 1,024 elements | 1,231.1 | 290.4 | 4.24× faster |
| around | 1,024 elements | 907.7 | 214.0 | 4.24× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 842.5 | 198.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| degrees | 1,024 elements | 1,234.0 | 290.3 | 4.25× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 564.0 | 132.5 | 4.26× faster |
| cumsum | 1,024 elements | 4,319.3 | 1,014.5 | 4.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 706.2 | 165.6 | 4.26× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 465.8 | 109.2 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,525.8 | 826.0 | 4.27× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 465.3 | 109.0 | 4.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.1 | 795.3 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,564.5 | 600.4 | 4.27× faster |
| hypot | 1,024 elements | 3,065.6 | 716.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 490.0 | 114.0 | 4.30× faster |
| Output reuse: argmin | 8 × 3, float64 | 610.5 | 142.0 | 4.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,412.1 | 560.9 | 4.30× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 753.5 | 175.0 | 4.31× faster |
| vecdot | 1,024 elements | 935.5 | 217.0 | 4.31× faster |
| full | 3 elements | 546.3 | 125.8 | 4.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 859.8 | 197.5 | 4.35× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,622.0 | 372.3 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| operator.matmul | 3 elements | 520.0 | 119.3 | 4.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,538.0 | 811.0 | 4.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,080.0 | 4.37× faster |
| repeat | 3 elements | 629.5 | 143.0 | 4.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 370.0 | 4.41× faster |
| Arguments: ones like shape | 8 × 3, float64 | 873.5 | 198.0 | 4.41× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 673.0 | 152.5 | 4.41× faster |
| meshgrid | two 32-element vectors | 7,193.0 | 1,628.8 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,619.2 | 1,036.5 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,672.7 | 599.6 | 4.46× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,624.5 | 10,006.0 | 4.46× faster |
| Arguments: index range | 8 × 3, float64 | 1,276.5 | 285.7 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,686.7 | 600.8 | 4.47× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,757.7 | 9,781.2 | 4.47× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,654.0 | 1,037.5 | 4.49× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,789.0 | 398.0 | 4.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 630.0 | 140.0 | 4.50× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,795.8 | 396.5 | 4.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,580.5 | 568.7 | 4.54× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,190.0 | 4.54× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,727.5 | 380.0 | 4.55× faster |
| integer divide | 1,024 elements, int64 | 1,761.5 | 387.0 | 4.55× faster |
| integer true divide | 1,024 elements, int64 | 1,768.6 | 388.3 | 4.55× faster |
| broadcast shapes | 1,024 elements | 868.7 | 190.7 | 4.56× faster |
| broadcast shapes | 3 elements | 871.7 | 190.8 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,787.5 | 389.8 | 4.59× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,789.2 | 390.0 | 4.59× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,795.0 | 390.0 | 4.60× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,490.0 | 1,190.0 | 4.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 721.1 | 156.3 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| ptp | 1,024 elements | 1,766.0 | 382.3 | 4.62× faster |
| hstack | 1,024 elements | 1,500.2 | 324.0 | 4.63× faster |
| Output reuse: hypot | 8 × 3, float64 | 434.7 | 93.8 | 4.63× faster |
| round | 1,024 elements | 859.2 | 184.7 | 4.65× faster |
| Array method: mean | 1,024 elements | 1,661.0 | 357.0 | 4.65× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 443.8 | 95.3 | 4.66× faster |
| take | 3 elements | 659.5 | 141.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,775.0 | 5,905.0 | 4.70× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,210.0 | 6,620.0 | 4.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,524.2 | 323.0 | 4.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,352.5 | 286.0 | 4.73× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 444.7 | 94.0 | 4.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.6 | 555.1 | 4.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,666.5 | 350.3 | 4.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.7 | 94.7 | 4.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 445.2 | 93.5 | 4.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,222.3 | 465.6 | 4.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,431.2 | 717.2 | 4.78× faster |
| moveaxis | 1 × 3 | 1,747.7 | 364.7 | 4.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 292.2 | 60.9 | 4.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 453.5 | 94.5 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 300.0 | 62.5 | 4.80× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 300.0 | 62.5 | 4.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,745.1 | 363.5 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,244.5 | 258.6 | 4.81× faster |
| ravel multi index | 1,024 elements | 3,723.3 | 772.5 | 4.82× faster |
| moveaxis | 16 × 64 | 1,735.3 | 360.0 | 4.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,535.0 | 6,535.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 349.9 | 4.86× faster |
| around | 3 elements | 676.0 | 139.0 | 4.86× faster |
| Array method: sum | 3 elements | 414.2 | 85.1 | 4.87× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,575.0 | 5,865.0 | 4.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 407.2 | 83.5 | 4.88× faster |
| Array method: any | 1,024 elements | 1,258.2 | 258.0 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,258.2 | 257.8 | 4.88× faster |
| Array protocol: contains | 1,024 int64 elements | 1,267.0 | 259.2 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,477.7 | 302.3 | 4.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 966.8 | 197.7 | 4.89× faster |
| 2D vector cross product | pre-existing rows | 347.8 | 71.0 | 4.90× faster |
| argmax | 3 elements | 699.3 | 142.2 | 4.92× faster |
| argmin | 3 elements | 702.5 | 142.8 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 975.8 | 197.7 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,553.7 | 516.0 | 4.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,424.6 | 689.8 | 4.96× faster |
| argsort | 3 elements, non-monotonic | 798.5 | 160.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 100.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,380.9 | 275.8 | 5.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 310.0 | 5.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 435.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 5,000.0 | 5.04× faster |
| broadcast to | 3 elements | 1,539.3 | 305.2 | 5.04× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 1,450.0 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,260.0 | 4,990.0 | 5.06× faster |
| inner | 3 elements | 551.8 | 109.0 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,255.5 | 247.7 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,414.1 | 278.1 | 5.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,290.0 | 450.0 | 5.09× faster |
| broadcast to | 1,024 elements | 1,550.8 | 303.2 | 5.11× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,911.5 | 567.7 | 5.13× faster |
| zeros like: dtype=bool | 8 elements | 770.0 | 150.0 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 847.7 | 164.8 | 5.14× faster |
| indices | 32 × 32 | 2,471.7 | 480.3 | 5.15× faster |
| stack | 3 elements | 1,402.2 | 272.1 | 5.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,857.8 | 554.3 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,270.7 | 246.1 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 730.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 450.0 | 5.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 860.2 | 164.8 | 5.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,692.5 | 515.8 | 5.22× faster |
| flatnonzero | 1,024 elements | 3,354.0 | 641.0 | 5.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,970.0 | 4,945.0 | 5.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,497.2 | 285.0 | 5.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,570.0 | 1,060.0 | 5.25× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,157.0 | 1,169.8 | 5.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,367.6 | 1,019.5 | 5.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,150.0 | 4,960.0 | 5.27× faster |
| sum | 1,024 elements | 1,135.2 | 215.1 | 5.28× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 570.0 | 5.28× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,493.5 | 282.8 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| array | 1,024 elements | 21,509.5 | 4,064.3 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,393.7 | 1,019.1 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,181.2 | 1,162.0 | 5.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,735.0 | 5,025.0 | 5.32× faster |
| nonzero | 1,024 elements | 2,983.3 | 559.7 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 885.2 | 166.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,199.9 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| zeros like | 1,024 elements | 911.4 | 170.1 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 893.8 | 166.4 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,699.6 | 2,548.8 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 400.0 | 5.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 400.0 | 5.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,905.0 | 5,000.0 | 5.38× faster |
| fromiter | 1,024 elements | 14,138.7 | 2,627.2 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,725.0 | 2,549.2 | 5.38× faster |
| take | 1,024 elements | 2,488.2 | 461.5 | 5.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 415.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,357.5 | 250.5 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.0 | 4,980.0 | 5.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,680.5 | 309.2 | 5.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,839.5 | 2,544.1 | 5.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,846.9 | 2,544.5 | 5.44× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,867.2 | 343.0 | 5.44× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,629.3 | 298.5 | 5.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,015.2 | 552.0 | 5.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,760.2 | 2,513.7 | 5.47× faster |
| amin | 1,024 elements | 1,028.1 | 187.7 | 5.48× faster |
| amax | 1,024 elements | 1,027.4 | 187.3 | 5.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,354.7 | 610.9 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,255.0 | 410.0 | 5.50× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 170.0 | 5.53× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,920.8 | 1,793.2 | 5.53× faster |
| interp | 1,024 elements | 4,831.8 | 873.0 | 5.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,139.8 | 566.4 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,991.8 | 2,517.2 | 5.56× faster |
| zeros like: dtype=float | 512 elements | 945.0 | 170.0 | 5.56× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,585.0 | 4,960.0 | 5.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,321.1 | 2,561.3 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,356.6 | 2,562.5 | 5.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 876.6 | 156.2 | 5.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,333.6 | 2,553.9 | 5.61× faster |
| Output reuse: stack | 8 × 3, float64 | 1,588.0 | 282.8 | 5.62× faster |
| unique: return index | 512 elements | 13,190.0 | 2,345.0 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,335.5 | 2,546.9 | 5.63× faster |
| argwhere | 1,024 elements | 4,151.7 | 737.4 | 5.63× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 300.0 | 5.63× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.5 | 798.5 | 5.64× faster |
| Output reuse: amax | 8 × 3, float64 | 1,250.5 | 221.2 | 5.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,194.5 | 564.8 | 5.66× faster |
| expand dims | 1,024 elements | 1,073.0 | 189.5 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,257.0 | 2,509.4 | 5.68× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 883.6 | 155.5 | 5.68× faster |
| Output reuse: var | 512 × 3, float64 | 13,626.0 | 2,393.2 | 5.69× faster |
| expand dims | 3 elements | 1,086.3 | 190.5 | 5.70× faster |
| Output reuse: stack | 512 × 3, float64 | 4,438.0 | 777.3 | 5.71× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 140.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 900.0 | 5.72× faster |
| Output reuse: amin | 8 × 3, float64 | 1,248.2 | 218.0 | 5.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,900.0 | 330.0 | 5.76× faster |
| 3D vector dot product | pre-existing rows | 412.4 | 71.5 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 451.6 | 78.1 | 5.78× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 451.6 | 78.1 | 5.78× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 451.6 | 78.1 | 5.78× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 451.6 | 78.1 | 5.78× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,047.7 | 85,764.5 | 5.78× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 452.3 | 78.1 | 5.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,952.3 | 1,026.2 | 5.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 453.1 | 78.1 | 5.80× faster |
| fabs | 1,024 elements | 1,596.2 | 275.0 | 5.80× faster |
| Output reuse: std | 512 × 3, float64 | 14,206.3 | 2,447.3 | 5.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,622.3 | 2,507.4 | 5.83× faster |
| array split | 1,024 elements | 3,981.8 | 682.7 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| Array method: mean | 3 elements | 1,406.5 | 241.0 | 5.84× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,942.3 | 503.8 | 5.84× faster |
| 2D vector dot product | pre-existing rows | 410.9 | 70.3 | 5.84× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,510.0 | 600.0 | 5.85× faster |
| dot | 3 elements | 417.5 | 71.3 | 5.86× faster |
| split | 1,024 elements | 4,423.5 | 754.0 | 5.87× faster |
| meshgrid | two 3-element vectors | 6,576.5 | 1,119.8 | 5.87× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,448.8 | 416.0 | 5.89× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,540.0 | 430.0 | 5.91× faster |
| argmin | 1,024 elements | 1,227.5 | 207.5 | 5.92× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,814.5 | 16,671.3 | 5.93× faster |
| round | 3 elements | 648.2 | 108.8 | 5.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,620.0 | 2,280.0 | 5.97× faster |
| nansum | 1,024 elements, finite/NaN | 4,507.5 | 752.8 | 5.99× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,486.2 | 581.7 | 5.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,565.3 | 1,594.0 | 6.00× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,743.4 | 1,622.6 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,028.5 | 171.1 | 6.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,400.0 | 565.0 | 6.02× faster |
| Arguments: var correction | 512 × 3, float64 | 13,610.0 | 2,260.0 | 6.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,540.0 | 2,235.0 | 6.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,190.0 | 2,340.0 | 6.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 300.0 | 6.07× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,948.7 | 1,639.8 | 6.07× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 130.0 | 6.08× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,280.5 | 3,005.8 | 6.08× faster |
| split | 3 elements | 3,925.2 | 641.0 | 6.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,155.0 | 2,310.0 | 6.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 300.0 | 6.13× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| bincount | 1,024 elements | 1,567.0 | 254.7 | 6.15× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,806.8 | 1,751.0 | 6.17× faster |
| array split | 3 elements | 3,489.8 | 565.2 | 6.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,265.0 | 2,310.0 | 6.18× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,695.2 | 2,379.5 | 6.18× faster |
| radians | 1,024 elements | 1,219.8 | 197.5 | 6.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 380.0 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,254.7 | 202.7 | 6.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,089.3 | 175.7 | 6.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 250.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 249.9 | 6.20× faster |
| random.randint | 1,024 elements | 8,007.0 | 1,285.5 | 6.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.4 | 553.9 | 6.25× faster |
| deg2rad | 1,024 elements | 1,238.2 | 197.8 | 6.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,880.0 | 300.0 | 6.27× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,327.7 | 7,059.7 | 6.28× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,801.0 | 286.2 | 6.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,335.0 | 370.0 | 6.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,195.7 | 506.3 | 6.31× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,799.5 | 285.0 | 6.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 300.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| cumsum | 3 elements | 906.3 | 142.7 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| ones like | 3 elements | 832.0 | 130.2 | 6.39× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 466.8 | 73.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 170.0 | 6.41× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 469.5 | 72.8 | 6.45× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 160,939.5 | 24,845.3 | 6.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 410.0 | 6.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 650.0 | 6.54× faster |
| Arguments: interp period | 8 elements | 5,982.5 | 911.5 | 6.56× faster |
| Output reuse: radians | 512 × 3, float64 | 1,626.5 | 244.7 | 6.65× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 560.0 | 6.66× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 375.0 | 56.3 | 6.66× faster |
| isneginf | 1,024 elements | 1,394.0 | 209.2 | 6.66× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 376.6 | 56.3 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,699.9 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 700.0 | 6.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,194.9 | 475.0 | 6.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,210.0 | 1,220.0 | 6.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,121.3 | 166.0 | 6.75× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,473.3 | 1,982.8 | 6.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 382.8 | 56.3 | 6.80× faster |
| outer | 3 elements | 1,241.5 | 181.0 | 6.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,780.0 | 2,300.0 | 6.86× faster |
| diagflat | 32 elements | 2,840.0 | 413.2 | 6.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,390.0 | 1,220.0 | 6.88× faster |
| ones | 3 elements | 589.0 | 85.5 | 6.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,634.0 | 525.8 | 6.91× faster |
| Output reuse: round | 8 × 3, float64 | 601.0 | 86.5 | 6.95× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 939.3 | 135.0 | 6.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,199.9 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,535.5 | 218.0 | 7.04× faster |
| mean | 1,024 elements | 1,901.5 | 268.3 | 7.09× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 286,474.8 | 40,281.7 | 7.11× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 564.7 | 79.0 | 7.15× faster |
| hstack | 3 elements | 995.3 | 139.2 | 7.15× faster |
| Output reuse: logical and | 8 × 3, float64 | 915.7 | 128.0 | 7.15× faster |
| squared length | 3 elements | 448.8 | 62.2 | 7.22× faster |
| tile | 1,024 elements | 2,267.2 | 314.0 | 7.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 449.9 | 7.22× faster |
| clip | 3 elements | 1,218.9 | 168.6 | 7.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,184.2 | 162.7 | 7.28× faster |
| 3D vector squared length | pre-existing rows | 452.8 | 62.2 | 7.28× faster |
| interp.periodic | 3 elements | 5,980.5 | 820.8 | 7.29× faster |
| any | 3 elements | 1,230.0 | 168.8 | 7.29× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,846.3 | 252.0 | 7.33× faster |
| unique: return index | 8 elements | 2,860.0 | 390.0 | 7.33× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,258.2 | 171.5 | 7.34× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,602.7 | 6,611.7 | 7.35× faster |
| isneginf | 3 elements | 951.2 | 129.0 | 7.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,595.7 | 351.6 | 7.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,623.8 | 490.6 | 7.39× faster |
| Output reuse: prod | 8 × 3, float64 | 1,128.7 | 152.7 | 7.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D vector squared length | pre-existing rows | 450.1 | 60.8 | 7.40× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,104.0 | 149.0 | 7.41× faster |
| prod | 3 elements | 927.3 | 125.0 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 380.0 | 7.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,116.7 | 149.5 | 7.47× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,818.5 | 3,991.7 | 7.47× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,317.5 | 176.0 | 7.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 922.0 | 122.5 | 7.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 140.0 | 7.57× faster |
| zeros like | 3 elements | 721.2 | 95.1 | 7.58× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 1,600.0 | 7.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,799.9 | 500.0 | 7.60× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,405.0 | 2,795.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 300.0 | 7.67× faster |
| random.uniform | 3 elements | 1,307.8 | 170.5 | 7.67× faster |
| cumprod | 3 elements | 852.2 | 110.7 | 7.70× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,347.5 | 1,464.5 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,146.5 | 147.5 | 7.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 650.0 | 7.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,338.3 | 169.0 | 7.92× faster |
| Output reuse: any | 8 × 3, float64 | 1,183.7 | 149.2 | 7.93× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,252.7 | 157.8 | 7.94× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 170.0 | 7.94× faster |
| var | 1,024 elements | 5,857.2 | 736.0 | 7.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 340.0 | 7.97× faster |
| Output reuse: logical xor | 8 × 3, float64 | 895.0 | 112.2 | 7.98× faster |
| Output reuse: all | 8 × 3, float64 | 1,179.5 | 147.5 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| ptp | 3 elements | 1,561.0 | 194.5 | 8.03× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 340.0 | 8.06× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,667.5 | 1,319.5 | 8.08× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,500.0 | 8.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 912.0 | 112.5 | 8.11× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,351.2 | 289.5 | 8.12× faster |
| diagflat | 3 elements | 2,552.5 | 314.0 | 8.13× faster |
| std | 1,024 elements | 6,239.0 | 765.5 | 8.15× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,060.0 | 375.0 | 8.16× faster |
| Arguments: unique options | 512 elements | 21,035.0 | 2,560.0 | 8.22× faster |
| Array method: all | 3 elements | 674.0 | 81.8 | 8.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| indices | 2 × 2 | 1,674.5 | 202.5 | 8.27× faster |
| linspace: dtype=int64 | 8 samples | 3,400.0 | 410.0 | 8.29× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,250.0 | 150.0 | 8.33× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,288.7 | 273.8 | 8.36× faster |
| isposinf | 1,024 elements | 1,747.0 | 208.8 | 8.37× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,334.0 | 158.5 | 8.42× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,150.5 | 136.5 | 8.43× faster |
| amax | 3 elements | 878.0 | 103.6 | 8.47× faster |
| linspace: dtype=float64 | 8 samples | 2,970.0 | 350.0 | 8.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,799.9 | 799.9 | 8.50× faster |
| amin | 3 elements | 877.6 | 103.2 | 8.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,780.0 | 560.0 | 8.54× faster |
| Output reuse: take | 8 × 3, float64 | 1,007.8 | 117.8 | 8.56× faster |
| sum | 128 values, packed bool | 1,307.5 | 151.5 | 8.63× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,043.2 | 118.3 | 8.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 265.0 | 8.83× faster |
| isposinf | 3 elements | 1,148.3 | 129.0 | 8.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,470.0 | 1,510.0 | 8.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,606.3 | 178.0 | 9.02× faster |
| linspace: dtype=bool | 8 samples | 3,170.0 | 350.0 | 9.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,799.9 | 750.0 | 9.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,689.8 | 184.4 | 9.16× faster |
| squared length | 16,384 values, stepped bool | 5,090.8 | 554.8 | 9.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,694.1 | 184.4 | 9.19× faster |
| Output reuse: take | 512 × 3, float64 | 3,438.2 | 373.2 | 9.21× faster |
| sum | 3 elements | 903.1 | 97.1 | 9.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| 3D vector squared distance | pre-existing rows | 714.7 | 75.6 | 9.45× faster |
| squared distance | 3 elements | 717.0 | 75.7 | 9.47× faster |
| roll | 1,024 elements | 3,999.7 | 418.5 | 9.56× faster |
| Output reuse: any | 512 × 3, float64 | 4,306.0 | 450.3 | 9.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,079.5 | 214.7 | 9.69× faster |
| linspace | 1,024 elements | 3,389.0 | 349.2 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,799.9 | 700.0 | 9.71× faster |
| distance | 3 elements | 1,136.0 | 116.4 | 9.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 240.0 | 9.79× faster |
| 3D vector distance | pre-existing rows | 1,148.2 | 117.0 | 9.81× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 260.0 | 9.85× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,741.5 | 176.8 | 9.85× faster |
| linspace: retstep=True | 8 samples | 2,760.0 | 280.0 | 9.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,270.5 | 128.0 | 9.93× faster |
| any | 1,024 elements | 1,715.5 | 172.5 | 9.94× faster |
| 2D vector squared distance | pre-existing rows | 722.0 | 72.5 | 9.96× faster |
| 2D vector distance | pre-existing rows | 1,154.9 | 115.2 | 10.03× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,588.0 | 157.2 | 10.10× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,789.3 | 176.2 | 10.15× faster |
| all | 3 elements | 1,087.4 | 106.4 | 10.22× faster |
| Output reuse: all | 512 × 3, float64 | 4,633.0 | 453.0 | 10.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,199.9 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,199.9 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,400.0 | 330.0 | 10.30× faster |
| random.randint | 3 elements | 2,406.5 | 233.3 | 10.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,689.8 | 163.3 | 10.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| linalg.norm | 3 elements | 823.1 | 78.0 | 10.55× faster |
| 3D vector length (norm) | pre-existing rows | 825.4 | 78.0 | 10.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 873.2 | 81.8 | 10.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 163.5 | 10.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,757.7 | 164.0 | 10.72× faster |
| determinant | 3 × 3 | 1,474.8 | 136.3 | 10.82× faster |
| linalg.det | 3 × 3 | 1,498.1 | 137.2 | 10.92× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,725.5 | 158.0 | 10.92× faster |
| mean | 3 elements | 1,660.8 | 152.0 | 10.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,935.0 | 1,180.0 | 10.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,150.0 | 740.0 | 11.01× faster |
| 2D vector length (norm) | pre-existing rows | 841.5 | 76.1 | 11.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,595.0 | 1,130.0 | 11.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 300.0 | 11.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,645.0 | 1,130.0 | 11.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,505.8 | 1,099.7 | 11.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 550.0 | 11.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 140.0 | 11.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,006.3 | 171.9 | 11.67× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,078.2 | 434.7 | 11.68× faster |
| tile | 3 elements | 1,748.3 | 147.7 | 11.84× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,358.6 | 197.7 | 11.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,366.8 | 197.7 | 11.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,405.7 | 116.5 | 12.07× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,388.2 | 941.0 | 12.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,440.0 | 1,110.0 | 12.11× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,869.2 | 152.5 | 12.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,936.7 | 156.3 | 12.39× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,867.0 | 229.0 | 12.52× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,141.5 | 167.8 | 12.76× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,835.0 | 2,100.0 | 12.78× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,845.0 | 2,100.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,182.8 | 170.3 | 12.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 108,122.5 | 8,360.8 | 12.93× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,965.0 | 910.0 | 13.15× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,090.0 | 2,060.0 | 13.15× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 207,054.0 | 15,701.2 | 13.19× faster |
| argwhere | 3 elements | 1,426.9 | 108.0 | 13.21× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,230.0 | 2,050.0 | 13.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 150.0 | 13.40× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,268.8 | 169.0 | 13.42× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,101.2 | 81.5 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.1 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.1 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| Output reuse: mean | 8 × 3, float64 | 2,297.8 | 167.0 | 13.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| unique: return counts | 8 elements | 4,990.0 | 360.0 | 13.86× faster |
| nanmin | 3 elements, finite/NaN | 1,770.0 | 127.5 | 13.88× faster |
| nanmax | 3 elements, finite/NaN | 1,745.5 | 124.5 | 14.02× faster |
| normalize | 3 elements | 1,288.1 | 91.7 | 14.05× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| random.seed | seed value | 1,437.8 | 99.5 | 14.45× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 54,837.5 | 3,773.0 | 14.53× faster |
| 3D vector normalization | pre-existing rows | 1,334.3 | 91.6 | 14.57× faster |
| roll | 3 elements | 3,733.2 | 255.3 | 14.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,715.0 | 590.0 | 14.77× faster |
| 2D vector normalization | pre-existing rows | 1,331.8 | 89.7 | 14.85× faster |
| Output reuse: var | 8 × 3, float64 | 5,485.0 | 362.7 | 15.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,655.0 | 1,960.0 | 15.13× faster |
| linspace | 3 elements | 2,634.4 | 171.7 | 15.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,199.9 | 400.0 | 15.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,905.0 | 1,580.0 | 15.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 1,910.0 | 15.87× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,095.0 | 1,580.0 | 15.88× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,410.7 | 466.5 | 15.89× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,695.5 | 166.7 | 16.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 400.0 | 16.25× faster |
| Array protocol: contains | 3 int64 elements | 984.7 | 60.0 | 16.41× faster |
| Output reuse: std | 8 × 3, float64 | 5,784.2 | 351.3 | 16.47× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,600.0 | 400.0 | 16.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,570.7 | 155.5 | 16.53× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,545.0 | 1,540.0 | 16.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,825.0 | 1,540.0 | 16.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,480.0 | 440.0 | 17.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,330.0 | 1,960.0 | 17.01× faster |
| random.uniform | 1,024 elements | 23,543.5 | 1,374.7 | 17.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,660.0 | 1,910.0 | 17.62× faster |
| nansum | 3 elements, finite/NaN | 2,337.0 | 128.8 | 18.14× faster |
| Arguments: unique equal nan | 8 elements | 4,773.2 | 259.5 | 18.39× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,917.0 | 208.7 | 18.77× faster |
| Arguments: unique options | 8 elements | 8,476.2 | 446.5 | 18.98× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,956.0 | 203.0 | 19.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,538.5 | 283.5 | 19.54× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,511.5 | 124.2 | 20.22× faster |
| Arguments: var correction | 8 × 3, float64 | 5,531.8 | 272.5 | 20.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,072.7 | 811.3 | 22.28× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,426.2 | 242.2 | 22.40× faster |
| unique: return counts | 512 elements | 7,440.0 | 330.0 | 22.55× faster |
| sum | 16,384 values, packed bool | 6,260.0 | 276.5 | 22.64× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,887.8 | 259.2 | 22.72× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,772.2 | 251.5 | 22.95× faster |
| Arguments: std correction | 8 × 3, float64 | 5,844.0 | 251.0 | 23.28× faster |
| unique | 3 elements | 3,899.9 | 165.0 | 23.64× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,129.3 | 920.0 | 26.23× faster |
| unique | 1,024 elements | 12,504.5 | 408.5 | 30.61× faster |
| isclose | 3 elements | 8,496.3 | 255.8 | 33.21× faster |
| std | 3 elements | 5,328.0 | 160.0 | 33.30× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,531.8 | 519.8 | 33.73× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,130.0 | 5,310.0 | 35.24× faster |
| unique: axis=0, return counts | 512 × 2 | 137,030.0 | 3,680.0 | 37.24× faster |
| unique: axis=0, return index | 8 × 2 | 14,630.0 | 390.0 | 37.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,270.0 | 540.0 | 37.54× faster |
| var | 3 elements | 4,985.0 | 128.3 | 38.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,125.0 | 3,950.0 | 39.02× faster |
| unique: axis=0, return index | 512 × 2 | 145,840.0 | 3,650.0 | 39.96× faster |
| unique: axis=0, return counts | 8 × 2 | 16,420.0 | 390.0 | 42.10× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 68,374.5 | 1,491.3 | 45.85× faster |
| allclose | 3 elements | 9,502.5 | 189.0 | 50.28× faster |
| 3D vector cross product | pre-existing rows | 9,982.0 | 95.4 | 104.63× faster |
| cross | 3 elements | 10,077.0 | 95.2 | 105.85× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,516.8 | 193.7 | 116.25× faster |
| Array protocol: repr | 3 int64 elements | 11,362.0 | 86.1 | 131.96× faster |
| coplanar | 4 points | 12,712.7 | 69.2 | 183.71× faster |
| coplanar | 1,024 points | 806,200.5 | 1,012.0 | 796.64× faster |
| get vector math | Python setting | — | 58.3 | — |
| set vector math | Python setting | — | 52.9 | — |
| vector math | Python setting | — | 925.5 | — |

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
