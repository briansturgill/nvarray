# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-18 09:27 Mountain Standard Time on **fluffy**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2278/2291**
Output reuse at or above 2.0× NumPy: **183/272**
Median nvarray vs NumPy: **3.12× faster** · Average nvarray vs NumPy: **4.96× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 78.5 | 85.3 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 78.8 | 85.0 | 1.08× slower |
| log10 **NumPy wins** | 1,024 elements | 4,720.7 | 5,026.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.8 | 83.2 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 79.0 | 83.0 | 1.05× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,166.2 | 7,447.5 | 1.04× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,725.7 | 8,953.6 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,829.5 | 6,977.5 | 1.02× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,986.0 | 10,147.2 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 6,847.3 | 6,942.8 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,856.5 | 6,932.8 | 1.01× slower |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,137.0 | 4,175.0 | 1.01× slower |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,500.0 | same speed |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,145.0 | 7,131.8 | 1.00× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,495.2 | 4,484.0 | 1.00× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,483.5 | 4,467.7 | 1.00× faster |
| sinh | 1,024 elements | 4,929.0 | 4,883.7 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 51.5 | 51.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,134.0 | 6,072.0 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,000.1 | 8,900.0 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,708.8 | 4,632.5 | 1.02× faster |
| log1p | 1,024 elements | 4,866.0 | 4,784.3 | 1.02× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,183.0 | 5,095.2 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 51.5 | 50.6 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,185.5 | 3,126.2 | 1.02× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,525.0 | 10,320.3 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.3 | 193.1 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,282.8 | 7,117.0 | 1.02× faster |
| arcsin | 1,024 elements | 4,241.2 | 4,139.5 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,295.5 | 10,037.0 | 1.03× faster |
| arctan | 1,024 elements | 3,609.5 | 3,508.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,324.5 | 11,001.2 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,799.9 | 6,600.1 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,800.0 | 9,500.0 | 1.03× faster |
| log2 | 1,024 elements | 3,149.3 | 3,052.2 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| log | 1,024 elements | 3,178.8 | 3,067.5 | 1.04× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,987.1 | 14,399.1 | 1.04× faster |
| expm1 | 1,024 elements | 3,007.0 | 2,882.8 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,561.5 | 4,372.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.1 | 9,000.0 | 1.04× faster |
| exp | 1,024 elements | 2,319.2 | 2,213.5 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,950.0 | 1.05× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,580.7 | 5,289.2 | 1.06× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,507.5 | 4,270.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 8,050.0 | 1.06× faster |
| sin | 1,024 elements | 4,157.7 | 3,935.6 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| Array method: tolist | 3 elements | 101.4 | 95.6 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,379.7 | 2,241.0 | 1.06× faster |
| cos | 1,024 elements | 2,863.4 | 2,694.7 | 1.06× faster |
| Array method: transpose | 3 elements | 176.0 | 165.3 | 1.06× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,945.9 | 5,569.9 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,600.1 | 8,050.0 | 1.07× faster |
| sin out | 512 elements | 2,740.0 | 2,560.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 81.7 | 75.4 | 1.08× faster |
| tan | 1,024 elements | 3,918.1 | 3,600.3 | 1.09× faster |
| arccos | 1,024 elements | 4,941.3 | 4,507.5 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 51,379.7 | 46,128.7 | 1.11× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 728.3 | 652.8 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,373.9 | 1,228.7 | 1.12× faster |
| Array method: transpose | 1,024 elements | 171.2 | 152.7 | 1.12× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 454.8 | 405.5 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 96.0 | 85.5 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 95.0 | 84.5 | 1.12× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,890.1 | 5,234.3 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,713.8 | 50,008.3 | 1.13× faster |
| Array method: tolist | 1,024 elements | 11,567.5 | 9,959.4 | 1.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,200.1 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 217.2 | 185.5 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.0 | 100.0 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 164.5 | 138.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 154.1 | 129.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,699.9 | 7,200.0 | 1.21× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 361.2 | 283.7 | 1.27× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,670.7 | 4,442.5 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,686.7 | 2,089.2 | 1.29× faster |
| Array method: ravel | 3 elements | 98.4 | 76.4 | 1.29× faster |
| Array method: ravel | 1,024 elements | 99.4 | 76.9 | 1.29× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,508.8 | 19,719.2 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,622.5 | 1,247.0 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 50,183.7 | 38,384.8 | 1.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,800.1 | 1.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.1 | 6,800.0 | 1.31× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,884.2 | 40,387.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,131.2 | 39,667.0 | 1.31× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,758.3 | 20,340.5 | 1.32× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 873.5 | 661.0 | 1.32× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 873.0 | 660.5 | 1.32× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 314.8 | 236.0 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 317.5 | 238.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 107.5 | 80.5 | 1.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,150.0 | 6,850.0 | 1.34× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,474.7 | 1,086.0 | 1.36× faster |
| allclose | 128 × 128, strided float64, broadcast column | 57,011.2 | 41,914.0 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 731.3 | 537.3 | 1.36× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 308.0 | 226.0 | 1.36× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,615.5 | 6,308.4 | 1.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,900.1 | 1.38× faster |
| float64 | scalar 3 | 115.5 | 83.5 | 1.38× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 289.0 | 208.2 | 1.39× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 899.9 | 1.39× faster |
| float64 | scalar 1,024 | 116.3 | 83.5 | 1.39× faster |
| negative | 1,024 elements | 434.1 | 311.5 | 1.39× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,514.7 | 6,100.7 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 337.8 | 241.8 | 1.40× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 211,653.2 | 151,104.8 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 7,080.8 | 4,976.5 | 1.42× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,934.0 | 6,273.7 | 1.42× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 331.0 | 232.3 | 1.42× faster |
| Array method: reshape | 3 elements | 169.0 | 118.5 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 7,799.9 | 1.44× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,409.1 | 12,008.9 | 1.45× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 284.2 | 196.0 | 1.45× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 282.5 | 194.8 | 1.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.1 | 7,900.1 | 1.46× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 304.0 | 208.8 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.0 | 228.0 | 1.46× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 286.3 | 192.5 | 1.49× faster |
| zeros | 1,024 elements | 246.4 | 164.9 | 1.49× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,613.9 | 5,745.2 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 251.0 | 166.8 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,332.8 | 4,186.3 | 1.51× faster |
| integer add | 1,024 elements, int64 | 492.5 | 323.1 | 1.52× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,685.4 | 5,663.8 | 1.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.1 | 8,000.1 | 1.54× faster |
| iterable | 1,024 elements | 115.8 | 75.2 | 1.54× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,118.7 | 5,866.2 | 1.55× faster |
| absolute | 1,024 elements | 451.6 | 290.4 | 1.56× faster |
| iterable | 3 elements | 118.3 | 75.7 | 1.56× faster |
| sqrt | 1,024 elements | 630.6 | 402.0 | 1.57× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,600.0 | 8,000.1 | 1.57× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,837.8 | 1,166.5 | 1.58× faster |
| nvarray | 1,024 elements | 248.1 | 157.0 | 1.58× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 949.9 | 600.0 | 1.58× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,580.3 | 3,496.4 | 1.60× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,717.8 | 5,449.2 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| interp.periodic | 1,024 elements | 26,544.7 | 16,483.5 | 1.61× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,462.4 | 5,254.1 | 1.61× faster |
| sin out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 304.5 | 188.7 | 1.61× faster |
| integer operator.add | 1,024 elements, int64 | 495.8 | 306.7 | 1.62× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.0 | 201.5 | 1.63× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,894.9 | 5,443.7 | 1.63× faster |
| frombuffer.writable | 1,024 elements | 169.5 | 103.3 | 1.64× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,126.5 | 9,819.2 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,054.7 | 1,250.8 | 1.64× faster |
| frombuffer.writable | 3 elements | 171.2 | 104.2 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,948.8 | 1,185.9 | 1.64× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 280.3 | 170.5 | 1.64× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,717.7 | 3,471.4 | 1.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,962.5 | 1,191.4 | 1.65× faster |
| nvarray | 3 elements | 135.2 | 82.0 | 1.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,959.8 | 1,185.2 | 1.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,957.8 | 1,183.6 | 1.65× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,395.6 | 5,065.4 | 1.66× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,720.9 | 3,451.2 | 1.66× faster |
| abs | 1,024 elements | 504.2 | 303.5 | 1.66× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 285.0 | 171.5 | 1.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,991.0 | 1,197.3 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| empty | 3 elements | 134.1 | 80.4 | 1.67× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,565.1 | 5,124.0 | 1.67× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 394.5 | 235.5 | 1.68× faster |
| zeros | 3 elements | 135.4 | 80.4 | 1.68× faster |
| arctan2 | 3 elements | 289.6 | 170.7 | 1.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 8,699.9 | 1.70× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,819.6 | 6,348.4 | 1.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,800.0 | 1.70× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 399.8 | 234.5 | 1.70× faster |
| frombuffer | 3 elements | 172.0 | 100.8 | 1.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,299.9 | 1.71× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.3 | 189.2 | 1.71× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.7 | 189.8 | 1.72× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,904.7 | 2,275.2 | 1.72× faster |
| frombuffer | 1,024 elements | 170.8 | 99.5 | 1.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 673.0 | 391.4 | 1.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,300.1 | 8,299.9 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 278.0 | 161.0 | 1.73× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,817.7 | 2,193.3 | 1.74× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,057.4 | 3,472.3 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 945.7 | 541.4 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,973.6 | 2,262.2 | 1.76× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,873.7 | 3,339.0 | 1.76× faster |
| arcsinh | 3 elements | 298.0 | 169.3 | 1.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 7,750.0 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,266.8 | 5,238.5 | 1.77× faster |
| sqrt out | 512 elements | 460.0 | 260.0 | 1.77× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 256.7 | 145.0 | 1.77× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 317.5 | 179.0 | 1.77× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 869.0 | 489.7 | 1.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,599.9 | 1.78× faster |
| sinh | 3 elements | 292.5 | 164.5 | 1.78× faster |
| arctan | 3 elements | 288.7 | 162.3 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 537.5 | 302.0 | 1.78× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,402.6 | 4,693.3 | 1.79× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 870.0 | 1.79× faster |
| add | 1,024 elements | 505.0 | 280.8 | 1.80× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 534.5 | 297.0 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| arcsin | 3 elements | 290.0 | 161.0 | 1.80× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,939.8 | 3,293.2 | 1.80× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 309,841.5 | 171,602.2 | 1.81× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,834.5 | 2,123.3 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 731.6 | 404.7 | 1.81× faster |
| Column-major output: square | 16 × 8, float64, transposed | 342.0 | 189.0 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.2 | 161.8 | 1.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 700.8 | 385.9 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,988.8 | 2,194.7 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 550.0 | 302.4 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,137.1 | 1,173.4 | 1.82× faster |
| log1p | 3 elements | 293.0 | 160.8 | 1.82× faster |
| size | 3 elements | 189.7 | 104.0 | 1.82× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 292.0 | 159.8 | 1.83× faster |
| multiply | 1,024 elements | 504.1 | 275.0 | 1.83× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,136.8 | 1,711.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 311.3 | 169.0 | 1.84× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,425.0 | 773.3 | 1.84× faster |
| Column-major output: add | 16 × 8, float64, transposed | 377.0 | 204.3 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,132.8 | 1,155.5 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 400.8 | 217.0 | 1.85× faster |
| expm1 | 3 elements | 288.3 | 156.0 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,136.7 | 1,155.5 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,304.7 | 4,486.4 | 1.85× faster |
| size | 1,024 elements | 189.5 | 102.3 | 1.85× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 298.7 | 161.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| isscalar | 3 elements | 467.5 | 251.3 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.2 | 425.8 | 1.86× faster |
| log2 | 3 elements | 284.0 | 152.5 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 737.9 | 396.1 | 1.86× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,596.5 | 7,835.0 | 1.86× faster |
| integer remainder | 3 elements, int64 | 267.1 | 143.3 | 1.86× faster |
| empty | 1,024 elements | 162.4 | 86.9 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 658.7 | 352.0 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 846.1 | 452.0 | 1.87× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 400.5 | 213.8 | 1.87× faster |
| exp | 3 elements | 283.3 | 151.2 | 1.87× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 378.5 | 201.8 | 1.88× faster |
| integer mod | 3 elements, int64 | 270.6 | 144.2 | 1.88× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,278.0 | 4,941.7 | 1.88× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 380.0 | 202.3 | 1.88× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,533.0 | 816.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 685.5 | 364.8 | 1.88× faster |
| isscalar | 1,024 elements | 478.8 | 254.7 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 401.0 | 213.3 | 1.88× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,000.0 | 3,184.6 | 1.88× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 966.3 | 512.5 | 1.89× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,834.7 | 2,032.1 | 1.89× faster |
| Array method: prod | 1,024 elements | 1,745.7 | 925.0 | 1.89× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,299.9 | 10,750.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| copysign | 1,024 elements | 791.5 | 418.7 | 1.89× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,922.4 | 2,074.7 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,942.2 | 1,027.3 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 332.2 | 175.7 | 1.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 675.4 | 357.0 | 1.89× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,221.1 | 1,173.8 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.1 | 5,600.0 | 1.89× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 403.0 | 212.8 | 1.89× faster |
| Arguments: searchsorted right | 512 elements | 720.0 | 380.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,015.2 | 535.5 | 1.90× faster |
| log10 | 3 elements | 293.0 | 154.5 | 1.90× faster |
| square | 3 elements | 277.3 | 146.0 | 1.90× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 859.0 | 451.5 | 1.90× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.8 | 170.7 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 848.4 | 444.5 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 783.2 | 410.2 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 808.6 | 423.4 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 824.6 | 431.2 | 1.91× faster |
| 2D vector component-wise division | pre-existing rows | 279.8 | 146.2 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.8 | 171.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 743.0 | 387.5 | 1.92× faster |
| subtract | 1,024 elements | 556.6 | 289.8 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 786.7 | 409.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 402.3 | 208.5 | 1.93× faster |
| log | 3 elements | 287.5 | 149.0 | 1.93× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,705.8 | 4,510.9 | 1.93× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 738.3 | 382.3 | 1.93× faster |
| ones | 1,024 elements | 816.6 | 421.5 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 844.5 | 435.2 | 1.94× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 373.5 | 192.3 | 1.94× faster |
| isinf | 1,024 elements | 457.7 | 235.3 | 1.95× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 548.0 | 281.7 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 732.0 | 376.2 | 1.95× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 742.2 | 380.2 | 1.95× faster |
| divmod | 1,024 elements | 7,977.4 | 4,085.6 | 1.95× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.1 | 1,182.4 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,027.8 | 525.5 | 1.96× faster |
| maximum | 1,024 elements | 505.7 | 258.5 | 1.96× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 742.0 | 379.0 | 1.96× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 744.0 | 380.0 | 1.96× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 375.0 | 191.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,200.0 | 1.96× faster |
| minimum | 1,024 elements | 508.4 | 259.6 | 1.96× faster |
| isnan | 1,024 elements | 459.3 | 234.5 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,070.0 | 546.2 | 1.96× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 10,200.1 | 1.96× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 744.8 | 379.7 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 339.2 | 172.8 | 1.96× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,368.5 | 1,205.7 | 1.96× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 211.5 | 107.5 | 1.97× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,211.5 | 5,690.3 | 1.97× faster |
| right shift | 1,024 elements | 534.8 | 271.4 | 1.97× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 750.0 | 380.5 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,954.3 | 991.0 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 849.2 | 430.1 | 1.97× faster |
| true divide | 1,024 elements | 500.7 | 253.5 | 1.98× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,825.7 | 4,464.5 | 1.98× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,369.9 | 1,198.4 | 1.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,016.4 | 1,019.5 | 1.98× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 940.0 | 1.98× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,248.8 | 1,135.9 | 1.98× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,252.3 | 1,136.3 | 1.98× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,193.2 | 2,619.6 | 1.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,252.0 | 1,135.5 | 1.98× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,258.6 | 1,138.7 | 1.98× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 852.3 | 428.9 | 1.99× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,412.9 | 1,210.5 | 1.99× faster |
| square | 1,024 elements | 463.0 | 231.8 | 2.00× faster |
| divide | 1,024 elements | 508.5 | 254.3 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 703.1 | 351.6 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 512 × 3, float64 | 384.0 | 192.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,499.9 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,309.0 | 1,152.7 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 725.0 | 361.7 | 2.00× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.0 | 141.0 | 2.01× faster |
| full | 1,024 elements | 731.0 | 364.0 | 2.01× faster |
| Array method: flatten | 3 elements | 173.4 | 86.3 | 2.01× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 374,320.2 | 186,259.0 | 2.01× faster |
| Array method: astype | 3 elements | 214.3 | 106.6 | 2.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 390.5 | 194.0 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 688.3 | 341.8 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,414.8 | 1,197.7 | 2.02× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 371.5 | 184.2 | 2.02× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 573.8 | 284.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.1 | 4,900.0 | 2.02× faster |
| Array method: copy | 1,024 elements | 354.6 | 175.5 | 2.02× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,076.6 | 1,027.3 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 716.8 | 353.9 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,403.9 | 1,186.3 | 2.03× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 894.5 | 441.4 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 732.0 | 360.9 | 2.03× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,607.5 | 6,215.2 | 2.03× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,700.5 | 837.5 | 2.03× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,950.8 | 4,403.4 | 2.03× faster |
| squared length | 128 values, packed bool | 211.5 | 104.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,800.0 | 5,300.0 | 2.04× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 365.3 | 179.2 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,450.0 | 5,600.0 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,424.6 | 1,184.4 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 850.8 | 415.6 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,442.2 | 1,192.2 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 705.1 | 343.4 | 2.05× faster |
| logical and | 3 elements | 272.1 | 132.5 | 2.05× faster |
| isfinite | 3 elements | 281.0 | 136.7 | 2.06× faster |
| fmin | 1,024 elements | 571.5 | 278.0 | 2.06× faster |
| Array method: copy | 3 elements | 171.5 | 83.4 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 858.2 | 417.2 | 2.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 683.6 | 332.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,785.9 | 1,352.7 | 2.06× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.8 | 171.7 | 2.06× faster |
| tan | 3 elements | 266.1 | 129.1 | 2.06× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,649.3 | 4,194.2 | 2.06× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,179.3 | 2,506.0 | 2.07× faster |
| Output reuse: copysign | 512 × 3, float64 | 931.3 | 450.0 | 2.07× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,329.2 | 4,022.7 | 2.07× faster |
| Column-major output: add | 16 × 8, int64, transposed | 405.5 | 195.3 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,815.2 | 1,354.7 | 2.08× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 351.3 | 169.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 357.8 | 171.9 | 2.08× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,640.5 | 8,472.0 | 2.08× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 17,071.8 | 8,196.2 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 714.5 | 343.0 | 2.08× faster |
| ndim | 3 elements | 163.7 | 78.5 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,478.5 | 1,187.1 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,650.0 | 5,100.0 | 2.09× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,224.0 | 2,500.6 | 2.09× faster |
| signbit | 3 elements | 280.0 | 134.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 2,008.5 | 960.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 5,400.0 | 2.09× faster |
| isinf | 3 elements | 282.8 | 135.0 | 2.09× faster |
| sin | 3 elements | 253.4 | 120.9 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 610.0 | 2.10× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,922.8 | 8,062.5 | 2.10× faster |
| Output reuse: degrees | 8 × 3, float64 | 228.2 | 108.7 | 2.10× faster |
| ndim | 1,024 elements | 163.8 | 78.0 | 2.10× faster |
| empty like | 3 elements | 231.5 | 110.0 | 2.10× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 370.5 | 176.0 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 416.0 | 197.5 | 2.11× faster |
| Output reuse: signbit | 512 × 3, float64 | 350.3 | 166.3 | 2.11× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 344.3 | 163.3 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,502.0 | 1,185.5 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 296.9 | 140.6 | 2.11× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,047.5 | 969.5 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,512.5 | 5,917.5 | 2.11× faster |
| squeeze | 1 × 16 × 64 | 262.5 | 124.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 362.5 | 171.1 | 2.12× faster |
| fmax | 1,024 elements | 583.0 | 274.8 | 2.12× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 347.0 | 163.5 | 2.12× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 351.3 | 165.5 | 2.12× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 389.7 | 183.5 | 2.12× faster |
| isnan | 3 elements | 287.0 | 135.0 | 2.13× faster |
| Column-major output: less | 16 × 8, float64, transposed | 393.0 | 184.8 | 2.13× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 369.0 | 173.5 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 735.2 | 345.3 | 2.13× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 400.3 | 188.0 | 2.13× faster |
| operator.divmod | 3 elements | 600.5 | 282.0 | 2.13× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 382.8 | 179.7 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,549.2 | 1,196.1 | 2.13× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 410.0 | 192.3 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,451.2 | 1,148.4 | 2.13× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 386.8 | 181.2 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,455.5 | 1,148.4 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 901.6 | 421.1 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 16,978.3 | 7,918.0 | 2.14× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 350.0 | 163.2 | 2.14× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,915.2 | 7,883.8 | 2.15× faster |
| cos | 3 elements | 251.9 | 117.4 | 2.15× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,535.5 | 3,972.0 | 2.15× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 372.2 | 173.2 | 2.15× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 372.0 | 173.0 | 2.15× faster |
| left shift | 1,024 elements | 531.7 | 247.1 | 2.15× faster |
| array | 3 elements | 234.8 | 109.1 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 757.4 | 351.6 | 2.15× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,907.5 | 5,990.2 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 368.7 | 171.1 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 732.0 | 338.3 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 346.0 | 159.5 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 277.3 | 127.8 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,057.0 | 948.0 | 2.17× faster |
| Output reuse: fmax | 512 × 3, float64 | 778.2 | 358.5 | 2.17× faster |
| fromiter | 3 elements | 404.0 | 186.0 | 2.17× faster |
| linspace: dtype=float64 | 512 samples | 3,455.0 | 1,590.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,205.9 | 1,014.8 | 2.17× faster |
| sqrt out | 8 elements | 250.0 | 115.0 | 2.17× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,941.9 | 4,112.2 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,555.5 | 1,174.2 | 2.18× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 382.0 | 175.5 | 2.18× faster |
| operator.floordiv | 3 elements | 296.9 | 136.4 | 2.18× faster |
| Array method: min | 1,024 elements | 515.5 | 236.7 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 740.2 | 339.8 | 2.18× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 402.0 | 184.5 | 2.18× faster |
| hypot | 3 elements | 272.1 | 124.8 | 2.18× faster |
| Output reuse: sign | 512 × 3, float64 | 950.0 | 435.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 360.8 | 165.3 | 2.18× faster |
| Array method: flatten | 1,024 elements | 379.5 | 173.8 | 2.18× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 363.0 | 166.2 | 2.18× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,288.8 | 2,421.0 | 2.18× faster |
| Output reuse: floor divide | 8 × 3, float64 | 594.5 | 272.0 | 2.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 708.6 | 324.2 | 2.19× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 350.0 | 160.0 | 2.19× faster |
| copysign | 3 elements | 317.0 | 144.8 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,564.5 | 1,171.1 | 2.19× faster |
| degrees | 3 elements | 243.1 | 111.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 661.5 | 302.0 | 2.19× faster |
| integer divmod | 3 elements, int64 | 611.6 | 279.0 | 2.19× faster |
| round.decimals | 3 elements | 1,684.5 | 768.2 | 2.19× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 578.0 | 263.5 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.1 | 1,157.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.0 | 1,157.0 | 2.20× faster |
| full like | 1,024 elements | 889.5 | 403.0 | 2.21× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 277.5 | 125.7 | 2.21× faster |
| radians | 3 elements | 253.9 | 114.9 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 699.2 | 316.4 | 2.21× faster |
| arccos | 3 elements | 285.3 | 129.1 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 11,050.0 | 4,999.9 | 2.21× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 364.3 | 164.8 | 2.21× faster |
| integer negative | 1,024 elements, int64 | 424.0 | 191.7 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 747.7 | 337.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 712.9 | 321.9 | 2.21× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,402.5 | 6,949.0 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 712.5 | 321.1 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 709.0 | 319.5 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 703.9 | 317.2 | 2.22× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 277.5 | 125.0 | 2.22× faster |
| Arguments: fromiter count | 8 Python integers | 511.2 | 230.0 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 281.2 | 2.22× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 380.7 | 171.2 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 707.8 | 318.0 | 2.23× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,371.5 | 6,900.0 | 2.23× faster |
| operator.right shift | 1,024 elements | 561.1 | 251.7 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| where(condition): 1d | 8 elements | 290.0 | 130.0 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.1 | 3,000.0 | 2.23× faster |
| fmin.different | 1,024 elements | 557.0 | 249.2 | 2.24× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 399.0 | 178.5 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,541.8 | 1,137.1 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,173.8 | 1,419.5 | 2.24× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 58,765.0 | 26,282.0 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 734.8 | 328.1 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 303.7 | 135.5 | 2.24× faster |
| bitwise xor | 1,024 elements | 482.9 | 215.4 | 2.24× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 335.2 | 149.5 | 2.24× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 622.3 | 277.3 | 2.24× faster |
| shape | 3 elements | 177.5 | 79.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,555.1 | 1,136.3 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,554.7 | 1,135.5 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| integer subtract | 1,024 elements, int64 | 486.2 | 216.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 776.6 | 344.9 | 2.25× faster |
| shape | 1,024 elements | 178.0 | 79.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.9 | 275.8 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 225.5 | 100.0 | 2.25× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 390.0 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 642.2 | 284.4 | 2.26× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 591.0 | 261.5 | 2.26× faster |
| rint | 3 elements | 304.0 | 134.5 | 2.26× faster |
| Output reuse: fmin | 512 × 3, float64 | 845.8 | 374.2 | 2.26× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,277.8 | 2,777.3 | 2.26× faster |
| maximum | 3 elements | 277.0 | 122.4 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,984.8 | 876.6 | 2.26× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 698.0 | 307.8 | 2.27× faster |
| Arguments: astype dtype | 8 × 3, float64 | 249.5 | 110.0 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.3 | 274.2 | 2.27× faster |
| bitwise and | 1,024 elements | 485.8 | 214.0 | 2.27× faster |
| pow | 3 elements | 285.0 | 125.5 | 2.27× faster |
| ones like | 1,024 elements | 1,012.0 | 445.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,225.8 | 979.3 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,900.1 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.4 | 293.4 | 2.28× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,009.0 | 442.8 | 2.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 748.0 | 328.1 | 2.28× faster |
| invert | 3 elements | 246.0 | 107.9 | 2.28× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 809.5 | 355.0 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 771.5 | 338.3 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 701.2 | 307.4 | 2.28× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 390.0 | 2.28× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 287.8 | 126.0 | 2.28× faster |
| power | 3 elements | 286.5 | 125.4 | 2.28× faster |
| bitwise not | 3 elements | 246.3 | 107.8 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 712.5 | 311.7 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 714.5 | 312.5 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,248.4 | 983.2 | 2.29× faster |
| result type | 1,024 elements | 153.8 | 67.2 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 667.2 | 291.4 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,040.2 | 891.0 | 2.29× faster |
| result type | 3 elements | 153.5 | 67.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,400.0 | 2.29× faster |
| rad2deg | 3 elements | 253.4 | 110.5 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 249.6 | 108.8 | 2.29× faster |
| nanmax | 1,024 elements, finite/NaN | 2,239.5 | 976.0 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 278.4 | 121.3 | 2.30× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 932.0 | 406.0 | 2.30× faster |
| trunc | 1,024 elements | 466.3 | 203.0 | 2.30× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,588.0 | 6,349.0 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,396.5 | 1,043.0 | 2.30× faster |
| floor | 1,024 elements | 429.7 | 186.9 | 2.30× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 412.0 | 179.2 | 2.30× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,164.0 | 3,550.2 | 2.30× faster |
| around.decimals | 3 elements | 1,627.5 | 707.2 | 2.30× faster |
| integer multiply | 1,024 elements, int64 | 824.4 | 358.1 | 2.30× faster |
| operator.left shift | 1,024 elements | 536.2 | 232.5 | 2.31× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,058.0 | 1,325.5 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 574.0 | 248.5 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 436.1 | 188.6 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,730.1 | 1,180.5 | 2.31× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,580.8 | 1,115.1 | 2.31× faster |
| invert | 1,024 elements | 439.9 | 190.0 | 2.32× faster |
| reshape | 1,024 elements | 466.3 | 201.3 | 2.32× faster |
| deg2rad | 3 elements | 252.8 | 109.1 | 2.32× faster |
| trunc | 3 elements | 285.7 | 123.0 | 2.32× faster |
| Arguments: interp period | 512 elements | 11,685.0 | 5,030.0 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 757.0 | 325.8 | 2.32× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,440.0 | 1,050.0 | 2.32× faster |
| bitwise or | 1,024 elements | 494.7 | 212.8 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 726.6 | 312.5 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 430.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 718.0 | 308.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 586.8 | 252.2 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,653.1 | 1,140.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 564.5 | 242.5 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,732.4 | 1,173.4 | 2.33× faster |
| minimum | 3 elements | 271.9 | 116.6 | 2.33× faster |
| integer negative | 3 elements, int64 | 252.8 | 108.4 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,399.9 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,391.4 | 1,024.6 | 2.33× faster |
| signbit | 1,024 elements | 440.0 | 188.5 | 2.33× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,320.5 | 1,850.5 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,331.2 | 1,425.0 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 608.6 | 260.2 | 2.34× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,045.0 | 1,300.0 | 2.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,860.0 | 6,770.0 | 2.34× faster |
| isfinite | 1,024 elements | 447.5 | 191.0 | 2.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 321.0 | 137.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 6,700.1 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 440.8 | 188.1 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,550.0 | 4,500.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,299.9 | 6,950.0 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,754.3 | 1,174.2 | 2.35× faster |
| Array method: max | 1,024 elements | 544.1 | 231.9 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,100.0 | 6,850.0 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 663.7 | 282.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 249.4 | 105.9 | 2.36× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 592.5 | 251.5 | 2.36× faster |
| integer operator.negative | 1,024 elements, int64 | 443.2 | 188.1 | 2.36× faster |
| transpose | 16 × 64 | 294.7 | 125.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,678.1 | 711.3 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,049.9 | 6,799.9 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 280.5 | 2.36× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,907.0 | 3,768.9 | 2.36× faster |
| empty like | 1,024 elements | 258.8 | 109.5 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,600.0 | 2.36× faster |
| transpose | 1 × 3 | 295.0 | 124.8 | 2.36× faster |
| sqrt | 3 elements | 240.9 | 101.9 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,994.9 | 843.8 | 2.36× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,419.8 | 6,941.0 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 430.1 | 181.8 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,341.0 | 1,409.3 | 2.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 217.0 | 91.5 | 2.37× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 610.2 | 257.2 | 2.37× faster |
| where(condition): 2d | 8 × 2 | 475.0 | 200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,749.6 | 1,154.7 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 235.5 | 2.38× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,674.7 | 6,997.8 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.1 | 4,400.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,750.0 | 6,599.9 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,760.2 | 1,154.7 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,475.0 | 5,218.2 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.8 | 278.9 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 353.5 | 147.7 | 2.39× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,253.5 | 10,544.3 | 2.39× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 380,159.3 | 158,649.0 | 2.40× faster |
| prod | 1,024 elements | 2,171.7 | 906.2 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.2 | 281.2 | 2.40× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 418,144.8 | 174,264.0 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 564.5 | 235.2 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 662.1 | 275.8 | 2.40× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 618.8 | 257.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 535.0 | 222.5 | 2.40× faster |
| logical xor | 3 elements | 278.8 | 115.9 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| integer minimum | 3 elements, int64 | 281.1 | 116.8 | 2.41× faster |
| isclose | 1,024 elements | 11,044.5 | 4,585.5 | 2.41× faster |
| round.decimals | 1,024 elements | 2,197.0 | 912.0 | 2.41× faster |
| integer maximum | 3 elements, int64 | 267.4 | 111.0 | 2.41× faster |
| integer absolute | 3 elements, int64 | 243.8 | 101.2 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.7 | 236.7 | 2.41× faster |
| fmin | 3 elements | 331.2 | 137.3 | 2.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 700.0 | 290.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 903.9 | 374.2 | 2.42× faster |
| integer abs | 3 elements, int64 | 244.8 | 101.2 | 2.42× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,343.2 | 3,448.7 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 607.0 | 250.8 | 2.42× faster |
| Output reuse: add | 512 × 3, float64 | 597.3 | 246.2 | 2.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,810.0 | 6,515.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 732.0 | 301.6 | 2.43× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 243.0 | 2.43× faster |
| ceil | 1,024 elements | 441.9 | 181.9 | 2.43× faster |
| around.decimals | 1,024 elements | 2,182.5 | 898.3 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,700.1 | 4,400.0 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 234.4 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.1 | 4,800.0 | 2.44× faster |
| Array protocol: unpickle | 3 int64 elements | 2,037.7 | 835.9 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 3,999.7 | 1,640.3 | 2.44× faster |
| count nonzero | 3 elements | 235.0 | 96.2 | 2.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 353.3 | 144.5 | 2.44× faster |
| fmax | 3 elements | 328.5 | 134.3 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 571.5 | 233.6 | 2.45× faster |
| integer greater | 1,024 elements, int64 | 450.4 | 184.0 | 2.45× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.6 | 227.3 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,000.0 | 4,900.0 | 2.45× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 1,330.0 | 2.45× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 418.7 | 170.7 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 513.0 | 209.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,400.0 | 2.45× faster |
| where | 1,024 elements | 1,159.6 | 472.4 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 750.8 | 305.5 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 228.1 | 2.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 599.6 | 243.8 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.3 | 228.1 | 2.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 765.6 | 310.9 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 569.5 | 231.2 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 562.9 | 228.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 569.2 | 231.0 | 2.46× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 559.7 | 227.0 | 2.47× faster |
| floor divide | 3 elements | 290.1 | 117.6 | 2.47× faster |
| integer less equal | 1,024 elements, int64 | 456.9 | 185.1 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 565.2 | 228.9 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 398.3 | 161.0 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 739.5 | 298.8 | 2.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.9 | 227.3 | 2.48× faster |
| Arguments: bincount weights | 512 elements | 1,140.0 | 460.0 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 466.7 | 188.2 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 570.3 | 229.7 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 558.7 | 225.0 | 2.48× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 727.3 | 292.8 | 2.48× faster |
| logical or | 3 elements | 271.2 | 109.1 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 249.2 | 2.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 430.0 | 2.49× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.6 | 228.1 | 2.49× faster |
| fabs | 3 elements | 280.8 | 112.8 | 2.49× faster |
| operator.xor | 1,024 elements | 503.3 | 202.1 | 2.49× faster |
| bitwise not | 1,024 elements | 459.4 | 184.3 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.5 | 249.2 | 2.49× faster |
| integer operator.power | 1,024 elements, int64 | 1,359.3 | 544.6 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 573.4 | 229.7 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 761.7 | 304.7 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,999.9 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 601.6 | 240.6 | 2.50× faster |
| Output reuse: sign | 8 × 3, float64 | 221.3 | 88.5 | 2.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 601.0 | 240.3 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,868.8 | 1,146.9 | 2.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 603.7 | 241.3 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.9 | 227.3 | 2.51× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.3 | 230.1 | 2.51× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.2 | 159.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,300.0 | 4,899.9 | 2.51× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 450.0 | 2.51× faster |
| negative | 3 elements | 251.2 | 100.0 | 2.51× faster |
| integer operator.multiply | 1,024 elements, int64 | 807.9 | 321.5 | 2.51× faster |
| sign | 3 elements | 251.6 | 100.1 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,016.4 | 1,200.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.8 | 215.5 | 2.51× faster |
| integer less | 1,024 elements, int64 | 462.3 | 183.8 | 2.52× faster |
| remainder | 1,024 elements | 7,546.2 | 2,999.0 | 2.52× faster |
| bincount | 3 elements | 293.2 | 116.3 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 223.4 | 2.52× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.4 | 227.3 | 2.52× faster |
| integer positive | 3 elements, int64 | 242.2 | 96.0 | 2.52× faster |
| frombuffer.offset | 3 elements | 345.8 | 137.0 | 2.52× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 512.0 | 202.8 | 2.52× faster |
| integer greater equal | 1,024 elements, int64 | 460.9 | 182.5 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 346.5 | 137.2 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 573.3 | 227.0 | 2.53× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.8 | 203.3 | 2.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.8 | 227.7 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 534.2 | 211.0 | 2.53× faster |
| linspace: dtype=bool | 512 samples | 3,950.0 | 1,560.0 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 568.5 | 224.5 | 2.53× faster |
| abs | 3 elements | 268.0 | 105.8 | 2.53× faster |
| bitwise invert | 1,024 elements | 465.4 | 183.7 | 2.53× faster |
| reshape | 3 elements | 481.7 | 190.0 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 223.4 | 2.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,640.0 | 6,560.0 | 2.54× faster |
| integer operator.subtract | 1,024 elements, int64 | 512.4 | 201.9 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| concatenate | 3 elements | 556.3 | 219.0 | 2.54× faster |
| unravel index | 3 elements | 683.5 | 269.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 788.3 | 310.2 | 2.54× faster |
| absolute | 3 elements | 270.9 | 106.6 | 2.54× faster |
| operator.divmod | 1,024 elements | 2,143.2 | 843.2 | 2.54× faster |
| integer equal | 1,024 elements, int64 | 465.3 | 183.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,891.4 | 1,136.7 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,539.5 | 3,351.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,896.1 | 1,135.9 | 2.55× faster |
| Arguments: bincount weights | 8 elements | 368.8 | 144.5 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,000.0 | 4,700.0 | 2.55× faster |
| bool | scalar 1,024 | 206.3 | 80.8 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 618.8 | 242.2 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.0 | 450.0 | 2.56× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,150.0 | 450.0 | 2.56× faster |
| bool | scalar 3 | 206.3 | 80.7 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 386.3 | 151.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,008.6 | 1,174.2 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 205.8 | 80.2 | 2.57× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,389.2 | 6,774.8 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,007.0 | 1,171.5 | 2.57× faster |
| mod | 1,024 elements | 7,924.0 | 3,082.8 | 2.57× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,882.5 | 6,175.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,567.6 | 997.7 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,481.2 | 575.5 | 2.57× faster |
| logical not | 3 elements | 246.2 | 95.5 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,066.4 | 801.2 | 2.58× faster |
| Arguments: tobytes order | 8 × 3, float64 | 254.2 | 98.5 | 2.58× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.4 | 177.9 | 2.58× faster |
| Output reuse: isnan | 8 × 3, float64 | 216.0 | 83.5 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 460.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,057.4 | 1,181.2 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 849.9 | 2.59× faster |
| divide | 3 elements | 259.8 | 100.3 | 2.59× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,762.8 | 3,381.2 | 2.59× faster |
| positive | 3 elements | 254.8 | 98.3 | 2.59× faster |
| column stack | 1,024 elements | 2,404.0 | 925.8 | 2.60× faster |
| rint | 1,024 elements | 571.5 | 220.0 | 2.60× faster |
| Output reuse: isinf | 8 × 3, float64 | 217.0 | 83.5 | 2.60× faster |
| subtract | 3 elements | 268.2 | 103.1 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 761.3 | 292.6 | 2.60× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,802.3 | 692.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,010.5 | 1,155.5 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,299.9 | 2,800.0 | 2.61× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 30,139.0 | 11,550.5 | 2.61× faster |
| integer operator.positive | 1,024 elements, int64 | 454.9 | 174.2 | 2.61× faster |
| Output reuse: signbit | 8 × 3, float64 | 210.5 | 80.5 | 2.61× faster |
| integer divmod | 1,024 elements, int64 | 1,990.4 | 761.0 | 2.62× faster |
| Array protocol: pickle | 3 int64 elements | 3,389.1 | 1,295.7 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,492.5 | 570.5 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,999.9 | 2.62× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,435.0 | 5,515.0 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 660.9 | 252.3 | 2.62× faster |
| concatenate | 1,024 elements | 989.5 | 377.7 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.4 | 257.8 | 2.62× faster |
| integer remainder | 1,024 elements, int64 | 1,422.4 | 542.2 | 2.62× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,811.7 | 3,355.1 | 2.63× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 578.3 | 219.7 | 2.63× faster |
| diagonal | 1 × 3 | 468.7 | 178.0 | 2.63× faster |
| normalize | 1,024 elements | 2,008.2 | 760.7 | 2.64× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,620.5 | 3,263.2 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,776.2 | 671.9 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 898.8 | 339.8 | 2.65× faster |
| integer floor divide | 1,024 elements, int64 | 1,416.0 | 535.3 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 666.4 | 251.6 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,010.9 | 1,136.7 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 251.7 | 95.0 | 2.65× faster |
| Output reuse: abs | 8 × 3, float64 | 215.5 | 81.3 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,222.3 | 837.1 | 2.65× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,470.0 | 930.0 | 2.66× faster |
| true divide | 3 elements | 266.7 | 100.4 | 2.66× faster |
| Output reuse: rint | 8 × 3, float64 | 205.7 | 77.3 | 2.66× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 14,948.0 | 5,611.5 | 2.66× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place left shift | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: floor | 8 × 3, float64 | 212.0 | 79.5 | 2.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 586.0 | 219.7 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 570.0 | 213.5 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 630.1 | 235.2 | 2.68× faster |
| Output reuse: negative | 8 × 3, float64 | 215.2 | 80.3 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 498.4 | 185.9 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 778.1 | 290.2 | 2.68× faster |
| integer not equal | 1,024 elements, int64 | 495.9 | 184.6 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,055.1 | 1,137.1 | 2.69× faster |
| add | 3 elements | 267.8 | 99.6 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,052.3 | 1,134.8 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 631.3 | 234.4 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.8 | 185.9 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,060.5 | 1,135.9 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 5,900.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 5,900.0 | 2.69× faster |
| linspace: dtype=int64 | 512 samples | 4,330.0 | 1,605.0 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.0 | 232.4 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 626.6 | 232.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,070.3 | 1,136.7 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,456.2 | 1,278.9 | 2.70× faster |
| diagonal | 32 × 32 | 482.0 | 178.3 | 2.70× faster |
| Output reuse: invert | 8 × 3, int64 | 211.0 | 78.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.7 | 211.7 | 2.71× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 883.5 | 326.5 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 630.1 | 232.8 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 258.6 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.4 | 233.6 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 569.9 | 210.2 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 211.7 | 2.71× faster |
| fliplr | 3 elements | 286.7 | 105.7 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| bitwise invert | 3 elements | 307.8 | 113.3 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.1 | 231.2 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.1 | 231.2 | 2.72× faster |
| multiply | 3 elements | 265.9 | 97.8 | 2.72× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,601.7 | 3,162.7 | 2.72× faster |
| Output reuse: trunc | 8 × 3, float64 | 212.3 | 78.0 | 2.72× faster |
| integer operator.negative | 3 elements, int64 | 261.4 | 96.0 | 2.72× faster |
| ceil | 3 elements | 250.3 | 91.7 | 2.73× faster |
| Array method: all | 1,024 elements | 1,185.7 | 434.2 | 2.73× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,673.4 | 3,170.2 | 2.74× faster |
| fliplr | 1,024 elements | 289.2 | 105.7 | 2.74× faster |
| greater | 3 elements | 277.5 | 101.4 | 2.74× faster |
| atleast 1d | 1,024 elements | 240.3 | 87.8 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 638.3 | 232.8 | 2.74× faster |
| atleast 2d | 3 elements | 410.0 | 149.5 | 2.74× faster |
| arange | 1,024 elements | 520.8 | 189.8 | 2.74× faster |
| integer operator.less | 1,024 elements, int64 | 486.6 | 177.3 | 2.74× faster |
| Array method: max | 3 elements | 413.6 | 150.7 | 2.74× faster |
| floor | 3 elements | 258.1 | 93.9 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 521.9 | 189.8 | 2.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,299.9 | 1,200.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,198.0 | 1,162.9 | 2.75× faster |
| integer greater | 3 elements, int64 | 273.3 | 99.3 | 2.75× faster |
| Output reuse: positive | 8 × 3, float64 | 216.5 | 78.5 | 2.76× faster |
| integer operator.greater | 1,024 elements, int64 | 475.5 | 172.3 | 2.76× faster |
| atleast 1d | 3 elements | 241.5 | 87.5 | 2.76× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 593.0 | 214.5 | 2.76× faster |
| integer mod | 1,024 elements, int64 | 1,413.0 | 510.7 | 2.77× faster |
| operator.floordiv | 1,024 elements | 1,442.9 | 521.5 | 2.77× faster |
| integer not equal | 3 elements, int64 | 269.5 | 97.4 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,143.4 | 1,135.9 | 2.77× faster |
| atleast 2d | 1,024 elements | 414.0 | 149.2 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,499.9 | 900.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,499.9 | 900.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.5 | 232.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,400.0 | 5,900.0 | 2.78× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,780.0 | 1,000.0 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 649.2 | 232.8 | 2.79× faster |
| fmin.different | 3 elements | 300.7 | 107.7 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 5,599.9 | 2.79× faster |
| copy | 1,024 elements | 533.0 | 190.7 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,500.0 | 5,900.0 | 2.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 211.8 | 75.7 | 2.80× faster |
| integer add | 3 elements, int64 | 264.0 | 94.3 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 266.6 | 95.2 | 2.80× faster |
| integer less equal | 3 elements, int64 | 265.3 | 94.7 | 2.80× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,238.5 | 1,869.5 | 2.80× faster |
| 3D vector unary plus | pre-existing rows | 261.6 | 93.2 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,898.0 | 675.4 | 2.81× faster |
| integer operator.greater equal | 1,024 elements, int64 | 496.3 | 176.6 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,523.0 | 897.7 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 238.3 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 799.9 | 2.81× faster |
| Array method: min | 3 elements | 410.2 | 145.8 | 2.81× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,166.5 | 1,125.3 | 2.81× faster |
| bitwise xor | 3 elements | 268.2 | 95.3 | 2.81× faster |
| unravel index | 1,024 elements | 2,109.3 | 747.7 | 2.82× faster |
| outer | 1,024 elements | 7,203.7 | 2,551.7 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,510.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,700.0 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 603.5 | 213.3 | 2.83× faster |
| 2D vector addition | indexed row, tuple as right operand | 562.9 | 198.9 | 2.83× faster |
| 2D vector unary plus | pre-existing rows | 264.0 | 93.1 | 2.84× faster |
| integer operator.equal | 1,024 elements, int64 | 483.5 | 170.3 | 2.84× faster |
| sign | 1,024 elements | 961.3 | 338.5 | 2.84× faster |
| greater equal | 3 elements | 280.6 | 98.8 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.3 | 92.0 | 2.84× faster |
| not equal | 3 elements | 274.4 | 96.6 | 2.84× faster |
| integer subtract | 3 elements, int64 | 264.2 | 93.0 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,374.3 | 1,183.2 | 2.85× faster |
| less | 3 elements | 273.5 | 95.9 | 2.85× faster |
| matmul | 1,024 elements | 934.9 | 327.7 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| equal | 3 elements | 275.2 | 96.2 | 2.86× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,030.0 | 360.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,299.9 | 2,199.9 | 2.86× faster |
| left shift | 3 elements | 263.5 | 92.0 | 2.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 370.0 | 2.86× faster |
| diag | 32 elements | 1,018.0 | 354.8 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 693.3 | 241.5 | 2.87× faster |
| integer equal | 3 elements, int64 | 271.6 | 94.5 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,400.0 | 5,699.9 | 2.88× faster |
| arange | 3 elements | 314.8 | 109.4 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 670.3 | 232.8 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,135.2 | 741.4 | 2.88× faster |
| bitwise or | 3 elements | 266.5 | 92.4 | 2.88× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 639.7 | 221.7 | 2.89× faster |
| allclose | 1,024 elements | 12,210.3 | 4,228.0 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 256.2 | 88.7 | 2.89× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,256.3 | 1,819.5 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| less equal | 3 elements | 277.1 | 95.9 | 2.89× faster |
| integer less | 3 elements, int64 | 273.1 | 94.5 | 2.89× faster |
| sort | 1,024 elements, non-monotonic, repeated | 12,014.8 | 4,156.5 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,961.7 | 677.7 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,133.6 | 735.9 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 676.6 | 233.2 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.5 | 233.6 | 2.90× faster |
| integer greater equal | 3 elements, int64 | 273.9 | 94.3 | 2.90× faster |
| nonzero | 3 elements | 414.0 | 142.3 | 2.91× faster |
| squeeze | 1 × 3 | 285.5 | 98.0 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 350.0 | 2.91× faster |
| right shift | 3 elements | 265.5 | 91.0 | 2.92× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,018.0 | 61,297.2 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,189.5 | 60,956.0 | 2.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,505.8 | 515.0 | 2.92× faster |
| flip | 1,024 elements | 367.0 | 125.5 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 683.2 | 233.6 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 232.4 | 2.92× faster |
| integer operator.less equal | 1,024 elements, int64 | 500.5 | 171.1 | 2.93× faster |
| integer multiply | 3 elements, int64 | 271.9 | 92.9 | 2.93× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,183.3 | 1,087.0 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 680.1 | 232.0 | 2.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 565.7 | 192.9 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.8 | 232.8 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 4,499.9 | 2.93× faster |
| intp | scalar 1,024 | 232.0 | 79.0 | 2.94× faster |
| flip | 3 elements | 369.5 | 125.8 | 2.94× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,897.7 | 3,708.8 | 2.94× faster |
| bitwise and | 3 elements | 271.8 | 92.5 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 671.5 | 228.5 | 2.94× faster |
| intp | scalar 3 | 232.5 | 79.0 | 2.94× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,590.0 | 540.0 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.2 | 228.9 | 2.95× faster |
| linspace: endpoint=False | 512 samples | 3,010.0 | 1,020.0 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 265.1 | 89.8 | 2.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 667.2 | 226.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 675.8 | 228.9 | 2.95× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 657.0 | 222.3 | 2.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 592.1 | 200.0 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 652.5 | 220.2 | 2.96× faster |
| int64 | scalar 3 | 233.3 | 78.7 | 2.96× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,125.7 | 1,389.5 | 2.97× faster |
| Output reuse: fmax | 8 × 3, float64 | 384.0 | 129.3 | 2.97× faster |
| eye | 32 × 32 | 1,058.3 | 356.0 | 2.97× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,392.6 | 3,495.7 | 2.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 665.2 | 223.5 | 2.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,300.0 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 739.8 | 248.5 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.1 | 2,250.0 | 2.98× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,255.8 | 1,761.8 | 2.98× faster |
| 3D vector negation | pre-existing rows | 275.6 | 92.3 | 2.99× faster |
| logical and | 1,024 elements | 1,029.1 | 344.6 | 2.99× faster |
| int64 | scalar 1,024 | 234.5 | 78.5 | 2.99× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 583.7 | 195.3 | 2.99× faster |
| integer pow | 3 elements, int64 | 290.4 | 97.0 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.5 | 227.3 | 2.99× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,684.5 | 7,575.8 | 2.99× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,328.9 | 1,110.2 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 899.9 | 300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,099.9 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,699.9 | 900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 587.8 | 195.9 | 3.00× faster |
| integer pow | 1,024 elements, int64 | 1,406.1 | 468.6 | 3.00× faster |
| Array method: any | 3 elements | 787.5 | 262.3 | 3.00× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 14,037.8 | 4,673.8 | 3.00× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 16,337.0 | 5,437.5 | 3.00× faster |
| integer power | 3 elements, int64 | 291.3 | 96.8 | 3.01× faster |
| diag | 3 elements | 793.5 | 263.3 | 3.01× faster |
| Output reuse: fabs | 8 × 3, float64 | 237.5 | 78.8 | 3.01× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,954.2 | 2,969.1 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.0 | 228.9 | 3.02× faster |
| Output reuse: right shift | 512 × 3, int64 | 673.2 | 223.0 | 3.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 564.6 | 187.0 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 14,021.5 | 4,643.5 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 422.3 | 139.8 | 3.02× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,450.0 | 1,140.0 | 3.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 586.9 | 193.9 | 3.03× faster |
| Array method: sum | 1,024 elements | 600.8 | 198.4 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,026.2 | 998.4 | 3.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 703.5 | 231.2 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,699.9 | 2,200.0 | 3.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 702.0 | 230.5 | 3.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 4,300.0 | 3.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 4,300.0 | 3.05× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,999.5 | 983.2 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,112.5 | 692.2 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,195.3 | 718.8 | 3.05× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,955.0 | 7,496.0 | 3.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 589.6 | 192.5 | 3.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,434.4 | 1,121.1 | 3.06× faster |
| linalg.norm | 1,024 elements | 1,302.1 | 424.8 | 3.07× faster |
| integer operator.not equal | 1,024 elements, int64 | 526.1 | 171.6 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 4,399.9 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 702.0 | 228.5 | 3.07× faster |
| remainder | 3 elements | 289.4 | 94.1 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| eye | 2 × 2 | 762.5 | 247.8 | 3.08× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 430.5 | 139.8 | 3.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,250.0 | 4,300.0 | 3.08× faster |
| Array method: prod | 3 elements | 489.7 | 158.8 | 3.08× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 830.7 | 269.2 | 3.09× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,913.3 | 3,211.8 | 3.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,020.8 | 1,302.5 | 3.09× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,741.2 | 9,308.8 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,199.9 | 3.09× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,521.2 | 815.5 | 3.09× faster |
| Output reuse: fmin | 8 × 3, float64 | 383.5 | 124.0 | 3.09× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,629.0 | 8,590.2 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| clip | 1,024 elements | 2,009.4 | 647.7 | 3.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 587.3 | 188.9 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,402.0 | 1,093.0 | 3.11× faster |
| Output reuse: remainder | 8 × 3, float64 | 596.2 | 191.5 | 3.11× faster |
| mod | 3 elements | 315.4 | 101.2 | 3.12× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 567.0 | 181.9 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,307.0 | 739.8 | 3.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 4,100.0 | 3.12× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,654.4 | 6,294.0 | 3.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 698.0 | 223.4 | 3.12× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 423.4 | 135.2 | 3.13× faster |
| Output reuse: add | 8 × 3, float64 | 376.0 | 120.0 | 3.13× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,890.3 | 1,879.3 | 3.13× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,852.2 | 3,461.2 | 3.14× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,867.0 | 593.8 | 3.14× faster |
| random.rand | 1,024 elements | 3,880.5 | 1,232.8 | 3.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 610.7 | 194.0 | 3.15× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,851.2 | 587.8 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,000.0 | 3.15× faster |
| count nonzero | 128 values, packed bool | 221.0 | 70.0 | 3.16× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 17,149.7 | 5,430.8 | 3.16× faster |
| isclose | 128 × 128, strided int64, broadcast column | 55,575.3 | 17,593.7 | 3.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 4,300.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.6 | 221.1 | 3.16× faster |
| Array method: astype | 1,024 elements | 667.2 | 210.7 | 3.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 4,200.0 | 3.17× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 21,041.5 | 6,643.2 | 3.17× faster |
| Output reuse: divide | 8 × 3, float64 | 374.2 | 118.0 | 3.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 586.3 | 184.6 | 3.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 698.0 | 219.5 | 3.18× faster |
| integer power | 1,024 elements, int64 | 1,483.6 | 466.5 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 4,400.0 | 3.18× faster |
| floor divide | 1,024 elements | 7,528.0 | 2,356.1 | 3.20× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,925.1 | 6,235.0 | 3.20× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 459.0 | 143.5 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 250.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,013.3 | 628.9 | 3.20× faster |
| 2D vector subtraction | existing row, tuple as right operand | 476.4 | 148.7 | 3.20× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 841.5 | 262.0 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 285.6 | 88.7 | 3.22× faster |
| random.rand | 3 elements | 444.7 | 137.8 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.1 | 2,200.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.1 | 2,200.0 | 3.23× faster |
| squared distance | 1,024 elements | 1,500.4 | 464.9 | 3.23× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 479.3 | 148.4 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 505.4 | 156.3 | 3.23× faster |
| 2D vector negation | pre-existing rows | 280.8 | 86.8 | 3.24× faster |
| 3D vector addition | pre-existing rows | 289.3 | 89.4 | 3.24× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,364.0 | 730.5 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 4,200.0 | 3.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 630.0 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 14,250.0 | 4,400.0 | 3.24× faster |
| matmul | 3 elements | 502.8 | 155.1 | 3.24× faster |
| 3D vector addition | existing row, tuple as right operand | 490.5 | 151.3 | 3.24× faster |
| 2D vector addition | pre-existing rows | 286.4 | 88.2 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 739.1 | 227.3 | 3.25× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 473.2 | 145.5 | 3.25× faster |
| 2D vector addition | existing row, tuple as right operand | 471.1 | 144.7 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 4,300.0 | 3.26× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 480.7 | 147.5 | 3.26× faster |
| linalg.det | 32 × 32 | 6,431.2 | 1,972.4 | 3.26× faster |
| 3D vector component-wise multiplication | pre-existing rows | 290.6 | 89.1 | 3.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 374.5 | 114.5 | 3.27× faster |
| Output reuse: multiply | 8 × 3, float64 | 376.2 | 115.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,323.4 | 710.2 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 738.7 | 225.8 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,199.9 | 2,200.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 3D vector addition | indexed row, tuple as left operand | 618.7 | 189.0 | 3.27× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 633.5 | 193.3 | 3.28× faster |
| operator.left shift | 3 elements | 280.6 | 85.6 | 3.28× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,115.0 | 340.0 | 3.28× faster |
| determinant | 32 × 32 | 6,458.0 | 1,968.1 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,800.0 | 4,200.0 | 3.29× faster |
| 2D vector component-wise multiplication | pre-existing rows | 288.9 | 87.9 | 3.29× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 843.0 | 255.5 | 3.30× faster |
| greater equal | 1,024 elements | 604.8 | 183.3 | 3.30× faster |
| less equal | 1,024 elements | 608.1 | 184.3 | 3.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,299.9 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,599.9 | 2,000.0 | 3.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 495.7 | 150.0 | 3.30× faster |
| greater | 1,024 elements | 608.8 | 184.2 | 3.31× faster |
| operator.matmul | 1,024 elements | 956.3 | 289.0 | 3.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,450.0 | 740.0 | 3.31× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 467.0 | 141.0 | 3.31× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,385.0 | 720.0 | 3.31× faster |
| not equal | 1,024 elements | 610.0 | 183.9 | 3.32× faster |
| copy | 3 elements | 347.3 | 104.7 | 3.32× faster |
| variable-count repeat | 512 elements, float64, contiguous | 11,300.0 | 3,400.0 | 3.32× faster |
| 3D vector subtraction | pre-existing rows | 300.6 | 90.4 | 3.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 965.0 | 290.0 | 3.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 376.7 | 113.2 | 3.33× faster |
| sort | 3 elements, non-monotonic | 736.0 | 221.0 | 3.33× faster |
| logical or | 1,024 elements | 1,027.5 | 308.4 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| Arguments: searchsorted right | 8 elements | 647.3 | 194.0 | 3.34× faster |
| less | 1,024 elements | 608.4 | 182.1 | 3.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 4,100.0 | 3.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,700.0 | 3,500.0 | 3.34× faster |
| 3D vector component-wise division | pre-existing rows | 283.5 | 84.8 | 3.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,014.8 | 1,199.0 | 3.35× faster |
| Output reuse: isfinite | 8 × 3, float64 | 283.3 | 84.5 | 3.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,699.9 | 3.35× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 310.0 | 3.35× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,750.0 | 3,499.9 | 3.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.0 | 200.8 | 3.36× faster |
| cumprod | 1,024 elements | 4,294.8 | 1,277.5 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,959.4 | 582.8 | 3.36× faster |
| integer operator.subtract | 3 elements, int64 | 281.8 | 83.8 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| array equiv | 3 elements | 1,128.5 | 335.0 | 3.37× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,170.0 | 347.3 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,250.0 | 2,150.0 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 687.9 | 203.9 | 3.37× faster |
| count nonzero | 1,024 elements | 596.0 | 176.5 | 3.38× faster |
| repeat | 1,024 elements | 1,760.8 | 521.2 | 3.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 961.3 | 284.5 | 3.38× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 621.8 | 183.9 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,994.9 | 589.8 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.2 | 199.2 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: round | 512 × 3, float64 | 862.0 | 253.8 | 3.40× faster |
| count nonzero | 16,384 values, packed bool | 833.5 | 245.2 | 3.40× faster |
| integer true divide | 3 elements, int64 | 567.3 | 166.8 | 3.40× faster |
| integer operator.multiply | 3 elements, int64 | 283.2 | 83.2 | 3.40× faster |
| column stack | 3 elements | 1,521.2 | 446.5 | 3.41× faster |
| diff | 3 elements | 1,339.5 | 393.0 | 3.41× faster |
| equal | 1,024 elements | 626.8 | 183.8 | 3.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,038.3 | 597.7 | 3.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| diff | 1,024 elements | 1,596.5 | 467.5 | 3.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 786.2 | 229.5 | 3.43× faster |
| ix  | 3 elements | 1,522.3 | 444.1 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,199.9 | 2,100.0 | 3.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 507.2 | 147.8 | 3.43× faster |
| integer operator.equal | 3 elements, int64 | 288.5 | 84.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,680.0 | 1,360.0 | 3.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,375.0 | 690.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| variable-count repeat | 512 elements, int64, contiguous | 11,400.0 | 3,300.0 | 3.45× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,461.0 | 422.5 | 3.46× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,540.0 | 2,180.0 | 3.46× faster |
| Arguments: unique equal nan | 512 elements | 7,790.0 | 2,250.0 | 3.46× faster |
| operator.right shift | 3 elements | 279.8 | 80.7 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,599.9 | 1,900.0 | 3.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,624.6 | 755.5 | 3.47× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,034.4 | 6,917.7 | 3.47× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 680.8 | 195.7 | 3.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 286.0 | 82.1 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,207.4 | 920.3 | 3.49× faster |
| random.uniform | 1,024 elements | 4,908.7 | 1,405.2 | 3.49× faster |
| squared length | 16,384 values, packed bool | 791.3 | 226.5 | 3.49× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 810.0 | 231.8 | 3.49× faster |
| integer operator.not equal | 3 elements, int64 | 286.9 | 82.1 | 3.49× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 644.5 | 184.4 | 3.50× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,959.2 | 559.8 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| in-place mod | 1,024 elements | 1,750.0 | 500.0 | 3.50× faster |
| Arguments: take clip | 8 × 3, float64 | 709.7 | 202.5 | 3.50× faster |
| broadcast arrays | 1,024 elements | 858.7 | 244.8 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 5,247.5 | 1,495.8 | 3.51× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,131.7 | 3,170.8 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,850.0 | 3.51× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 473.7 | 134.4 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.1 | 1,900.0 | 3.53× faster |
| rollaxis | 16 × 64 | 547.8 | 155.3 | 3.53× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,838.0 | 1,088.0 | 3.53× faster |
| trace | 32 × 32 | 774.5 | 219.2 | 3.53× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 729.7 | 206.3 | 3.54× faster |
| dot | 1,024 elements | 848.6 | 239.6 | 3.54× faster |
| array equal | 3 elements | 985.0 | 278.0 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 731.6 | 206.2 | 3.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,200.0 | 3.55× faster |
| rollaxis | 1 × 3 | 546.7 | 154.0 | 3.55× faster |
| integer operator.add | 3 elements, int64 | 282.9 | 79.6 | 3.55× faster |
| operator.xor | 3 elements | 286.2 | 80.5 | 3.56× faster |
| broadcast arrays | 3 elements | 859.7 | 241.8 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,378.5 | 950.0 | 3.56× faster |
| integer operator.less equal | 3 elements, int64 | 288.8 | 81.2 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,277.0 | 921.1 | 3.56× faster |
| all | 1,024 elements | 1,671.5 | 469.5 | 3.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,440.0 | 685.0 | 3.56× faster |
| integer divide | 3 elements, int64 | 591.1 | 165.9 | 3.56× faster |
| integer operator.greater equal | 3 elements, int64 | 289.9 | 81.3 | 3.57× faster |
| inner | 1,024 elements | 1,073.5 | 301.0 | 3.57× faster |
| vecdot | 3 elements | 534.0 | 149.7 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,248.4 | 907.0 | 3.58× faster |
| positive | 1,024 elements | 659.8 | 183.7 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 749.0 | 208.5 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 690.6 | 192.2 | 3.59× faster |
| integer operator.less | 3 elements, int64 | 291.8 | 81.2 | 3.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,330.0 | 370.0 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.1 | 2,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 2,000.0 | 3.60× faster |
| integer operator.greater | 3 elements, int64 | 301.2 | 83.6 | 3.60× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 472.6 | 131.1 | 3.60× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 5,841.5 | 1,619.7 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 637.9 | 176.6 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,451.6 | 675.8 | 3.63× faster |
| identity | 32 × 32 | 1,383.3 | 381.0 | 3.63× faster |
| integer operator.bitwise and | 3 elements, int64 | 310.7 | 85.5 | 3.63× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,999.9 | 1,100.0 | 3.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,032.8 | 559.0 | 3.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 663.3 | 182.4 | 3.64× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,819.8 | 2,974.5 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,517.8 | 965.8 | 3.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,057.0 | 564.1 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.1 | 2,000.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.1 | 2,000.0 | 3.65× faster |
| logical not | 1,024 elements | 703.3 | 192.6 | 3.65× faster |
| logical xor | 1,024 elements | 1,005.6 | 275.0 | 3.66× faster |
| Output reuse: prod | 512 × 3, float64 | 3,801.8 | 1,039.5 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,950.0 | 1,900.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,176.2 | 2,507.8 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,768.4 | 1,028.9 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,106.6 | 2,486.3 | 3.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 658.2 | 179.7 | 3.66× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 645.7 | 175.8 | 3.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 502.4 | 136.7 | 3.68× faster |
| interp | 3 elements | 678.7 | 184.5 | 3.68× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,798.5 | 3,477.7 | 3.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,046.9 | 1,099.2 | 3.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,834.4 | 1,041.0 | 3.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,773.4 | 1,024.2 | 3.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 184.4 | 3.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,135.5 | 1,120.0 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,057.0 | 1,098.4 | 3.69× faster |
| ravel multi index | 3 elements | 717.5 | 194.2 | 3.69× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 25,312.3 | 6,849.8 | 3.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,466.0 | 937.5 | 3.70× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 664.5 | 179.7 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,345.7 | 904.7 | 3.70× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.9 | 181.6 | 3.70× faster |
| cross | 1,024 × 3 | 16,628.5 | 4,492.8 | 3.70× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,982.5 | 3,506.5 | 3.70× faster |
| trace | 1 × 3 | 764.8 | 206.5 | 3.70× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 208,504.0 | 56,279.0 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 634.0 | 171.1 | 3.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,750.0 | 2,900.0 | 3.71× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,985.0 | 535.0 | 3.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,286.3 | 885.2 | 3.71× faster |
| vstack | 1,024 elements | 2,078.0 | 559.7 | 3.71× faster |
| 3D vector subtraction | existing row, tuple as left operand | 536.5 | 144.4 | 3.72× faster |
| array equiv | 1,024 elements | 1,552.7 | 417.5 | 3.72× faster |
| Arguments: astype dtype | 512 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,394.5 | 374.8 | 3.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,112.1 | 567.2 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 882.3 | 236.7 | 3.73× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,815.0 | 2,632.2 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.0 | 151.6 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 502.6 | 134.6 | 3.73× faster |
| divmod | 3 elements | 636.3 | 170.4 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 489.7 | 130.9 | 3.74× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 13,157.3 | 3,510.2 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 519.4 | 138.5 | 3.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 592.2 | 157.8 | 3.75× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,765.0 | 8,196.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,408.2 | 907.0 | 3.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 383.0 | 101.8 | 3.76× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.0 | 150.8 | 3.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 718.3 | 190.5 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 704.6 | 186.8 | 3.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 178.1 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,399.9 | 899.9 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 150.0 | 3.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 570.3 | 150.8 | 3.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,096.1 | 553.5 | 3.79× faster |
| Array protocol: iter | 3 int64 elements | 416.2 | 109.7 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 560.5 | 147.7 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 638.3 | 168.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.1 | 2,000.0 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 696.0 | 183.1 | 3.80× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 499.5 | 131.3 | 3.80× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,165.5 | 1,357.0 | 3.81× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,306.8 | 343.2 | 3.81× faster |
| Output reuse: maximum | 8 × 3, float64 | 387.7 | 101.8 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 196.9 | 51.6 | 3.82× faster |
| array equal | 1,024 elements | 1,386.5 | 362.7 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 635.9 | 166.0 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 631.6 | 164.8 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| distance | 1,024 elements | 1,902.3 | 495.7 | 3.84× faster |
| squared length | 1,024 elements | 900.5 | 234.4 | 3.84× faster |
| ix  | 1,024 elements | 1,693.1 | 440.7 | 3.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 198.4 | 51.6 | 3.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 682.0 | 177.3 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 637.1 | 165.6 | 3.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,451.2 | 895.3 | 3.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,630.0 | 1,460.0 | 3.86× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 2,800.0 | 3.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,050.0 | 530.0 | 3.87× faster |
| 3D vector addition | existing row, tuple as left operand | 528.7 | 136.6 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 799.9 | 3.88× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 200.0 | 51.6 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 10,028.8 | 2,580.3 | 3.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,999.9 | 1,800.0 | 3.89× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,492.5 | 1,669.5 | 3.89× faster |
| squared length | 128 values, stepped bool | 257.5 | 66.2 | 3.89× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 194.5 | 50.0 | 3.89× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 638.7 | 164.1 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 532.0 | 136.5 | 3.90× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,959.5 | 758.7 | 3.90× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,289.0 | 1,355.0 | 3.90× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 460.0 | 117.8 | 3.90× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,278.7 | 839.5 | 3.91× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 201.6 | 51.6 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,798.4 | 2,507.0 | 3.91× faster |
| Array protocol: iter | 1,024 int64 elements | 19,528.0 | 4,993.5 | 3.91× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,899.9 | 1,250.0 | 3.92× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 460.8 | 117.5 | 3.92× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,045.0 | 520.0 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 695.3 | 176.6 | 3.94× faster |
| rad2deg | 1,024 elements | 1,229.6 | 312.2 | 3.94× faster |
| vstack | 3 elements | 1,439.3 | 365.3 | 3.94× faster |
| argmax | 1,024 elements | 1,231.3 | 312.5 | 3.94× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,799.2 | 1,470.5 | 3.94× faster |
| identity | 2 × 2 | 1,076.7 | 273.0 | 3.94× faster |
| Output reuse: greater | 8 × 3, float64 | 392.5 | 99.5 | 3.94× faster |
| flatnonzero | 3 elements | 771.8 | 195.0 | 3.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,917.5 | 1,240.3 | 3.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,628.3 | 915.0 | 3.97× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 204.7 | 51.6 | 3.97× faster |
| Output reuse: less | 8 × 3, float64 | 387.2 | 97.5 | 3.97× faster |
| 2D vector addition | existing row, tuple as left operand | 538.2 | 135.3 | 3.98× faster |
| Output reuse: not equal | 8 × 3, float64 | 386.3 | 97.0 | 3.98× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,390.8 | 349.2 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,762.5 | 693.0 | 3.99× faster |
| Output reuse: greater equal | 8 × 3, float64 | 385.5 | 96.7 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,776.2 | 694.1 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,399.9 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 849.9 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 703.5 | 175.8 | 4.00× faster |
| interp.unordered | 1,024 elements | 42,091.8 | 10,476.3 | 4.02× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,820.7 | 12,388.5 | 4.02× faster |
| stack | 1,024 elements | 1,972.8 | 490.2 | 4.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 395.0 | 4.03× faster |
| interp.unordered | 3 elements | 788.5 | 195.8 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.2 | 175.8 | 4.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,605.5 | 398.5 | 4.03× faster |
| Arguments: index range | 512 × 3, float64 | 18,060.0 | 4,480.0 | 4.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,885.0 | 5,428.8 | 4.03× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,859.5 | 9,132.7 | 4.04× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,970.0 | 1,230.0 | 4.04× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 950.0 | 235.0 | 4.04× faster |
| Output reuse: less equal | 8 × 3, float64 | 387.0 | 95.7 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 718.8 | 177.3 | 4.05× faster |
| Output reuse: equal | 8 × 3, float64 | 388.3 | 95.3 | 4.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,714.0 | 1,642.2 | 4.09× faster |
| full like | 3 elements | 707.7 | 172.8 | 4.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,480.1 | 849.6 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,073.0 | 2,442.2 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| integer operator.true divide | 3 elements, int64 | 584.9 | 141.7 | 4.13× faster |
| Array protocol: repr | 1,024 int64 elements | 16,341.0 | 3,953.6 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,447.7 | 832.0 | 4.14× faster |
| vecdot | 1,024 elements | 991.2 | 238.3 | 4.16× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,490.5 | 14,539.8 | 4.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: full like shape | 8 × 3, float64 | 875.0 | 209.2 | 4.18× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,592.8 | 380.5 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 858.5 | 205.0 | 4.19× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,173.7 | 9,825.8 | 4.19× faster |
| degrees | 1,024 elements | 1,231.1 | 293.6 | 4.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,288.3 | 783.6 | 4.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,464.5 | 824.6 | 4.20× faster |
| where | 3 elements | 541.9 | 128.9 | 4.20× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 390.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,268.4 | 301.6 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 747.7 | 177.3 | 4.22× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 562.5 | 133.3 | 4.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 752.0 | 178.1 | 4.22× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,947.5 | 1,168.3 | 4.23× faster |
| full | 3 elements | 544.8 | 128.5 | 4.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,418.4 | 570.3 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,699.9 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 399.9 | 4.25× faster |
| around | 1,024 elements | 914.0 | 215.0 | 4.25× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,810.0 | 895.0 | 4.26× faster |
| integer true divide | 1,024 elements, int64 | 1,739.3 | 408.2 | 4.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,484.0 | 814.8 | 4.28× faster |
| hypot | 1,024 elements | 3,069.1 | 717.6 | 4.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,587.9 | 838.3 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| broadcast shapes | 3 elements | 873.8 | 203.5 | 4.29× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,430.9 | 797.7 | 4.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| broadcast shapes | 1,024 elements | 879.0 | 202.8 | 4.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,740.5 | 401.2 | 4.34× faster |
| cumsum | 1,024 elements | 4,400.8 | 1,013.2 | 4.34× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 797.2 | 183.5 | 4.34× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,611.0 | 369.5 | 4.36× faster |
| operator.matmul | 3 elements | 521.0 | 119.0 | 4.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,596.1 | 592.2 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| repeat | 3 elements | 623.8 | 141.7 | 4.40× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,474.0 | 10,064.0 | 4.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,617.2 | 592.2 | 4.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,623.0 | 593.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| integer divide | 1,024 elements, int64 | 1,736.2 | 390.2 | 4.45× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,622.3 | 2,832.7 | 4.46× faster |
| searchsorted | 3 elements | 654.5 | 146.7 | 4.46× faster |
| Output reuse: argmax | 8 × 3, float64 | 626.0 | 140.2 | 4.47× faster |
| Output reuse: argmin | 8 × 3, float64 | 628.7 | 140.5 | 4.47× faster |
| meshgrid | two 32-element vectors | 7,677.7 | 1,713.5 | 4.48× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 511.2 | 114.0 | 4.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,599.9 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,876.0 | 1,080.7 | 4.51× faster |
| take | 3 elements | 709.8 | 157.2 | 4.52× faster |
| Array method: mean | 1,024 elements | 1,630.5 | 360.7 | 4.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,414.1 | 533.6 | 4.52× faster |
| Arguments: index range | 8 × 3, float64 | 1,280.7 | 283.0 | 4.53× faster |
| Arguments: ones like shape | 8 × 3, float64 | 887.3 | 196.0 | 4.53× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 685.5 | 150.5 | 4.55× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,908.0 | 417.8 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,347.0 | 294.0 | 4.58× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,901.5 | 413.7 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 649.9 | 4.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,750.0 | 6,870.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 400.0 | 4.62× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,440.2 | 9,607.5 | 4.63× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,932.3 | 417.2 | 4.63× faster |
| Array method: any | 1,024 elements | 1,256.0 | 270.8 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 764.1 | 164.5 | 4.64× faster |
| ptp | 1,024 elements | 1,737.8 | 373.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| round | 1,024 elements | 854.4 | 182.6 | 4.68× faster |
| hstack | 1,024 elements | 1,552.8 | 331.7 | 4.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,040.0 | 5,980.0 | 4.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,647.3 | 564.1 | 4.69× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,744.4 | 370.9 | 4.70× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,929.0 | 410.0 | 4.70× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.7 | 94.3 | 4.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 350.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,919.0 | 831.0 | 4.72× faster |
| argmin | 3 elements | 693.5 | 147.0 | 4.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,385.5 | 714.8 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,244.9 | 260.9 | 4.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,721.9 | 567.6 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,700.0 | 6,610.0 | 4.80× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 455.7 | 95.0 | 4.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,258.1 | 262.2 | 4.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 300.0 | 62.5 | 4.80× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 300.0 | 62.5 | 4.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,638.0 | 341.0 | 4.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,720.0 | 1,190.0 | 4.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.8 | 60.9 | 4.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,660.8 | 343.5 | 4.83× faster |
| moveaxis | 16 × 64 | 1,756.0 | 362.8 | 4.84× faster |
| moveaxis | 1 × 3 | 1,750.2 | 361.5 | 4.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,575.0 | 5,900.0 | 4.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 349.9 | 4.86× faster |
| argsort | 3 elements, non-monotonic | 811.8 | 167.0 | 4.86× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 11,328.3 | 2,326.8 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 400.0 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,266.0 | 259.4 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,282.4 | 467.2 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,477.3 | 302.3 | 4.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,840.0 | 1,190.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,699.9 | 550.0 | 4.91× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 455.0 | 92.3 | 4.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,040.2 | 210.9 | 4.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 210.9 | 4.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 470.0 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,370.3 | 277.3 | 4.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.8 | 92.2 | 4.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 451.0 | 91.0 | 4.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,495.5 | 705.0 | 4.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,552.0 | 514.5 | 4.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,392.6 | 683.6 | 4.96× faster |
| argmax | 3 elements | 700.0 | 141.0 | 4.96× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,310.0 | 465.0 | 4.97× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,558.0 | 514.2 | 4.97× faster |
| around | 3 elements | 685.7 | 137.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| Array method: sum | 3 elements | 406.2 | 80.9 | 5.02× faster |
| 2D vector cross product | pre-existing rows | 355.6 | 70.8 | 5.02× faster |
| Output reuse: left shift | 8 × 3, int64 | 449.0 | 89.2 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,225.0 | 5,010.0 | 5.03× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,327.0 | 263.3 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,396.5 | 275.8 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,270.0 | 4,990.0 | 5.06× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 3,049.8 | 601.7 | 5.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,575.0 | 310.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,262.5 | 248.4 | 5.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| zeros like: dtype=bool | 8 elements | 815.0 | 160.0 | 5.09× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,705.7 | 1,315.5 | 5.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,499.5 | 685.7 | 5.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 407.0 | 79.5 | 5.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 400.0 | 5.12× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,511.0 | 294.7 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 909.8 | 177.3 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 909.4 | 177.0 | 5.14× faster |
| nonzero | 1,024 elements | 3,251.8 | 632.2 | 5.14× faster |
| indices | 32 × 32 | 2,638.8 | 511.7 | 5.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 440.0 | 5.16× faster |
| broadcast to | 1,024 elements | 1,547.0 | 299.7 | 5.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| inner | 3 elements | 683.5 | 131.8 | 5.19× faster |
| Arguments: fromiter count | 512 Python integers | 7,475.0 | 1,440.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| sum | 1,024 elements | 1,115.3 | 213.9 | 5.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,881.6 | 552.3 | 5.22× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,505.5 | 288.5 | 5.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,890.0 | 4,960.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,205.0 | 5,210.0 | 5.22× faster |
| broadcast to | 3 elements | 1,574.0 | 300.5 | 5.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,255.0 | 430.0 | 5.24× faster |
| zeros like | 1,024 elements | 923.9 | 176.0 | 5.25× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 14,307.5 | 2,725.1 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 935.2 | 178.1 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,099.6 | 2,671.9 | 5.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,389.0 | 263.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 349.9 | 5.29× faster |
| amin | 1,024 elements | 996.1 | 188.2 | 5.29× faster |
| array | 1,024 elements | 21,565.5 | 4,070.4 | 5.30× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,145.5 | 1,158.0 | 5.31× faster |
| amax | 1,024 elements | 1,001.0 | 188.6 | 5.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,666.8 | 1,067.2 | 5.31× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 565.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,599.9 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,895.0 | 5,030.0 | 5.35× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 957.0 | 178.9 | 5.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 400.0 | 5.38× faster |
| take | 1,024 elements | 2,649.8 | 492.7 | 5.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,750.0 | 1,067.2 | 5.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,845.3 | 2,564.5 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| flatnonzero | 1,024 elements | 3,353.2 | 618.5 | 5.42× faster |
| stack | 3 elements | 1,450.3 | 267.5 | 5.42× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,115.0 | 5,000.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| fromiter | 1,024 elements | 14,307.3 | 2,634.7 | 5.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,058.6 | 2,585.5 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,145.0 | 4,990.0 | 5.44× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,989.5 | 2,565.2 | 5.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,993.8 | 2,565.2 | 5.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,205.0 | 4,970.0 | 5.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 880.9 | 160.9 | 5.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.7 | 296.7 | 5.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 170.0 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,052.0 | 551.6 | 5.53× faster |
| unique: return index | 512 elements | 13,155.0 | 2,370.0 | 5.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,155.1 | 567.2 | 5.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,983.6 | 2,693.0 | 5.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,900.0 | 1,060.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 170.0 | 5.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 15,105.9 | 2,702.3 | 5.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,523.8 | 2,596.9 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,468.2 | 618.3 | 5.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,026.6 | 182.8 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,637.5 | 2,601.2 | 5.63× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,037.2 | 362.0 | 5.63× faster |
| expand dims | 1,024 elements | 1,077.0 | 191.3 | 5.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,362.9 | 2,550.4 | 5.63× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 450.0 | 79.7 | 5.65× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,695.0 | 300.0 | 5.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,201.2 | 565.6 | 5.66× faster |
| interp | 1,024 elements | 4,920.7 | 869.2 | 5.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 451.6 | 79.7 | 5.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 451.6 | 79.7 | 5.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 451.6 | 79.7 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: std | 512 × 3, float64 | 14,633.5 | 2,576.8 | 5.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 453.1 | 79.7 | 5.69× faster |
| fabs | 1,024 elements | 1,568.3 | 275.3 | 5.70× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,990.0 | 700.0 | 5.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,310.0 | 405.0 | 5.70× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 454.7 | 79.7 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 900.0 | 5.72× faster |
| expand dims | 3 elements | 1,088.8 | 190.0 | 5.73× faster |
| Output reuse: amax | 8 × 3, float64 | 1,254.0 | 218.8 | 5.73× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,824.3 | 1,888.2 | 5.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,771.9 | 2,571.1 | 5.75× faster |
| Output reuse: var | 512 × 3, float64 | 14,593.5 | 2,539.7 | 5.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 947.3 | 164.8 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,300.0 | 400.0 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,503.3 | 435.0 | 5.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,527.8 | 786.3 | 5.76× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,089.0 | 189.0 | 5.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,356.3 | 581.2 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,245.0 | 214.3 | 5.81× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,010.0 | 345.0 | 5.83× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 517,567.5 | 88,796.5 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 900.0 | 5.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,890.2 | 2,552.3 | 5.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,985.0 | 340.0 | 5.84× faster |
| Array method: mean | 3 elements | 1,415.3 | 242.0 | 5.85× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,520.0 | 430.0 | 5.86× faster |
| array split | 1,024 elements | 3,998.5 | 681.0 | 5.87× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 99,215.5 | 16,889.5 | 5.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 11,400.0 | 1,938.2 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 850.0 | 5.88× faster |
| 3D vector dot product | pre-existing rows | 421.0 | 71.5 | 5.89× faster |
| Output reuse: stack | 8 × 3, float64 | 1,651.5 | 280.3 | 5.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,337.5 | 1,075.0 | 5.90× faster |
| Output reuse: stack | 512 × 3, float64 | 4,484.7 | 758.5 | 5.91× faster |
| meshgrid | two 3-element vectors | 7,017.7 | 1,181.5 | 5.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,181.6 | 535.2 | 5.94× faster |
| dot | 3 elements | 420.3 | 70.7 | 5.94× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,966.7 | 499.0 | 5.95× faster |
| bincount | 1,024 elements | 1,575.0 | 264.3 | 5.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 320.0 | 5.97× faster |
| split | 1,024 elements | 4,506.8 | 754.0 | 5.98× faster |
| argwhere | 1,024 elements | 4,419.3 | 738.8 | 5.98× faster |
| split | 3 elements | 3,884.0 | 649.0 | 5.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,400.0 | 400.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| round | 3 elements | 642.1 | 106.9 | 6.01× faster |
| argmin | 1,024 elements | 1,264.8 | 210.3 | 6.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,370.0 | 560.0 | 6.02× faster |
| 2D vector dot product | pre-existing rows | 420.6 | 69.7 | 6.03× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,911.0 | 2,459.5 | 6.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,950.0 | 320.0 | 6.09× faster |
| nansum | 1,024 elements, finite/NaN | 4,615.7 | 757.0 | 6.10× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,476.0 | 3,029.3 | 6.10× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,800.5 | 294.5 | 6.11× faster |
| zeros like: dtype=int | 8 elements | 795.0 | 130.0 | 6.12× faster |
| zeros like: dtype=float | 8 elements | 795.0 | 130.0 | 6.12× faster |
| array split | 3 elements | 3,465.0 | 566.3 | 6.12× faster |
| searchsorted | 1,024 elements | 9,722.0 | 1,588.0 | 6.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 300.0 | 6.17× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,900.7 | 307.3 | 6.19× faster |
| radians | 1,024 elements | 1,225.7 | 197.4 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,262.9 | 203.1 | 6.22× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 255,294.0 | 40,913.8 | 6.24× faster |
| deg2rad | 1,024 elements | 1,225.3 | 196.3 | 6.24× faster |
| zeros like: dtype=bool | 512 elements | 875.0 | 140.0 | 6.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,720.0 | 590.0 | 6.31× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 45,133.5 | 7,153.3 | 6.31× faster |
| Arguments: interp period | 8 elements | 6,092.8 | 964.8 | 6.32× faster |
| random.randint | 1,024 elements | 8,133.5 | 1,286.5 | 6.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,511.7 | 553.9 | 6.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,480.0 | 2,280.0 | 6.35× faster |
| isneginf | 1,024 elements | 1,356.5 | 212.0 | 6.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: var correction | 512 × 3, float64 | 14,540.0 | 2,270.0 | 6.41× faster |
| cumsum | 3 elements | 909.2 | 141.8 | 6.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,630.0 | 410.0 | 6.41× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 167,060.2 | 26,017.5 | 6.42× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,510.0 | 390.0 | 6.44× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,160.0 | 180.0 | 6.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 360.0 | 6.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 376.6 | 57.8 | 6.52× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,080.0 | 2,310.0 | 6.53× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 378.1 | 57.8 | 6.54× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,210.0 | 2,320.0 | 6.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: std correction | 512 × 3, float64 | 15,225.0 | 2,305.0 | 6.61× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 481.0 | 72.7 | 6.62× faster |
| ones like | 3 elements | 845.5 | 127.5 | 6.63× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 480.8 | 72.5 | 6.63× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 560.0 | 6.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,385.2 | 501.2 | 6.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 250.0 | 6.80× faster |
| diagflat | 32 elements | 2,768.0 | 406.8 | 6.80× faster |
| Output reuse: radians | 512 × 3, float64 | 1,609.8 | 236.5 | 6.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,559.4 | 521.9 | 6.82× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 384.4 | 56.3 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,799.9 | 700.0 | 6.86× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,209.0 | 175.3 | 6.90× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,371.5 | 2,073.0 | 6.93× faster |
| ones | 3 elements | 615.8 | 88.8 | 6.93× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,595.5 | 229.2 | 6.96× faster |
| outer | 3 elements | 1,229.0 | 176.5 | 6.96× faster |
| any | 3 elements | 1,187.3 | 170.5 | 6.96× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,316.0 | 188.5 | 6.98× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 200.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,528.2 | 218.0 | 7.01× faster |
| mean | 1,024 elements | 1,886.3 | 268.3 | 7.03× faster |
| unique: return index | 8 elements | 2,820.0 | 400.0 | 7.05× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 160.0 | 7.06× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,774.5 | 7,021.3 | 7.09× faster |
| isneginf | 3 elements | 968.5 | 136.3 | 7.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,196.5 | 167.7 | 7.13× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,635.0 | 1,210.0 | 7.14× faster |
| random.uniform | 3 elements | 1,237.0 | 173.3 | 7.14× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,860.7 | 259.5 | 7.17× faster |
| Output reuse: sum | 8 × 3, float64 | 1,215.2 | 168.8 | 7.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,825.0 | 1,220.0 | 7.23× faster |
| prod | 3 elements | 924.0 | 127.0 | 7.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,820.0 | 2,310.0 | 7.28× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,855.0 | 3,000.0 | 7.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,570.3 | 486.7 | 7.34× faster |
| Output reuse: round | 8 × 3, float64 | 642.5 | 87.5 | 7.34× faster |
| tile | 1,024 elements | 2,288.2 | 311.5 | 7.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,598.8 | 352.3 | 7.38× faster |
| Output reuse: logical and | 8 × 3, float64 | 928.8 | 125.7 | 7.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 624.5 | 84.5 | 7.39× faster |
| Arguments: index memoryview | 8 × 3, float64 | 951.7 | 128.5 | 7.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,108.8 | 149.7 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,199.9 | 700.0 | 7.43× faster |
| interp.periodic | 3 elements | 6,049.0 | 813.8 | 7.43× faster |
| squared length | 3 elements | 454.2 | 61.1 | 7.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 380.0 | 7.45× faster |
| cumprod | 3 elements | 827.1 | 110.8 | 7.46× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| sort | 64 × 64, bool, strided axis 0 | 30,542.3 | 4,058.5 | 7.53× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,317.7 | 174.8 | 7.54× faster |
| ptp | 3 elements | 1,499.3 | 197.8 | 7.58× faster |
| 2D vector squared length | pre-existing rows | 457.7 | 60.3 | 7.59× faster |
| clip | 3 elements | 1,270.0 | 167.3 | 7.59× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,111.5 | 146.2 | 7.60× faster |
| hstack | 3 elements | 1,047.8 | 136.7 | 7.66× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,300.0 | 1,600.0 | 7.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,286.2 | 165.0 | 7.80× faster |
| linspace: dtype=int64 | 8 samples | 3,430.0 | 440.0 | 7.80× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,322.7 | 169.5 | 7.80× faster |
| diagflat | 3 elements | 2,460.0 | 314.5 | 7.82× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 948.3 | 121.2 | 7.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,172.0 | 149.2 | 7.86× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,198.7 | 1,423.0 | 7.87× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,430.0 | 180.0 | 7.94× faster |
| indices | 2 × 2 | 1,735.7 | 218.3 | 7.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,159.5 | 145.7 | 7.96× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 340.0 | 8.00× faster |
| 3D vector squared length | pre-existing rows | 494.5 | 61.5 | 8.04× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,820.0 | 350.0 | 8.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 160.0 | 8.06× faster |
| linspace: dtype=float64 | 8 samples | 3,000.0 | 370.0 | 8.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 907.2 | 111.5 | 8.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.8 | 113.0 | 8.15× faster |
| zeros like | 3 elements | 747.0 | 91.6 | 8.16× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,359.8 | 288.7 | 8.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 500.0 | 8.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| isposinf | 1,024 elements | 1,725.3 | 209.7 | 8.23× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,045.0 | 370.0 | 8.23× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,289.0 | 273.0 | 8.38× faster |
| Output reuse: any | 8 × 3, float64 | 1,162.5 | 137.8 | 8.44× faster |
| Output reuse: all | 8 × 3, float64 | 1,164.0 | 137.7 | 8.45× faster |
| Arguments: unique options | 512 elements | 21,695.0 | 2,560.0 | 8.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| sum | 128 values, packed bool | 1,344.0 | 158.0 | 8.51× faster |
| amax | 3 elements | 878.9 | 102.1 | 8.61× faster |
| amin | 3 elements | 884.0 | 102.6 | 8.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,765.0 | 550.0 | 8.66× faster |
| linspace: dtype=bool | 8 samples | 3,210.0 | 370.0 | 8.68× faster |
| std | 1,024 elements | 7,211.3 | 830.2 | 8.69× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,050.0 | 1,500.0 | 8.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,641.7 | 188.0 | 8.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 350.0 | 8.86× faster |
| isposinf | 3 elements | 1,153.5 | 129.7 | 8.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,835.0 | 1,550.0 | 8.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 750.0 | 8.93× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,058.0 | 117.8 | 8.98× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 310.0 | 9.00× faster |
| var | 1,024 elements | 7,097.0 | 782.0 | 9.08× faster |
| Output reuse: take | 8 × 3, float64 | 1,058.5 | 116.5 | 9.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,819.1 | 199.2 | 9.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,795.7 | 196.5 | 9.14× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 280.0 | 9.14× faster |
| Array method: all | 3 elements | 732.7 | 80.0 | 9.16× faster |
| Output reuse: take | 512 × 3, float64 | 3,448.0 | 371.2 | 9.29× faster |
| roll | 1,024 elements | 4,020.3 | 432.5 | 9.30× faster |
| squared length | 16,384 values, stepped bool | 5,534.5 | 585.2 | 9.46× faster |
| linspace | 1,024 elements | 3,385.4 | 357.7 | 9.46× faster |
| any | 1,024 elements | 1,673.0 | 175.0 | 9.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 500.0 | 9.60× faster |
| Output reuse: clip | 8 × 3, float64 | 1,341.3 | 139.0 | 9.65× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,200.8 | 123.3 | 9.74× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,412.8 | 145.0 | 9.74× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,063.7 | 211.2 | 9.77× faster |
| Output reuse: any | 512 × 3, float64 | 4,287.0 | 438.5 | 9.78× faster |
| squared distance | 3 elements | 728.8 | 74.5 | 9.78× faster |
| linalg.norm | 3 elements | 842.8 | 86.1 | 9.79× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,796.5 | 182.2 | 9.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,716.8 | 173.8 | 9.88× faster |
| distance | 3 elements | 1,144.7 | 115.4 | 9.92× faster |
| sum | 3 elements | 951.8 | 95.6 | 9.96× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,500.0 | 250.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.1 | 700.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.1 | 700.0 | 10.14× faster |
| 3D vector squared distance | pre-existing rows | 763.5 | 75.0 | 10.18× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,565.0 | 350.0 | 10.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 500.0 | 10.20× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,560.0 | 250.0 | 10.24× faster |
| 3D vector distance | pre-existing rows | 1,224.7 | 119.1 | 10.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| 2D vector distance | pre-existing rows | 1,166.4 | 112.1 | 10.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,145.0 | 780.0 | 10.44× faster |
| 2D vector length (norm) | pre-existing rows | 853.8 | 81.1 | 10.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.0 | 1,185.0 | 10.54× faster |
| Output reuse: all | 512 × 3, float64 | 4,619.7 | 437.5 | 10.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,399.9 | 700.0 | 10.57× faster |
| 3D vector length (norm) | pre-existing rows | 859.9 | 81.1 | 10.60× faster |
| random.randint | 3 elements | 2,488.8 | 234.5 | 10.61× faster |
| determinant | 3 × 3 | 1,499.5 | 141.0 | 10.63× faster |
| 2D vector squared distance | pre-existing rows | 768.6 | 72.1 | 10.66× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,806.5 | 167.5 | 10.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,855.3 | 170.2 | 10.90× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,866.0 | 171.0 | 10.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 862.2 | 78.3 | 11.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,570.0 | 1,220.0 | 11.12× faster |
| mean | 3 elements | 1,694.5 | 152.2 | 11.13× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,510.0 | 1,120.0 | 11.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 8,950.0 | 800.0 | 11.19× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,884.3 | 168.3 | 11.20× faster |
| all | 3 elements | 1,171.6 | 104.4 | 11.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 600.0 | 11.25× faster |
| linalg.det | 3 × 3 | 1,557.0 | 137.4 | 11.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,435.9 | 210.9 | 11.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,447.7 | 210.2 | 11.64× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,772.3 | 1,181.5 | 11.66× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,662.7 | 142.5 | 11.67× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,118.2 | 432.3 | 11.84× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,350.2 | 946.0 | 12.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,680.0 | 140.0 | 12.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,335.0 | 1,100.0 | 12.12× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,413.5 | 116.5 | 12.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.1 | 600.0 | 12.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,825.0 | 2,200.0 | 12.19× faster |
| tile | 3 elements | 1,746.7 | 142.5 | 12.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 300.0 | 12.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,044.9 | 162.9 | 12.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 182.0 | 12.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 300.0 | 12.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.1 | 599.9 | 12.67× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,062.7 | 240.3 | 12.75× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,855.0 | 2,090.0 | 12.85× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,141.0 | 165.8 | 12.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,997.7 | 154.7 | 12.91× faster |
| unique: return counts | 8 elements | 4,945.0 | 380.0 | 13.01× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 110,376.0 | 8,404.0 | 13.13× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,520.0 | 2,170.0 | 13.14× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 217,587.5 | 16,494.0 | 13.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 200.0 | 13.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,255.0 | 2,055.0 | 13.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,862.5 | 140.2 | 13.28× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,259.7 | 169.7 | 13.32× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,145.0 | 160.0 | 13.41× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,350.0 | 920.0 | 13.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 200.0 | 13.50× faster |
| nanmax | 3 elements, finite/NaN | 1,897.2 | 140.5 | 13.50× faster |
| argwhere | 3 elements | 1,463.2 | 108.0 | 13.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.1 | 500.0 | 13.60× faster |
| nanmin | 3 elements, finite/NaN | 1,832.2 | 134.5 | 13.62× faster |
| Output reuse: mean | 8 × 3, float64 | 2,238.0 | 163.0 | 13.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,083.3 | 78.5 | 13.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,845.0 | 630.0 | 14.04× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 500.0 | 14.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,799.9 | 400.0 | 14.50× faster |
| normalize | 3 elements | 1,306.2 | 89.8 | 14.55× faster |
| roll | 3 elements | 3,743.5 | 253.5 | 14.77× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,189.5 | 3,719.0 | 14.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.1 | 500.0 | 15.00× faster |
| linspace | 3 elements | 2,691.3 | 178.9 | 15.04× faster |
| Output reuse: var | 8 × 3, float64 | 6,038.5 | 400.7 | 15.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 400.0 | 15.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,860.0 | 1,960.0 | 15.23× faster |
| 2D vector normalization | pre-existing rows | 1,374.0 | 88.8 | 15.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,509.0 | 483.0 | 15.55× faster |
| random.seed | seed value | 1,582.0 | 101.2 | 15.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,990.0 | 1,590.0 | 15.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,299.9 | 400.0 | 15.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 400.0 | 15.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,425.0 | 1,920.0 | 15.85× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,505.0 | 1,595.0 | 15.99× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,648.2 | 164.7 | 16.08× faster |
| Array protocol: contains | 3 int64 elements | 989.1 | 60.2 | 16.43× faster |
| 3D vector normalization | pre-existing rows | 1,482.3 | 90.2 | 16.43× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,649.9 | 400.0 | 16.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,640.0 | 1,540.0 | 16.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,505.0 | 450.0 | 16.68× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,115.0 | 1,620.0 | 16.74× faster |
| Output reuse: std | 8 × 3, float64 | 6,231.3 | 371.3 | 16.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,721.5 | 162.1 | 16.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,415.0 | 1,950.0 | 17.14× faster |
| Arguments: unique equal nan | 8 elements | 4,823.2 | 272.5 | 17.70× faster |
| Arguments: unique options | 8 elements | 8,361.5 | 469.5 | 17.81× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,440.0 | 1,920.0 | 17.94× faster |
| nansum | 3 elements, finite/NaN | 2,511.7 | 139.5 | 18.01× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,606.5 | 297.5 | 18.85× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,078.5 | 209.5 | 19.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,956.8 | 198.5 | 19.93× faster |
| Arguments: var correction | 8 × 3, float64 | 5,538.2 | 275.3 | 20.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,503.0 | 120.5 | 20.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 300.0 | 21.00× faster |
| sum | 16,384 values, packed bool | 6,275.5 | 290.5 | 21.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,960.8 | 274.0 | 21.75× faster |
| unique: return counts | 512 elements | 7,400.0 | 335.0 | 22.09× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,434.5 | 829.8 | 22.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,502.5 | 245.0 | 22.46× faster |
| Arguments: std correction | 8 × 3, float64 | 5,873.7 | 243.7 | 24.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,812.3 | 239.3 | 24.29× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,461.2 | 442.2 | 25.92× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,615.8 | 926.2 | 26.58× faster |
| unique | 1,024 elements | 12,474.5 | 430.5 | 28.98× faster |
| unique | 3 elements | 4,999.9 | 167.9 | 29.78× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,773.3 | 556.0 | 31.97× faster |
| isclose | 3 elements | 8,369.2 | 255.7 | 32.73× faster |
| std | 3 elements | 5,860.8 | 176.5 | 33.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,180.0 | 5,330.0 | 35.31× faster |
| unique: axis=0, return counts | 512 × 2 | 140,820.0 | 3,665.0 | 38.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,340.0 | 3,970.0 | 39.63× faster |
| var | 3 elements | 5,583.8 | 139.7 | 39.97× faster |
| unique: axis=0, return index | 8 × 2 | 15,420.0 | 385.0 | 40.05× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,370.0 | 525.0 | 40.70× faster |
| unique: axis=0, return counts | 8 × 2 | 16,515.0 | 390.0 | 42.35× faster |
| unique: axis=0, return index | 512 × 2 | 156,515.0 | 3,600.0 | 43.48× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 68,497.3 | 1,520.0 | 45.06× faster |
| allclose | 3 elements | 9,543.8 | 184.2 | 51.81× faster |
| cross | 3 elements | 10,199.0 | 94.1 | 108.38× faster |
| 3D vector cross product | pre-existing rows | 10,691.0 | 94.7 | 112.89× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,626.0 | 196.0 | 115.44× faster |
| Array protocol: repr | 3 int64 elements | 11,320.0 | 86.1 | 131.48× faster |
| coplanar | 4 points | 13,776.5 | 68.0 | 202.60× faster |
| coplanar | 1,024 points | 839,375.7 | 1,020.3 | 822.68× faster |
| get vector math | Python setting | — | 56.0 | — |
| set vector math | Python setting | — | 53.5 | — |
| vector math | Python setting | — | 845.4 | — |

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
