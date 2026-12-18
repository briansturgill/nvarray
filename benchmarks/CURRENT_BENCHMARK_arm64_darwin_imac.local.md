# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-18 08:34 MST on **imac.local**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2282/2291**
Output reuse at or above 2.0× NumPy: **212/272**
Median nvarray vs NumPy: **3.59× faster** · Average nvarray vs NumPy: **5.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 59.6 | 61.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.7 | 61.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 60.4 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,681.3 | 7,778.3 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,682.6 | 7,776.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.7 | 60.1 | 1.01× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 13,250.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 10,084.0 | 1.00× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,965.8 | 9,903.9 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 11,750.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,701.9 | 6,630.6 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,833.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,167.0 | 1.01× faster |
| arctan2 | 1,024 elements | 6,827.4 | 6,740.2 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 12,125.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,613.6 | 10,466.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,270.5 | 21,875.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,041.0 | 11,810.4 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,617.9 | 6,470.4 | 1.02× faster |
| arcsinh | 1,024 elements | 7,270.3 | 7,102.1 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,424.4 | 5,289.9 | 1.03× faster |
| arcsin | 1,024 elements | 4,521.8 | 4,403.4 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,169.0 | 6,005.3 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 11,750.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 13,083.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 12,333.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 215.5 | 208.4 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 9,979.5 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 10,000.0 | 1.04× faster |
| log1p | 1,024 elements | 4,600.2 | 4,424.8 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 9,208.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 9,000.0 | 1.04× faster |
| sinh | 1,024 elements | 3,504.2 | 3,345.7 | 1.05× faster |
| arccos | 1,024 elements | 4,174.0 | 3,977.1 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,784.4 | 5,497.2 | 1.05× faster |
| tan | 1,024 elements | 3,562.4 | 3,373.2 | 1.06× faster |
| Array method: reshape | 1,024 elements | 144.0 | 135.9 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 7,229.5 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,833.5 | 1.06× faster |
| arctan | 1,024 elements | 3,992.8 | 3,736.1 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,146.0 | 8,542.0 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,917.9 | 3,654.7 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,147.2 | 4,781.6 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,833.0 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,700.6 | 4,335.6 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,657.4 | 4,292.2 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 206.8 | 190.4 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,652.7 | 4,270.1 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.5 | 1.09× faster |
| log10 | 1,024 elements | 3,581.8 | 3,275.8 | 1.09× faster |
| exp | 1,024 elements | 2,760.2 | 2,523.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.3 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.5 | 1.10× faster |
| log2 | 1,024 elements | 3,310.9 | 3,006.5 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,476.1 | 4,055.9 | 1.10× faster |
| log | 1,024 elements | 3,255.3 | 2,949.6 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,734.2 | 11,524.8 | 1.10× faster |
| Array method: tolist | 3 elements | 110.3 | 99.8 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,458.5 | 1.11× faster |
| expm1 | 1,024 elements | 3,240.9 | 2,918.4 | 1.11× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,718.3 | 3,312.7 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,890.8 | 46,022.1 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,323.9 | 57,880.9 | 1.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,559.2 | 3,140.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,760.6 | 52,498.2 | 1.14× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,262.5 | 5,493.5 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.0 | 6,541.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| sin | 1,024 elements | 2,791.6 | 2,418.3 | 1.15× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,720.4 | 5,814.0 | 1.16× faster |
| cos | 1,024 elements | 2,853.2 | 2,458.8 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.0 | 500.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 151.4 | 129.8 | 1.17× faster |
| sin out | 512 elements | 1,783.3 | 1,525.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,446.0 | 38,000.0 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 3 elements | 154.8 | 130.6 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,247.8 | 1,052.0 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 542.0 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,500.0 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.4 | 83.8 | 1.20× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,721.1 | 3,087.9 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,098.6 | 89,136.8 | 1.21× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,620.0 | 88,754.3 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 101.9 | 83.2 | 1.22× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,061.6 | 15,457.6 | 1.23× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,264.0 | 4,243.6 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,891.7 | 11,138.2 | 1.25× faster |
| Array method: reshape | 3 elements | 143.8 | 114.7 | 1.25× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,072.5 | 11,084.6 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 459.0 | 1.27× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,558.3 | 2,790.8 | 1.28× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,560.4 | 2,785.0 | 1.28× faster |
| Array method: tolist.rows | 3 × 3 float64 | 172.9 | 134.1 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 365.5 | 277.8 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.7 | 99.7 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.8 | 82.1 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 712.1 | 532.2 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 833.0 | 1.35× faster |
| Array method: ravel | 3 elements | 97.8 | 71.5 | 1.37× faster |
| Array method: ravel | 1,024 elements | 97.8 | 71.5 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 395.5 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,478.8 | 1,075.3 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,264.5 | 5,958.5 | 1.39× faster |
| float64 | scalar 3 | 86.4 | 61.9 | 1.40× faster |
| float64 | scalar 1,024 | 86.3 | 61.6 | 1.40× faster |
| zeros | 1,024 elements | 241.7 | 171.9 | 1.41× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,318.9 | 5,904.8 | 1.41× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,798.5 | 7,652.5 | 1.41× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 299.6 | 212.3 | 1.41× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,883.7 | 4,162.5 | 1.41× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,931.6 | 4,163.3 | 1.42× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,420.6 | 5,890.6 | 1.43× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,924.2 | 4,121.1 | 1.44× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,974.7 | 7,616.2 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,537.6 | 5,911.3 | 1.44× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,996.9 | 4,143.5 | 1.45× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,574.7 | 5,912.4 | 1.45× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 300.5 | 205.7 | 1.46× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,549.5 | 2,427.7 | 1.46× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,679.7 | 5,921.5 | 1.47× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,102.0 | 4,161.6 | 1.47× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,073.4 | 4,138.4 | 1.47× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,661.4 | 5,900.7 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,638.2 | 5,881.6 | 1.47× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,112.0 | 4,161.3 | 1.47× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,668.7 | 5,900.6 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,628.4 | 1,107.7 | 1.47× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 278.0 | 189.0 | 1.47× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,108.1 | 4,141.8 | 1.47× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,670.8 | 5,875.4 | 1.48× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,798.2 | 5,921.0 | 1.49× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,842.4 | 5,945.5 | 1.49× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,782.6 | 5,891.7 | 1.49× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,166.0 | 4,130.0 | 1.49× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,853.1 | 5,912.7 | 1.50× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,855.3 | 5,910.4 | 1.50× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,789.7 | 5,839.7 | 1.51× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,393.6 | 922.9 | 1.51× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,890.7 | 5,884.3 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,653.5 | 1,089.5 | 1.52× faster |
| sqrt | 1,024 elements | 597.2 | 389.8 | 1.53× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 541.0 | 1.54× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 292.4 | 189.1 | 1.55× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 270.4 | 174.6 | 1.55× faster |
| nvarray | 1,024 elements | 245.9 | 158.5 | 1.55× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 269.2 | 172.4 | 1.56× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 270.4 | 172.3 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 278.0 | 174.7 | 1.59× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 258.6 | 162.4 | 1.59× faster |
| iterable | 3 elements | 93.5 | 58.6 | 1.60× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,633.6 | 7,881.4 | 1.60× faster |
| sqrt out | 512 elements | 420.9 | 262.5 | 1.60× faster |
| iterable | 1,024 elements | 93.7 | 58.1 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| maximum | 1,024 elements | 496.1 | 305.7 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,380.0 | 3,263.9 | 1.65× faster |
| minimum | 1,024 elements | 496.8 | 300.2 | 1.65× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,316.1 | 6,726.1 | 1.68× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,545.9 | 3,287.6 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,316.6 | 778.4 | 1.69× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 625.0 | 1.70× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 293.5 | 171.8 | 1.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 437.5 | 1.71× faster |
| empty | 1,024 elements | 147.0 | 85.6 | 1.72× faster |
| empty | 3 elements | 118.9 | 68.8 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,486.5 | 1,438.1 | 1.73× faster |
| Array method: flatten | 1,024 elements | 341.3 | 196.5 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 985.1 | 565.3 | 1.74× faster |
| zeros | 3 elements | 126.0 | 72.3 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 147.7 | 84.6 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 729.5 | 417.0 | 1.75× faster |
| frombuffer.writable | 3 elements | 146.6 | 83.7 | 1.75× faster |
| nvarray | 3 elements | 128.0 | 72.8 | 1.76× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 531.9 | 301.7 | 1.76× faster |
| sin out | 8 elements | 264.6 | 150.0 | 1.76× faster |
| Array method: copy | 1,024 elements | 337.2 | 188.4 | 1.79× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| concatenate | 1,024 elements | 700.3 | 389.0 | 1.80× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 391.8 | 215.4 | 1.82× faster |
| bitwise or | 1,024 elements | 449.7 | 246.0 | 1.83× faster |
| bitwise xor | 1,024 elements | 450.7 | 245.9 | 1.83× faster |
| bitwise and | 1,024 elements | 451.5 | 246.1 | 1.83× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,956.6 | 7,055.1 | 1.84× faster |
| arcsinh | 3 elements | 258.8 | 140.3 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 572.9 | 308.3 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,039.2 | 1,095.1 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 391.6 | 209.0 | 1.87× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,528.5 | 2,941.1 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 435.5 | 1.88× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,958.4 | 32,309.9 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 433.4 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,166.0 | 1.89× faster |
| arcsin | 3 elements | 247.3 | 130.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,348.4 | 1,237.4 | 1.90× faster |
| add | 1,024 elements | 457.6 | 240.1 | 1.91× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,077.6 | 51,440.9 | 1.91× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 392.4 | 205.0 | 1.91× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| divide | 1,024 elements | 482.9 | 251.6 | 1.92× faster |
| arctan | 3 elements | 248.0 | 129.1 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,125.0 | 1.93× faster |
| right shift | 1,024 elements | 490.0 | 254.5 | 1.93× faster |
| true divide | 1,024 elements | 484.9 | 251.6 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.4 | 241.4 | 1.93× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 385.8 | 199.4 | 1.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.4 | 241.4 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.9 | 149.7 | 1.94× faster |
| operator.xor | 1,024 elements | 467.8 | 241.4 | 1.94× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 265.8 | 137.0 | 1.94× faster |
| subtract | 1,024 elements | 456.0 | 234.7 | 1.94× faster |
| size | 1,024 elements | 144.9 | 74.4 | 1.95× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 265.8 | 136.3 | 1.95× faster |
| sinh | 3 elements | 245.4 | 125.8 | 1.95× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 392.3 | 201.0 | 1.95× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.7 | 148.4 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 841.9 | 430.8 | 1.95× faster |
| expm1 | 3 elements | 245.0 | 125.1 | 1.96× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,543.9 | 2,827.5 | 1.96× faster |
| size | 3 elements | 145.3 | 74.1 | 1.96× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 278.1 | 141.8 | 1.96× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 394.8 | 201.1 | 1.96× faster |
| log1p | 3 elements | 248.4 | 126.5 | 1.96× faster |
| left shift | 1,024 elements | 459.6 | 233.8 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 865.2 | 439.7 | 1.97× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 409.3 | 207.7 | 1.97× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,554.5 | 2,817.6 | 1.97× faster |
| ndim | 1,024 elements | 122.1 | 61.8 | 1.98× faster |
| log2 | 3 elements | 245.3 | 124.1 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,083.5 | 1.98× faster |
| log10 | 3 elements | 245.9 | 124.0 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 871.5 | 439.2 | 1.98× faster |
| integer absolute | 1,024 elements, int64 | 406.2 | 204.4 | 1.99× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 770.5 | 387.7 | 1.99× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 773.6 | 388.1 | 1.99× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 828.3 | 415.0 | 2.00× faster |
| log | 3 elements | 245.5 | 122.9 | 2.00× faster |
| operator.right shift | 1,024 elements | 503.3 | 251.9 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,104.5 | 2.00× faster |
| ndim | 3 elements | 122.2 | 61.1 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.3 | 364.9 | 2.00× faster |
| exp | 3 elements | 243.5 | 121.5 | 2.00× faster |
| Output reuse: ceil | 512 × 3, float64 | 392.1 | 194.5 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 713.9 | 353.5 | 2.02× faster |
| Output reuse: divide | 512 × 3, float64 | 636.7 | 315.2 | 2.02× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,038.1 | 1,503.8 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,439.6 | 2,189.6 | 2.03× faster |
| frombuffer | 3 elements | 165.7 | 81.7 | 2.03× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 316.3 | 155.8 | 2.03× faster |
| Output reuse: sign | 512 × 3, float64 | 988.0 | 485.7 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,573.7 | 772.8 | 2.04× faster |
| arange | 1,024 elements | 426.7 | 209.5 | 2.04× faster |
| frombuffer | 1,024 elements | 164.2 | 80.6 | 2.04× faster |
| Arguments: empty like shape | 8 × 3, float64 | 267.0 | 131.0 | 2.04× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,327.6 | 1,136.8 | 2.05× faster |
| Output reuse: rint | 512 × 3, float64 | 385.2 | 188.1 | 2.05× faster |
| Output reuse: add | 512 × 3, float64 | 552.8 | 269.6 | 2.05× faster |
| integer abs | 1,024 elements, int64 | 402.6 | 196.1 | 2.05× faster |
| operator.left shift | 1,024 elements | 476.1 | 231.8 | 2.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 494.6 | 240.8 | 2.05× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 770.5 | 375.0 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 400.5 | 194.3 | 2.06× faster |
| Array method: copy | 3 elements | 170.2 | 82.2 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.7 | 2.07× faster |
| Array method: flatten | 3 elements | 175.1 | 84.4 | 2.07× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 317.0 | 152.5 | 2.08× faster |
| arctan2 | 3 elements | 266.9 | 128.2 | 2.08× faster |
| nanmax | 1,024 elements, finite/NaN | 1,641.0 | 788.1 | 2.08× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 364.0 | 174.8 | 2.08× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 315.3 | 151.2 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,576.0 | 755.2 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,643.3 | 786.8 | 2.09× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 290.6 | 139.1 | 2.09× faster |
| divmod | 1,024 elements | 5,259.1 | 2,506.2 | 2.10× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 317.5 | 151.3 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 898.2 | 427.5 | 2.10× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 317.1 | 150.9 | 2.10× faster |
| invert | 1,024 elements | 401.4 | 190.8 | 2.10× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 292.0 | 138.7 | 2.11× faster |
| Output reuse: degrees | 8 × 3, float64 | 224.5 | 106.6 | 2.11× faster |
| multiply | 1,024 elements | 454.4 | 215.7 | 2.11× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 290.1 | 137.5 | 2.11× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 150.0 | 2.11× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 300.5 | 142.3 | 2.11× faster |
| integer add | 1,024 elements, int64 | 449.0 | 212.4 | 2.11× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 322.8 | 152.4 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 293.1 | 138.2 | 2.12× faster |
| bitwise not | 1,024 elements | 403.9 | 190.3 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 919.9 | 433.3 | 2.12× faster |
| square | 1,024 elements | 415.1 | 195.3 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.5 | 333.0 | 2.13× faster |
| empty like | 3 elements | 184.2 | 86.3 | 2.13× faster |
| reshape | 1,024 elements | 414.8 | 194.0 | 2.14× faster |
| abs | 1,024 elements | 412.8 | 193.0 | 2.14× faster |
| bitwise invert | 1,024 elements | 405.9 | 189.5 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 702.8 | 328.1 | 2.14× faster |
| integer positive | 1,024 elements, int64 | 404.9 | 188.2 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 786.0 | 362.8 | 2.17× faster |
| integer subtract | 1,024 elements, int64 | 449.2 | 207.1 | 2.17× faster |
| rint | 1,024 elements | 402.9 | 185.4 | 2.17× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 320,381.9 | 147,423.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,479.0 | 2.18× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 321.6 | 147.7 | 2.18× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 729.2 | 334.8 | 2.18× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 139.5 | 2.18× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,018.5 | 6,430.7 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 724.2 | 331.9 | 2.18× faster |
| trunc | 1,024 elements | 420.6 | 192.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,333.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,708.0 | 4,437.5 | 2.19× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 322.5 | 147.4 | 2.19× faster |
| negative | 1,024 elements | 418.1 | 190.9 | 2.19× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 358.1 | 163.5 | 2.19× faster |
| Array method: astype | 3 elements | 213.7 | 97.4 | 2.19× faster |
| Output reuse: subtract | 512 × 3, float64 | 552.7 | 251.7 | 2.20× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 330.2 | 150.3 | 2.20× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,565.8 | 1,622.9 | 2.20× faster |
| absolute | 1,024 elements | 410.9 | 186.9 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 206.0 | 93.6 | 2.20× faster |
| Output reuse: sum | 512 × 3, float64 | 4,191.5 | 1,903.2 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.2 | 330.7 | 2.21× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 99,748.3 | 45,236.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 4,250.0 | 2.21× faster |
| isnan | 1,024 elements | 386.3 | 175.0 | 2.21× faster |
| integer operator.positive | 1,024 elements, int64 | 408.9 | 185.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,395.5 | 4,250.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 960.6 | 434.3 | 2.21× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 24,343.4 | 11,002.6 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 796.2 | 359.2 | 2.22× faster |
| isinf | 1,024 elements | 385.5 | 173.9 | 2.22× faster |
| Output reuse: multiply | 512 × 3, float64 | 558.4 | 251.8 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 317.7 | 143.2 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 150.0 | 2.22× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 533.6 | 240.0 | 2.22× faster |
| integer floor divide | 1,024 elements, int64 | 1,605.3 | 721.9 | 2.22× faster |
| Output reuse: radians | 8 × 3, float64 | 224.4 | 100.6 | 2.23× faster |
| integer minimum | 1,024 elements, int64 | 507.1 | 227.2 | 2.23× faster |
| ceil | 1,024 elements | 408.7 | 183.1 | 2.23× faster |
| integer maximum | 1,024 elements, int64 | 507.7 | 227.1 | 2.24× faster |
| random.rand | 1,024 elements | 3,778.4 | 1,689.3 | 2.24× faster |
| concatenate | 3 elements | 395.8 | 176.8 | 2.24× faster |
| Output reuse: isfinite | 512 × 3, float64 | 358.9 | 160.1 | 2.24× faster |
| Array protocol: unpickle | 3 int64 elements | 1,913.1 | 852.4 | 2.24× faster |
| fmin | 1,024 elements | 511.8 | 227.8 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 935.4 | 416.3 | 2.25× faster |
| arccos | 3 elements | 234.2 | 104.2 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 464.5 | 206.6 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 287.2 | 127.7 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.3 | 328.7 | 2.25× faster |
| fmax | 1,024 elements | 512.2 | 227.7 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.6 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,985.0 | 881.5 | 2.25× faster |
| operator.floordiv | 1,024 elements | 1,618.5 | 718.0 | 2.25× faster |
| integer equal | 1,024 elements, int64 | 431.7 | 191.4 | 2.26× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 336.2 | 149.0 | 2.26× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 357.9 | 158.6 | 2.26× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 357.3 | 158.3 | 2.26× faster |
| integer less | 1,024 elements, int64 | 432.2 | 191.2 | 2.26× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 357.2 | 157.9 | 2.26× faster |
| shape | 1,024 elements | 134.2 | 59.3 | 2.26× faster |
| Column-major output: add | 16 × 8, float64, transposed | 362.1 | 160.0 | 2.26× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 357.4 | 157.9 | 2.26× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,162.5 | 954.2 | 2.27× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.1 | 203.8 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 433.6 | 191.2 | 2.27× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 363.3 | 160.1 | 2.27× faster |
| Column-major output: add | 16 × 8, int64, transposed | 359.0 | 158.1 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 691.4 | 304.4 | 2.27× faster |
| integer greater equal | 1,024 elements, int64 | 435.9 | 191.8 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 435.1 | 191.2 | 2.28× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 358.4 | 157.4 | 2.28× faster |
| shape | 3 elements | 135.2 | 59.3 | 2.28× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 357.7 | 156.7 | 2.28× faster |
| floor | 1,024 elements | 429.9 | 188.2 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 513.3 | 224.5 | 2.29× faster |
| cos | 3 elements | 236.9 | 103.6 | 2.29× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 358.9 | 156.8 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 731.0 | 319.3 | 2.29× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 359.9 | 157.2 | 2.29× faster |
| sin | 3 elements | 237.0 | 103.5 | 2.29× faster |
| atleast 1d | 3 elements | 161.8 | 70.6 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 414.0 | 180.3 | 2.30× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 362.1 | 157.6 | 2.30× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 386.2 | 168.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 715.5 | 311.2 | 2.30× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 346.3 | 150.6 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,250.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,994.1 | 864.9 | 2.31× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 377.4 | 163.5 | 2.31× faster |
| atleast 1d | 1,024 elements | 162.6 | 70.4 | 2.31× faster |
| integer not equal | 1,024 elements, int64 | 442.1 | 191.2 | 2.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 916.7 | 395.8 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 968.8 | 417.6 | 2.32× faster |
| tan | 3 elements | 237.5 | 102.3 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 266.0 | 114.5 | 2.32× faster |
| Output reuse: floor divide | 8 × 3, float64 | 487.9 | 209.9 | 2.32× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 413.4 | 177.5 | 2.33× faster |
| Output reuse: isinf | 512 × 3, float64 | 370.0 | 158.8 | 2.33× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,557.6 | 4,959.1 | 2.33× faster |
| Output reuse: signbit | 512 × 3, float64 | 325.6 | 139.6 | 2.33× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 187.5 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 375.0 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 414.7 | 177.4 | 2.34× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 372.9 | 159.5 | 2.34× faster |
| Column-major output: square | 16 × 8, float64, transposed | 338.1 | 144.6 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 370.1 | 158.2 | 2.34× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,551.0 | 4,933.4 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 742.4 | 316.7 | 2.34× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 369.1 | 157.4 | 2.34× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 367.8 | 156.8 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 445.9 | 190.0 | 2.35× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,556.6 | 4,921.4 | 2.35× faster |
| copysign | 3 elements | 264.2 | 112.5 | 2.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 314.7 | 134.0 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 611.2 | 260.1 | 2.35× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,559.8 | 4,918.4 | 2.35× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 365.8 | 155.6 | 2.35× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,633.9 | 4,947.0 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 719.7 | 305.8 | 2.35× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,615.6 | 4,934.2 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 733.4 | 311.5 | 2.35× faster |
| Column-major output: less | 16 × 8, float64, transposed | 366.0 | 155.4 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 612.0 | 259.8 | 2.36× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,535.9 | 4,895.3 | 2.36× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,682.7 | 6,655.0 | 2.36× faster |
| fmin.different | 1,024 elements | 492.4 | 208.9 | 2.36× faster |
| isnan | 3 elements | 238.1 | 101.0 | 2.36× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,231.5 | 3,065.5 | 2.36× faster |
| integer operator.less | 1,024 elements, int64 | 448.0 | 189.8 | 2.36× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.9 | 155.8 | 2.36× faster |
| Array method: max | 1,024 elements | 470.2 | 199.1 | 2.36× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,550.5 | 4,890.5 | 2.36× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 368.4 | 155.9 | 2.36× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 367.8 | 155.6 | 2.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.7 | 189.8 | 2.36× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,627.6 | 4,915.6 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,250.0 | 2.37× faster |
| count nonzero | 16,384 values, packed bool | 754.6 | 318.6 | 2.37× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,622.2 | 4,907.0 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 724.3 | 305.7 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.5 | 190.5 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 725.4 | 306.0 | 2.37× faster |
| operator.divmod | 1,024 elements | 2,235.5 | 942.9 | 2.37× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,632.6 | 4,906.0 | 2.37× faster |
| Output reuse: divmod | 8 × 3, float64 | 766.1 | 322.9 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,967.3 | 827.8 | 2.38× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 955.2 | 401.9 | 2.38× faster |
| squared length | 16,384 values, packed bool | 756.1 | 318.0 | 2.38× faster |
| integer divmod | 1,024 elements, int64 | 2,218.9 | 933.2 | 2.38× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,636.3 | 4,885.6 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 535.5 | 224.7 | 2.38× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 334.6 | 140.3 | 2.38× faster |
| isinf | 3 elements | 238.3 | 99.7 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,160.1 | 9,269.5 | 2.39× faster |
| isfinite | 1,024 elements | 374.9 | 156.7 | 2.39× faster |
| integer operator.greater | 1,024 elements, int64 | 454.1 | 189.8 | 2.39× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.6 | 165.3 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,180.5 | 911.0 | 2.39× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 336.1 | 140.4 | 2.39× faster |
| reshape | 3 elements | 415.6 | 173.4 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 802.1 | 334.3 | 2.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 597.3 | 248.9 | 2.40× faster |
| Array method: min | 1,024 elements | 477.1 | 198.8 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 794.6 | 330.9 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 1,958.0 | 2.40× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 336.2 | 139.8 | 2.40× faster |
| signbit | 3 elements | 231.1 | 96.0 | 2.41× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,495.8 | 5,190.3 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 631.0 | 262.0 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.3 | 256.5 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.3 | 256.8 | 2.41× faster |
| array | 3 elements | 225.1 | 93.3 | 2.41× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 337.8 | 139.9 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.5 | 189.8 | 2.42× faster |
| isfinite | 3 elements | 239.1 | 98.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 484.3 | 200.0 | 2.42× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 693.1 | 285.3 | 2.43× faster |
| Arguments: interp period | 512 elements | 9,506.3 | 3,912.5 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 700.2 | 288.1 | 2.43× faster |
| Arguments: bincount weights | 8 elements | 342.9 | 141.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 718.9 | 295.6 | 2.43× faster |
| integer floor divide | 3 elements, int64 | 254.7 | 104.7 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,917.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,937.5 | 3,667.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,977.7 | 811.0 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 619.3 | 253.9 | 2.44× faster |
| normalize | 1,024 elements | 1,458.8 | 597.9 | 2.44× faster |
| signbit | 1,024 elements | 358.3 | 146.8 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 480.4 | 196.8 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 493.1 | 201.8 | 2.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 997.9 | 408.3 | 2.44× faster |
| pow | 3 elements | 276.3 | 112.9 | 2.45× faster |
| power | 3 elements | 276.3 | 112.9 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 256.2 | 2.45× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,013.0 | 6,129.1 | 2.45× faster |
| fromiter | 3 elements | 363.4 | 148.3 | 2.45× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,518.5 | 21,422.9 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,583.5 | 3,500.0 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,120.3 | 9,018.1 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 744.0 | 303.1 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,666.5 | 2.45× faster |
| Arguments: fromiter count | 8 Python integers | 427.7 | 174.2 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 246.6 | 100.3 | 2.46× faster |
| degrees | 3 elements | 229.8 | 93.1 | 2.47× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,049.1 | 6,501.3 | 2.47× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.0 | 3,875.0 | 2.47× faster |
| operator.divmod | 3 elements | 610.6 | 246.7 | 2.48× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 610.4 | 246.6 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 639.0 | 258.1 | 2.48× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,125.0 | 6,512.7 | 2.48× faster |
| copy | 1,024 elements | 452.4 | 182.5 | 2.48× faster |
| integer mod | 3 elements, int64 | 256.6 | 103.5 | 2.48× faster |
| integer remainder | 3 elements, int64 | 256.6 | 103.4 | 2.48× faster |
| rad2deg | 3 elements | 231.2 | 93.1 | 2.48× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 402.8 | 162.1 | 2.48× faster |
| copysign | 1,024 elements | 707.3 | 284.6 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 734.9 | 295.6 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,604.5 | 3,458.5 | 2.49× faster |
| count nonzero | 3 elements | 166.5 | 66.9 | 2.49× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,649.5 | 21,552.3 | 2.49× faster |
| radians | 3 elements | 229.6 | 92.2 | 2.49× faster |
| deg2rad | 3 elements | 229.5 | 92.1 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 688.6 | 276.0 | 2.49× faster |
| transpose | 16 × 64 | 244.1 | 97.8 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 713.7 | 285.8 | 2.50× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 435.4 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 681.6 | 272.8 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 356.8 | 142.6 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 681.5 | 272.3 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 360.4 | 143.9 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 360.4 | 143.9 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 688.5 | 274.9 | 2.50× faster |
| empty like | 1,024 elements | 212.4 | 84.8 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 729.0 | 291.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,604.5 | 3,833.0 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.8 | 250.0 | 2.51× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,368.1 | 6,119.7 | 2.51× faster |
| transpose | 1 × 3 | 245.4 | 97.7 | 2.51× faster |
| Array protocol: pickle | 3 int64 elements | 2,793.7 | 1,111.9 | 2.51× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,801.8 | 6,684.5 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,160.2 | 859.4 | 2.51× faster |
| column stack | 1,024 elements | 1,880.4 | 747.7 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,959.0 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,958.0 | 2.52× faster |
| unravel index | 3 elements | 470.5 | 187.0 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.6 | 249.3 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 753.7 | 299.3 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 697.6 | 277.0 | 2.52× faster |
| bincount | 3 elements | 241.6 | 95.9 | 2.52× faster |
| bitwise not | 3 elements | 231.2 | 91.6 | 2.52× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 393.5 | 155.9 | 2.52× faster |
| hypot | 3 elements | 258.2 | 102.2 | 2.53× faster |
| maximum | 3 elements | 258.2 | 102.2 | 2.53× faster |
| integer divmod | 3 elements, int64 | 595.4 | 235.3 | 2.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 715.8 | 282.6 | 2.53× faster |
| logical and | 3 elements | 263.4 | 103.9 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,163.2 | 852.2 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,161.9 | 850.6 | 2.54× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 254.2 | 100.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,083.2 | 1,212.9 | 2.54× faster |
| minimum | 3 elements | 258.9 | 101.8 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 516.7 | 203.1 | 2.54× faster |
| bitwise invert | 3 elements | 233.1 | 91.6 | 2.54× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 333.4 | 131.0 | 2.55× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,039.1 | 6,691.0 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 579.2 | 2.55× faster |
| square | 3 elements | 244.2 | 95.6 | 2.55× faster |
| around.decimals | 1,024 elements | 1,988.9 | 778.5 | 2.55× faster |
| round.decimals | 1,024 elements | 1,995.6 | 781.1 | 2.55× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,652.4 | 6,125.4 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 796.6 | 311.5 | 2.56× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,111.1 | 6,689.5 | 2.56× faster |
| invert | 3 elements | 233.9 | 91.4 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,610.5 | 629.2 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 797.4 | 311.5 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 579.1 | 225.6 | 2.57× faster |
| integer absolute | 3 elements, int64 | 232.1 | 90.4 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 627.1 | 244.2 | 2.57× faster |
| integer abs | 3 elements, int64 | 232.2 | 90.4 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,205.4 | 857.7 | 2.57× faster |
| squared distance | 1,024 elements | 982.3 | 381.7 | 2.57× faster |
| integer negative | 3 elements, int64 | 230.1 | 89.4 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.8 | 857.6 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 545.8 | 211.6 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,312.5 | 4,375.0 | 2.59× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,421.6 | 549.7 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 4,395.5 | 2.59× faster |
| squared length | 128 values, packed bool | 154.0 | 59.5 | 2.59× faster |
| rint | 3 elements | 237.6 | 91.8 | 2.59× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 487.5 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 806.0 | 311.2 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,100.6 | 1,195.5 | 2.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 807.9 | 311.2 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 220.1 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,085.8 | 1,186.4 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 551.8 | 212.0 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 699.2 | 268.2 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 693.5 | 266.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 529.3 | 203.0 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.3 | 258.5 | 2.61× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,832.2 | 1,084.9 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.7 | 220.9 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 578.5 | 221.5 | 2.61× faster |
| isscalar | 3 elements | 468.4 | 179.3 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.5 | 258.1 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 701.2 | 268.2 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.7 | 254.9 | 2.62× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,627.4 | 622.2 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.7 | 217.8 | 2.62× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 562.4 | 214.9 | 2.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,445.8 | 5,900.0 | 2.62× faster |
| result type | 1,024 elements | 134.3 | 51.3 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 730.0 | 278.8 | 2.62× faster |
| isscalar | 1,024 elements | 468.1 | 178.7 | 2.62× faster |
| result type | 3 elements | 134.4 | 51.3 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.1 | 255.2 | 2.62× faster |
| atleast 2d | 3 elements | 313.9 | 119.7 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 527.4 | 201.1 | 2.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,454.2 | 5,891.7 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,643.2 | 626.3 | 2.62× faster |
| sign | 1,024 elements | 980.6 | 373.6 | 2.62× faster |
| sign | 3 elements | 238.0 | 90.6 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 270.1 | 102.7 | 2.63× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 396,951.4 | 150,916.8 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 628.4 | 238.9 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.6 | 217.3 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 528.0 | 200.7 | 2.63× faster |
| linalg.norm | 1,024 elements | 816.9 | 310.1 | 2.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,693.8 | 5,956.3 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.9 | 217.4 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,092.4 | 793.5 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| atleast 2d | 1,024 elements | 314.5 | 119.2 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.0 | 86.4 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,086.1 | 1,169.3 | 2.64× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,212.8 | 1,974.2 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 576.5 | 218.3 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 697.6 | 264.0 | 2.64× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,944.6 | 735.7 | 2.64× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 807.8 | 305.3 | 2.65× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,669.8 | 1,762.6 | 2.65× faster |
| Arguments: astype dtype | 8 × 3, float64 | 222.6 | 84.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,880.3 | 709.5 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 3,958.0 | 2.65× faster |
| integer maximum | 3 elements, int64 | 255.5 | 96.3 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,396.0 | 4,291.0 | 2.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,104.0 | 792.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,416.0 | 4,292.0 | 2.66× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 244.5 | 91.9 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.9 | 218.6 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.8 | 146.7 | 2.66× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,286.6 | 6,113.2 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 582.0 | 218.4 | 2.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.3 | 387.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 697.9 | 261.4 | 2.67× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 803.6 | 300.6 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.5 | 215.2 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 737.1 | 275.6 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 742.2 | 277.5 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.5 | 4,375.0 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 693.7 | 259.1 | 2.68× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 254.4 | 95.0 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 578.8 | 216.1 | 2.68× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 660.0 | 246.4 | 2.68× faster |
| searchsorted | 1,024 elements | 8,126.9 | 3,034.0 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 626.0 | 233.6 | 2.68× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 253.7 | 94.6 | 2.68× faster |
| integer minimum | 3 elements, int64 | 254.8 | 95.0 | 2.68× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,481.2 | 7,262.2 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 792.0 | 2.68× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 723.0 | 268.9 | 2.69× faster |
| vstack | 1,024 elements | 1,487.2 | 552.8 | 2.69× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,871.6 | 4,411.0 | 2.69× faster |
| sqrt | 3 elements | 228.0 | 84.7 | 2.69× faster |
| Output reuse: floor | 8 × 3, float64 | 209.7 | 77.9 | 2.69× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,888.2 | 4,411.6 | 2.69× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.3 | 677.7 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,687.5 | 4,333.5 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,331.5 | 863.6 | 2.70× faster |
| Output reuse: negative | 8 × 3, float64 | 211.7 | 78.4 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 212.9 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 683.6 | 252.8 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 729.5 | 269.7 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 589.2 | 217.8 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,416.0 | 4,958.0 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.8 | 248.4 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.8 | 248.4 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,063.0 | 3,708.0 | 2.71× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,047.6 | 1,122.7 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,770.5 | 4,333.0 | 2.72× faster |
| abs | 3 elements | 234.2 | 86.2 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,417.0 | 4,937.5 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,835.8 | 675.5 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,541.5 | 3,875.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.2 | 257.2 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.5 | 232.6 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 597.7 | 219.4 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 585.8 | 215.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,104.5 | 3,708.0 | 2.73× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 549.7 | 201.7 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,835.7 | 672.8 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 608.6 | 223.0 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 594.6 | 217.8 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 594.1 | 217.6 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.5 | 4,791.5 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.4 | 228.2 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,961.4 | 717.8 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 229.5 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 728.8 | 266.6 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.8 | 229.5 | 2.74× faster |
| Output reuse: mean | 512 × 3, float64 | 5,210.2 | 1,903.8 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 708.8 | 258.8 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 629.2 | 229.7 | 2.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 709.1 | 258.8 | 2.74× faster |
| Arguments: reshape copy | 8 × 3, float64 | 666.1 | 243.1 | 2.74× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 391.1 | 142.7 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 228.8 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 602.9 | 219.7 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,042.0 | 4,750.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 588.3 | 214.2 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 727.2 | 264.6 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.6 | 207.4 | 2.75× faster |
| fabs | 3 elements | 242.5 | 88.1 | 2.75× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,798.2 | 3,195.8 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 753.3 | 273.3 | 2.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 735.0 | 266.6 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 237.4 | 86.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 4,270.5 | 2.76× faster |
| column stack | 3 elements | 1,080.3 | 391.1 | 2.76× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 717.9 | 259.9 | 2.76× faster |
| absolute | 3 elements | 237.0 | 85.8 | 2.76× faster |
| 2D vector absolute value | pre-existing rows | 235.1 | 85.0 | 2.77× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,020.5 | 3,250.0 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 585.3 | 210.6 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.0 | 3,083.0 | 2.78× faster |
| trunc | 3 elements | 243.9 | 87.6 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,011.7 | 722.3 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.5 | 204.4 | 2.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 870.8 | 312.5 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,037.1 | 730.8 | 2.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 529.6 | 189.9 | 2.79× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.8 | 554.2 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 701.3 | 251.3 | 2.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.8 | 662.0 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.3 | 226.7 | 2.79× faster |
| flip | 1,024 elements | 270.8 | 96.6 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,645.5 | 3,084.0 | 2.80× faster |
| diag | 32 elements | 905.9 | 323.0 | 2.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,208.5 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.1 | 226.7 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| integer power | 1,024 elements, int64 | 1,815.0 | 645.6 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.8 | 225.6 | 2.81× faster |
| integer pow | 1,024 elements, int64 | 1,813.2 | 643.7 | 2.82× faster |
| flip | 3 elements | 273.0 | 96.9 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 581.2 | 206.1 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,491.7 | 883.3 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,491.9 | 883.3 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 638.8 | 226.4 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.7 | 882.8 | 2.82× faster |
| diagonal | 32 × 32 | 402.1 | 142.4 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.8 | 882.8 | 2.82× faster |
| negative | 3 elements | 237.0 | 83.9 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.8 | 882.8 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 267.2 | 94.4 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 660.5 | 232.9 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,014.0 | 709.6 | 2.84× faster |
| fmin | 3 elements | 272.8 | 96.1 | 2.84× faster |
| diagonal | 1 × 3 | 404.4 | 142.4 | 2.84× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 846.1 | 297.9 | 2.84× faster |
| fmax | 3 elements | 272.7 | 96.0 | 2.84× faster |
| ix  | 1,024 elements | 1,297.4 | 456.7 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 703.4 | 247.6 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,737.5 | 960.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 746.4 | 261.7 | 2.85× faster |
| integer positive | 3 elements, int64 | 231.9 | 81.1 | 2.86× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,157.5 | 404.6 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 236.9 | 82.7 | 2.86× faster |
| squeeze | 1 × 3 | 197.7 | 69.0 | 2.87× faster |
| arange | 3 elements | 257.6 | 89.9 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 429.0 | 149.7 | 2.87× faster |
| operator.floordiv | 3 elements | 274.1 | 95.6 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 580.7 | 202.5 | 2.87× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 580.8 | 202.5 | 2.87× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 595.0 | 207.2 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 706.4 | 245.8 | 2.87× faster |
| 3D vector component-wise division | pre-existing rows | 271.7 | 94.3 | 2.88× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,065.7 | 3,489.9 | 2.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 619.8 | 214.7 | 2.89× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,077.5 | 3,490.6 | 2.89× faster |
| positive | 3 elements | 234.2 | 81.1 | 2.89× faster |
| nonzero | 3 elements | 347.1 | 120.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,146.0 | 4,541.0 | 2.89× faster |
| logical not | 3 elements | 235.7 | 81.4 | 2.90× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 595.6 | 205.6 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.5 | 791.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,967.4 | 679.0 | 2.90× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,725.4 | 3,700.7 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 709.8 | 244.8 | 2.90× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 597.6 | 205.8 | 2.90× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,018.0 | 1,037.3 | 2.91× faster |
| bool | scalar 3 | 165.3 | 56.8 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,166.5 | 4,521.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 770.5 | 2.92× faster |
| Array method: sum | 1,024 elements | 576.4 | 196.9 | 2.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 693.0 | 236.7 | 2.93× faster |
| Output reuse: right shift | 512 × 3, int64 | 596.1 | 203.3 | 2.93× faster |
| fliplr | 3 elements | 233.6 | 79.6 | 2.93× faster |
| logical xor | 3 elements | 261.3 | 89.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,458.0 | 4,583.0 | 2.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.0 | 236.3 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.0 | 231.4 | 2.94× faster |
| Output reuse: vecdot | 8 × 3, float64 | 538.0 | 182.8 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,520.5 | 1,875.0 | 2.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 596.9 | 202.7 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 737.6 | 250.3 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.7 | 230.3 | 2.95× faster |
| ix  | 3 elements | 1,290.8 | 437.6 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,456.6 | 1,171.7 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,286.0 | 774.7 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.0 | 879.6 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.3 | 879.7 | 2.95× faster |
| matmul | 1,024 elements | 652.3 | 220.9 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.0 | 879.6 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,417.0 | 4,542.0 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.9 | 879.6 | 2.96× faster |
| random.uniform | 1,024 elements | 5,094.1 | 1,723.2 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.4 | 879.1 | 2.96× faster |
| round.decimals | 3 elements | 1,461.6 | 494.1 | 2.96× faster |
| fliplr | 1,024 elements | 234.5 | 79.2 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,044.0 | 2,715.3 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 758.1 | 255.9 | 2.96× faster |
| bool | scalar 1,024 | 166.3 | 56.1 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,174.8 | 732.5 | 2.97× faster |
| around.decimals | 3 elements | 1,424.3 | 479.7 | 2.97× faster |
| integer operator.negative | 3 elements, int64 | 241.1 | 81.2 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,961.1 | 660.2 | 2.97× faster |
| floor | 3 elements | 234.6 | 78.9 | 2.97× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 929.2 | 312.5 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 694.7 | 233.4 | 2.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.2 | 951.7 | 2.98× faster |
| divide | 3 elements | 250.4 | 84.1 | 2.98× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,775.0 | 595.8 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 744.0 | 249.7 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,792.0 | 4,292.0 | 2.98× faster |
| Array method: astype | 1,024 elements | 655.4 | 219.9 | 2.98× faster |
| dot | 1,024 elements | 503.9 | 168.9 | 2.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 705.1 | 236.2 | 2.99× faster |
| integer operator.invert | 3 elements, int64 | 243.3 | 81.5 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 726.6 | 243.2 | 2.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 706.2 | 236.3 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.5 | 4,292.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,083.0 | 4,375.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,104.5 | 4,375.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| true divide | 3 elements | 251.3 | 83.8 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,879.5 | 5,627.6 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 723.5 | 240.9 | 3.00× faster |
| Output reuse: maximum | 512 × 3, float64 | 922.7 | 306.4 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.3 | 229.2 | 3.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,309.5 | 1,430.8 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.8 | 226.2 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 226.1 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 722.4 | 239.4 | 3.02× faster |
| Output reuse: minimum | 512 × 3, float64 | 924.9 | 306.4 | 3.02× faster |
| determinant | 32 × 32 | 4,831.9 | 1,600.2 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.2 | 229.2 | 3.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,286.0 | 756.8 | 3.02× faster |
| logical or | 3 elements | 263.7 | 87.3 | 3.02× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 606.6 | 200.8 | 3.02× faster |
| add | 3 elements | 259.6 | 85.9 | 3.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,582.4 | 854.2 | 3.02× faster |
| linalg.det | 32 × 32 | 4,837.0 | 1,599.5 | 3.02× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,803.9 | 5,555.7 | 3.02× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,585.0 | 853.8 | 3.03× faster |
| Arguments: searchsorted right | 512 elements | 668.7 | 220.8 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.9 | 856.1 | 3.03× faster |
| Arguments: ones like shape | 512 × 3, float64 | 947.9 | 312.5 | 3.03× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,666.9 | 3,186.5 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,214.4 | 726.6 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 792.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 792.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 791.5 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.8 | 227.9 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.8 | 848.0 | 3.05× faster |
| integer operator.absolute | 3 elements, int64 | 243.1 | 79.6 | 3.05× faster |
| broadcast arrays | 1,024 elements | 749.8 | 245.5 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.4 | 848.8 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.5 | 1,500.0 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.6 | 225.6 | 3.06× faster |
| Output reuse: abs | 8 × 3, float64 | 208.1 | 68.0 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 461.3 | 150.7 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.2 | 224.4 | 3.06× faster |
| ceil | 3 elements | 234.0 | 76.4 | 3.06× faster |
| broadcast arrays | 3 elements | 749.2 | 244.6 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 461.6 | 150.7 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 698.2 | 227.9 | 3.06× faster |
| multiply | 3 elements | 257.9 | 84.1 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,791.5 | 3.07× faster |
| diff | 1,024 elements | 1,334.0 | 433.4 | 3.08× faster |
| subtract | 3 elements | 258.6 | 84.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 702.6 | 228.2 | 3.08× faster |
| Output reuse: logical not | 8 × 3, float64 | 216.0 | 70.1 | 3.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 229.5 | 3.08× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 614.9 | 199.3 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,803.1 | 908.2 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,803.1 | 908.2 | 3.09× faster |
| diag | 3 elements | 645.1 | 208.6 | 3.09× faster |
| Arguments: full like shape | 512 × 3, float64 | 954.2 | 308.3 | 3.10× faster |
| in-place bitwise or | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,459.0 | 791.0 | 3.11× faster |
| Output reuse: sign | 8 × 3, float64 | 218.0 | 69.9 | 3.12× faster |
| integer power | 3 elements, int64 | 254.4 | 81.4 | 3.13× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,018.2 | 4,804.8 | 3.13× faster |
| integer pow | 3 elements, int64 | 254.2 | 81.3 | 3.13× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,171.4 | 7,087.4 | 3.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,562.5 | 1,458.0 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 722.7 | 230.5 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,560.2 | 815.1 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,567.4 | 816.4 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,396.3 | 443.9 | 3.15× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,074.6 | 2,247.1 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 791.5 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 723.5 | 228.8 | 3.16× faster |
| frombuffer.offset | 3 elements | 330.1 | 104.2 | 3.17× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 937.5 | 295.8 | 3.17× faster |
| integer add | 3 elements, int64 | 255.5 | 80.5 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 329.1 | 103.6 | 3.18× faster |
| hypot | 1,024 elements | 2,278.7 | 716.5 | 3.18× faster |
| hstack | 1,024 elements | 1,139.6 | 358.1 | 3.18× faster |
| 2D vector unary plus | pre-existing rows | 242.3 | 76.1 | 3.18× faster |
| floor divide | 3 elements | 273.2 | 85.8 | 3.18× faster |
| sort | 3 elements, non-monotonic | 526.3 | 165.2 | 3.19× faster |
| distance | 1,024 elements | 1,304.1 | 409.3 | 3.19× faster |
| integer operator.positive | 3 elements, int64 | 242.7 | 76.1 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,410.4 | 2,323.0 | 3.19× faster |
| inner | 1,024 elements | 613.0 | 192.1 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,187.0 | 4,125.0 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 246.8 | 77.1 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,354.5 | 3,541.5 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,489.7 | 776.5 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 916.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,327.5 | 725.3 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,006.0 | 2,805.7 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,853.7 | 3,380.7 | 3.21× faster |
| eye | 32 × 32 | 981.4 | 305.6 | 3.21× faster |
| random.rand | 3 elements | 364.2 | 113.4 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,125.0 | 4,083.0 | 3.21× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 627.9 | 195.2 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,564.1 | 796.5 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 734.5 | 227.9 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,052.9 | 2,806.5 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 917.0 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,570.0 | 796.5 | 3.23× faster |
| integer not equal | 3 elements, int64 | 256.0 | 79.3 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,930.9 | 3,386.0 | 3.23× faster |
| bitwise xor | 3 elements | 254.4 | 78.8 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 916.5 | 3.23× faster |
| Output reuse: invert | 8 × 3, int64 | 209.7 | 64.9 | 3.23× faster |
| integer equal | 3 elements, int64 | 256.3 | 79.3 | 3.23× faster |
| integer less | 3 elements, int64 | 258.3 | 79.9 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,458.0 | 3,542.0 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,458.5 | 3,541.0 | 3.24× faster |
| Output reuse: square | 8 × 3, float64 | 208.9 | 64.5 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,396.1 | 430.5 | 3.24× faster |
| bitwise and | 3 elements | 256.9 | 79.2 | 3.24× faster |
| integer greater equal | 3 elements, int64 | 257.3 | 79.3 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.0 | 825.8 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.3 | 825.0 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,679.0 | 824.5 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,312.0 | 3,479.5 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,677.7 | 823.2 | 3.25× faster |
| integer greater | 3 elements, int64 | 256.7 | 78.9 | 3.25× faster |
| integer less equal | 3 elements, int64 | 259.0 | 79.6 | 3.25× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,949.4 | 906.2 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,679.4 | 823.2 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,324.5 | 6,549.3 | 3.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,031.3 | 316.6 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 13,893.3 | 4,261.0 | 3.26× faster |
| array | 1,024 elements | 20,065.4 | 6,153.1 | 3.26× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 979.2 | 300.0 | 3.26× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 614.8 | 188.3 | 3.27× faster |
| bitwise or | 3 elements | 257.3 | 78.8 | 3.27× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,387.4 | 6,549.3 | 3.27× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 229.5 | 3.27× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,475.0 | 1,062.5 | 3.27× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 602.7 | 184.1 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,711.3 | 827.5 | 3.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 361.5 | 110.3 | 3.28× faster |
| less | 3 elements | 266.2 | 81.2 | 3.28× faster |
| less equal | 3 elements | 263.6 | 80.4 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,677.4 | 816.1 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,854.5 | 3,916.5 | 3.28× faster |
| not equal | 3 elements | 264.1 | 80.4 | 3.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,139.0 | 955.6 | 3.28× faster |
| stack | 1,024 elements | 1,563.8 | 475.9 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,141.4 | 955.4 | 3.29× faster |
| Array method: prod | 3 elements | 445.6 | 135.4 | 3.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.6 | 61.8 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,714.5 | 823.9 | 3.29× faster |
| integer multiply | 3 elements, int64 | 256.0 | 77.7 | 3.29× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 705.1 | 214.0 | 3.29× faster |
| count nonzero | 1,024 elements | 510.9 | 154.9 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,916.5 | 3,916.0 | 3.30× faster |
| copy | 3 elements | 284.4 | 86.2 | 3.30× faster |
| fmin.different | 3 elements | 253.8 | 76.9 | 3.30× faster |
| equal | 3 elements | 263.1 | 79.7 | 3.30× faster |
| cumprod | 1,024 elements | 4,433.5 | 1,340.4 | 3.31× faster |
| right shift | 3 elements | 253.5 | 76.6 | 3.31× faster |
| positive | 1,024 elements | 634.9 | 191.8 | 3.31× faster |
| 3D vector negation | pre-existing rows | 246.4 | 74.4 | 3.31× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 388.2 | 117.2 | 3.31× faster |
| integer subtract | 3 elements, int64 | 254.1 | 76.6 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 917.0 | 3.32× faster |
| greater equal | 3 elements | 268.4 | 80.9 | 3.32× faster |
| 2D vector negation | pre-existing rows | 245.9 | 74.1 | 3.32× faster |
| squared length | 1,024 elements | 527.1 | 158.8 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,103.0 | 332.1 | 3.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.8 | 63.1 | 3.32× faster |
| logical and | 1,024 elements | 1,067.5 | 321.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,646.0 | 3,500.0 | 3.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 957.4 | 287.7 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,666.5 | 3,500.0 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 396.2 | 118.8 | 3.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,863.8 | 2,656.7 | 3.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,864.9 | 2,656.6 | 3.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,243.4 | 971.7 | 3.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 396.6 | 118.8 | 3.34× faster |
| greater | 3 elements | 267.5 | 80.1 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.5 | 3,541.5 | 3.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,895.8 | 2,655.9 | 3.35× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,130.9 | 10,189.6 | 3.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,895.3 | 2,653.6 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,771.0 | 3,500.0 | 3.36× faster |
| vecdot | 1,024 elements | 616.8 | 182.8 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 937.5 | 3.38× faster |
| left shift | 3 elements | 255.9 | 75.6 | 3.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 209.0 | 3.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 227.4 | 67.0 | 3.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,971.4 | 580.7 | 3.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 360.4 | 105.6 | 3.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,125.0 | 1,791.5 | 3.42× faster |
| Output reuse: isinf | 8 × 3, float64 | 212.1 | 62.0 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 748.1 | 218.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 212.0 | 61.9 | 3.42× faster |
| 3D vector component-wise multiplication | pre-existing rows | 274.4 | 80.1 | 3.43× faster |
| flatnonzero | 3 elements | 589.0 | 171.6 | 3.43× faster |
| rollaxis | 1 × 3 | 394.5 | 114.9 | 3.43× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,115.7 | 1,489.3 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 958.0 | 3.44× faster |
| mod | 3 elements | 271.9 | 79.1 | 3.44× faster |
| rollaxis | 16 × 64 | 395.4 | 115.0 | 3.44× faster |
| remainder | 3 elements | 273.3 | 79.4 | 3.44× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,178.4 | 2,084.2 | 3.44× faster |
| eye | 2 × 2 | 676.2 | 196.3 | 3.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,704.2 | 493.8 | 3.45× faster |
| 3D vector subtraction | pre-existing rows | 276.2 | 80.0 | 3.45× faster |
| operator.matmul | 1,024 elements | 665.7 | 192.7 | 3.45× faster |
| vstack | 3 elements | 1,159.3 | 335.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,062.0 | 1,750.0 | 3.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 495.8 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,769.9 | 2,814.5 | 3.47× faster |
| 3D vector addition | pre-existing rows | 275.2 | 79.2 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,187.5 | 917.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,084.0 | 1,750.0 | 3.48× faster |
| Output reuse: add | 8 × 3, float64 | 355.5 | 102.2 | 3.48× faster |
| Array method: max | 3 elements | 380.8 | 109.2 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,270.5 | 937.5 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,696.7 | 2,489.7 | 3.49× faster |
| logical not | 1,024 elements | 639.1 | 182.8 | 3.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 212.7 | 60.8 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,750.0 | 3.50× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,568.4 | 1,019.3 | 3.50× faster |
| integer operator.equal | 3 elements, int64 | 272.4 | 77.8 | 3.50× faster |
| 2D vector subtraction | pre-existing rows | 274.7 | 78.4 | 3.50× faster |
| intp | scalar 1,024 | 194.2 | 55.4 | 3.51× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.1 | 77.9 | 3.51× faster |
| intp | scalar 3 | 194.3 | 55.4 | 3.51× faster |
| integer operator.less | 3 elements, int64 | 275.0 | 78.4 | 3.51× faster |
| integer operator.not equal | 3 elements, int64 | 272.9 | 77.8 | 3.51× faster |
| full | 1,024 elements | 656.7 | 187.2 | 3.51× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 571.5 | 162.9 | 3.51× faster |
| int64 | scalar 3 | 194.4 | 55.4 | 3.51× faster |
| integer operator.greater equal | 3 elements, int64 | 273.1 | 77.8 | 3.51× faster |
| not equal | 1,024 elements | 673.3 | 191.5 | 3.52× faster |
| diff | 3 elements | 1,142.0 | 324.8 | 3.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,958.5 | 556.6 | 3.52× faster |
| less equal | 1,024 elements | 674.0 | 191.5 | 3.52× faster |
| Array method: min | 3 elements | 380.4 | 107.9 | 3.53× faster |
| equal | 1,024 elements | 674.7 | 191.3 | 3.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,193.7 | 904.9 | 3.53× faster |
| integer operator.less equal | 3 elements, int64 | 275.7 | 78.1 | 3.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,194.0 | 904.6 | 3.53× faster |
| int64 | scalar 1,024 | 194.4 | 55.0 | 3.53× faster |
| integer operator.greater | 3 elements, int64 | 274.1 | 77.5 | 3.54× faster |
| greater equal | 1,024 elements | 678.5 | 191.8 | 3.54× faster |
| less | 1,024 elements | 677.3 | 191.4 | 3.54× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,224.5 | 1,758.8 | 3.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,968.9 | 556.3 | 3.54× faster |
| 2D vector addition | pre-existing rows | 274.0 | 77.4 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.2 | 248.0 | 3.55× faster |
| greater | 1,024 elements | 679.3 | 191.5 | 3.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,168.1 | 611.2 | 3.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.6 | 57.9 | 3.55× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,790.4 | 503.1 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,708.5 | 3.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 266.7 | 3.56× faster |
| Array method: prod | 1,024 elements | 1,763.9 | 495.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,792.0 | 1,625.0 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,041.0 | 291.5 | 3.57× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,042.5 | 1,130.4 | 3.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,728.8 | 483.4 | 3.58× faster |
| Output reuse: rint | 8 × 3, float64 | 203.6 | 56.8 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,208.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,687.5 | 1,584.0 | 3.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,491.9 | 693.8 | 3.59× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,857.2 | 1,350.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,969.6 | 824.5 | 3.60× faster |
| operator.right shift | 3 elements | 269.5 | 74.8 | 3.60× faster |
| Output reuse: positive | 8 × 3, float64 | 215.5 | 59.8 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,583.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,202.1 | 608.4 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,829.1 | 6,583.4 | 3.62× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,826.7 | 3,539.8 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 833.0 | 3.63× faster |
| Array protocol: iter | 3 int64 elements | 428.2 | 117.9 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 583.0 | 3.64× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.8 | 57.5 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,879.1 | 6,541.7 | 3.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,147.9 | 587.5 | 3.66× faster |
| array equiv | 3 elements | 930.9 | 254.6 | 3.66× faster |
| operator.left shift | 3 elements | 271.3 | 74.2 | 3.66× faster |
| integer operator.subtract | 3 elements, int64 | 268.2 | 73.3 | 3.66× faster |
| integer operator.add | 3 elements, int64 | 272.3 | 74.4 | 3.66× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 250.0 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| integer operator.multiply | 3 elements, int64 | 271.7 | 74.1 | 3.67× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.6 | 74.6 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.4 | 74.5 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,583.0 | 3.67× faster |
| where | 1,024 elements | 1,048.7 | 285.6 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,180.7 | 593.6 | 3.67× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,806.3 | 491.6 | 3.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,133.3 | 308.3 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,437.5 | 1,750.0 | 3.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,658.0 | 994.1 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 583.0 | 3.68× faster |
| operator.xor | 3 elements | 273.8 | 74.4 | 3.68× faster |
| Output reuse: round | 512 × 3, float64 | 756.0 | 205.1 | 3.69× faster |
| trace | 32 × 32 | 695.1 | 188.4 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 812.5 | 3.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,590.0 | 2,325.0 | 3.69× faster |
| count nonzero | 128 values, packed bool | 153.6 | 41.5 | 3.70× faster |
| logical xor | 1,024 elements | 980.6 | 264.8 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 818.8 | 220.8 | 3.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 792.0 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,627.8 | 2,323.6 | 3.71× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,459.8 | 392.1 | 3.72× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,028.9 | 14,509.1 | 3.72× faster |
| Arguments: index tuple | 8 × 3, float64 | 934.0 | 250.8 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,381.3 | 6,543.7 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,365.9 | 1,171.7 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,375.0 | 1,709.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,375.0 | 1,708.5 | 3.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.4 | 337.5 | 3.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 792.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,396.0 | 1,709.0 | 3.74× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,433.4 | 1,450.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| Output reuse: amax | 512 × 3, float64 | 6,586.8 | 1,754.2 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,542.0 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 748.3 | 199.0 | 3.76× faster |
| Array method: any | 3 elements | 722.0 | 192.0 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,462.5 | 6,495.8 | 3.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 570.8 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.0 | 689.0 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,574.9 | 947.6 | 3.77× faster |
| Output reuse: divide | 8 × 3, float64 | 353.2 | 93.5 | 3.78× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 791.9 | 209.6 | 3.78× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,483.4 | 1,450.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,833.5 | 1,541.0 | 3.79× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,978.6 | 3,953.9 | 3.79× faster |
| array equiv | 1,024 elements | 1,385.6 | 365.5 | 3.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| full like | 1,024 elements | 783.6 | 206.7 | 3.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 649.7 | 171.1 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 561,160.2 | 147,593.3 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.5 | 879.6 | 3.81× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 208.0 | 3.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,756.0 | 723.1 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,875.0 | 1,541.0 | 3.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.1 | 878.9 | 3.81× faster |
| array equal | 3 elements | 790.8 | 207.4 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.2 | 878.6 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,355.3 | 879.1 | 3.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.3 | 879.4 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.5 | 1,417.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,416.0 | 1,416.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,114.5 | 6,560.4 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,521.0 | 3.83× faster |
| identity | 32 × 32 | 1,217.8 | 317.5 | 3.84× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,639.5 | 687.5 | 3.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,682.5 | 698.6 | 3.84× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 443.9 | 115.6 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,375.0 | 1,395.5 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 562.5 | 3.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,167.0 | 3.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,671.8 | 3,541.1 | 3.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 661.1 | 170.9 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,125.0 | 1,583.0 | 3.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,260.4 | 6,518.8 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,345.8 | 6,535.5 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,680.8 | 947.6 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 689.1 | 177.4 | 3.88× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,932.8 | 7,186.3 | 3.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,202.8 | 823.6 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,885.1 | 741.2 | 3.89× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 6,064.0 | 1,556.0 | 3.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 791.0 | 3.90× faster |
| interp.unordered | 3 elements | 514.4 | 131.7 | 3.91× faster |
| Arguments: take clip | 8 × 3, float64 | 715.1 | 182.9 | 3.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.2 | 855.1 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,459.0 | 1,395.5 | 3.91× faster |
| logical or | 1,024 elements | 1,067.8 | 272.9 | 3.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,339.2 | 853.2 | 3.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,341.1 | 853.2 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,061.4 | 2,824.5 | 3.92× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,733.3 | 1,208.4 | 3.92× faster |
| Array method: all | 1,024 elements | 1,059.5 | 270.4 | 3.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,231.4 | 824.5 | 3.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,104.5 | 792.0 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,510.5 | 6,506.3 | 3.92× faster |
| Output reuse: subtract | 8 × 3, float64 | 356.1 | 90.8 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,659.2 | 2,462.2 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,662.8 | 2,462.6 | 3.92× faster |
| Output reuse: copysign | 8 × 3, float64 | 353.2 | 90.0 | 3.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,382.9 | 351.9 | 3.93× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 668.0 | 169.9 | 3.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,341.5 | 849.0 | 3.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.8 | 169.3 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,458.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,868.3 | 726.2 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.9 | 846.7 | 3.95× faster |
| array equal | 1,024 elements | 1,254.0 | 317.4 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 875.0 | 3.95× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,812.5 | 458.4 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 749.4 | 189.4 | 3.96× faster |
| ones | 1,024 elements | 705.3 | 177.7 | 3.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,047.4 | 767.6 | 3.97× faster |
| Output reuse: multiply | 8 × 3, float64 | 360.5 | 90.8 | 3.97× faster |
| repeat | 1,024 elements | 1,254.4 | 315.9 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.9 | 144.2 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 577.1 | 145.2 | 3.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 875.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,145.5 | 791.0 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.9 | 143.6 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 650.9 | 163.4 | 3.98× faster |
| Arguments: index range | 512 × 3, float64 | 16,847.9 | 4,229.2 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,145.5 | 1,542.0 | 3.99× faster |
| ravel multi index | 3 elements | 608.7 | 152.7 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 459.0 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.6 | 143.2 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 578.1 | 144.5 | 4.00× faster |
| trace | 1 × 3 | 687.8 | 171.9 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,093.6 | 1,023.1 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,541.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 458.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,093.4 | 1,022.1 | 4.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,674.5 | 1,167.1 | 4.01× faster |
| integer divide | 3 elements, int64 | 529.5 | 132.2 | 4.01× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,083.0 | 3,012.5 | 4.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,115.7 | 1,022.6 | 4.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,565.3 | 388.7 | 4.03× faster |
| integer true divide | 3 elements, int64 | 532.1 | 132.1 | 4.03× faster |
| Output reuse: prod | 512 × 3, float64 | 3,799.9 | 942.2 | 4.03× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,529.2 | 379.1 | 4.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 583.5 | 144.5 | 4.04× faster |
| Output reuse: minimum | 8 × 3, float64 | 364.6 | 90.2 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.3 | 112.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.5 | 875.0 | 4.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 364.2 | 89.8 | 4.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,057.1 | 751.3 | 4.07× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 622.7 | 152.9 | 4.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 776.7 | 190.3 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,346.7 | 15,514.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 459.0 | 4.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,791.5 | 1,417.0 | 4.09× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,564.2 | 382.7 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,912.1 | 711.9 | 4.09× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,115.6 | 2,472.5 | 4.09× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.0 | 127.6 | 4.10× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,838.9 | 1,423.3 | 4.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,222.9 | 541.7 | 4.10× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 443.0 | 107.9 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.0 | 1,500.0 | 4.11× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.1 | 107.9 | 4.12× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.3 | 1,127.1 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.5 | 161.1 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.5 | 161.0 | 4.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 541.0 | 4.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 685.1 | 164.7 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 520.5 | 4.16× faster |
| Output reuse: copysign | 512 × 3, float64 | 945.8 | 227.1 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.5 | 1,104.5 | 4.17× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,218.3 | 10,831.7 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 682.1 | 163.1 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 717.9 | 171.6 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.5 | 1,125.0 | 4.19× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,360.5 | 325.0 | 4.19× faster |
| squared length | 128 values, stepped bool | 203.1 | 48.5 | 4.19× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 433.2 | 103.4 | 4.19× faster |
| around | 1,024 elements | 800.3 | 191.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,083.0 | 4.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 1,479.5 | 4.20× faster |
| cumsum | 1,024 elements | 4,475.5 | 1,065.8 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 537.9 | 128.0 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 719.7 | 171.2 | 4.20× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,124.1 | 267.3 | 4.21× faster |
| meshgrid | two 32-element vectors | 6,462.3 | 1,532.6 | 4.22× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 806.6 | 191.0 | 4.22× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 538.7 | 127.5 | 4.23× faster |
| Arguments: take wrap | 8 × 3, float64 | 731.7 | 173.1 | 4.23× faster |
| round | 1,024 elements | 784.7 | 185.5 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,861.2 | 4,690.0 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 685.4 | 161.6 | 4.24× faster |
| interp | 3 elements | 514.4 | 121.0 | 4.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 12,023.4 | 2,825.6 | 4.26× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 207.7 | 48.8 | 4.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,959.0 | 459.0 | 4.27× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 624.1 | 146.0 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 206.1 | 48.2 | 4.28× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 527.9 | 123.3 | 4.28× faster |
| argmax | 1,024 elements | 1,289.4 | 300.8 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 203.8 | 47.5 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 689.8 | 160.3 | 4.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,666.0 | 1,083.0 | 4.31× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,564.5 | 362.5 | 4.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,396.0 | 1,250.0 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 205.1 | 47.5 | 4.32× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,581.0 | 11,456.4 | 4.33× faster |
| identity | 2 × 2 | 913.3 | 211.0 | 4.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 539.8 | 124.6 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,417.0 | 1,250.0 | 4.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,571.1 | 823.4 | 4.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,699.1 | 2,466.8 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 20,092.9 | 4,628.7 | 4.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,573.7 | 823.2 | 4.34× faster |
| 2D vector addition | indexed row, tuple as right operand | 541.8 | 124.8 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 189.8 | 43.6 | 4.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,762.4 | 2,465.8 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 701.0 | 160.5 | 4.37× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,925.8 | 1,584.3 | 4.37× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 542.5 | 123.9 | 4.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,603.8 | 822.9 | 4.38× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 320.7 | 73.2 | 4.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,645.9 | 375.0 | 4.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,594.2 | 816.6 | 4.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 562.3 | 127.7 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,401.0 | 2,133.1 | 4.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,557.8 | 806.8 | 4.41× faster |
| indices | 32 × 32 | 2,073.3 | 469.7 | 4.41× faster |
| 3D vector addition | indexed row, tuple as left operand | 565.2 | 127.9 | 4.42× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,384.5 | 312.9 | 4.42× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 537.2 | 121.3 | 4.43× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,459.8 | 1,909.0 | 4.43× faster |
| divmod | 3 elements | 614.8 | 138.7 | 4.43× faster |
| integer operator.true divide | 3 elements, int64 | 547.3 | 123.4 | 4.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 566.1 | 127.6 | 4.44× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,331.9 | 1,652.2 | 4.44× faster |
| Output reuse: not equal | 512 × 3, float64 | 917.0 | 206.4 | 4.44× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 554.0 | 124.5 | 4.45× faster |
| Arguments: full like shape | 8 × 3, float64 | 784.7 | 176.3 | 4.45× faster |
| Arguments: searchsorted right | 8 elements | 633.1 | 141.9 | 4.46× faster |
| Array method: mean | 1,024 elements | 1,377.8 | 308.8 | 4.46× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,667.3 | 597.7 | 4.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,945.3 | 883.3 | 4.47× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,329.5 | 745.4 | 4.47× faster |
| floor divide | 1,024 elements | 5,163.0 | 1,155.8 | 4.47× faster |
| Output reuse: var | 512 × 3, float64 | 12,912.3 | 2,888.1 | 4.47× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,761.6 | 840.3 | 4.48× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,530.1 | 8,821.0 | 4.48× faster |
| 3D vector addition | indexed row, tuple as right operand | 565.3 | 125.9 | 4.49× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 187.5 | 41.7 | 4.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 572.7 | 127.3 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 564.0 | 125.3 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 682.6 | 151.4 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 624.7 | 138.4 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 684.6 | 151.4 | 4.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,629.6 | 360.0 | 4.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,060.9 | 675.8 | 4.53× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 567.6 | 125.3 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 631.8 | 139.3 | 4.54× faster |
| Output reuse: std | 512 × 3, float64 | 13,384.1 | 2,950.5 | 4.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,629.2 | 579.4 | 4.54× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 561.3 | 123.4 | 4.55× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 835.9 | 183.6 | 4.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.1 | 724.0 | 4.56× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,072.8 | 5,498.9 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 632.5 | 138.7 | 4.56× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,097.5 | 894.4 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 634.3 | 138.4 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 708.0 | 4.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 584.4 | 127.3 | 4.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 741.7 | 161.2 | 4.60× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,330.5 | 1,158.5 | 4.60× faster |
| ptp | 1,024 elements | 1,526.9 | 331.7 | 4.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,674.5 | 580.7 | 4.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.2 | 1,075.0 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 630.2 | 136.7 | 4.61× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,052.1 | 2,829.1 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 629.7 | 136.4 | 4.62× faster |
| Arguments: var correction | 512 × 3, float64 | 12,983.4 | 2,806.3 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,689.8 | 581.1 | 4.63× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,923.0 | 2,783.3 | 4.64× faster |
| broadcast shapes | 1,024 elements | 754.7 | 162.0 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 623.4 | 133.8 | 4.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,818.7 | 1,462.5 | 4.66× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,401.9 | 1,158.4 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 627.1 | 134.4 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| Arguments: index range | 8 × 3, float64 | 1,247.4 | 267.1 | 4.67× faster |
| broadcast shapes | 3 elements | 758.2 | 162.0 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 623.7 | 133.1 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,539.6 | 541.7 | 4.69× faster |
| prod | 1,024 elements | 2,161.7 | 459.3 | 4.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,187.7 | 464.8 | 4.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,004.7 | 850.3 | 4.71× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,431.3 | 2,850.0 | 4.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,520.5 | 959.0 | 4.71× faster |
| bincount | 1,024 elements | 1,556.8 | 329.1 | 4.73× faster |
| Arguments: std correction | 512 × 3, float64 | 13,487.5 | 2,847.9 | 4.74× faster |
| full | 3 elements | 492.1 | 103.9 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 541.0 | 4.74× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,568.7 | 2,862.5 | 4.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,423.7 | 722.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,067.9 | 646.0 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| vecdot | 3 elements | 471.7 | 99.3 | 4.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,044.6 | 850.6 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.5 | 94.6 | 4.76× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,283.4 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,517.2 | 738.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 625.0 | 4.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,085.9 | 856.8 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 541.0 | 4.77× faster |
| moveaxis | 1 × 3 | 1,568.9 | 328.1 | 4.78× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,109.5 | 858.7 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 583.0 | 4.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.0 | 856.8 | 4.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,258.3 | 470.9 | 4.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 1,708.0 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 452.6 | 94.1 | 4.81× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,035.8 | 2,917.1 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,604.5 | 541.0 | 4.81× faster |
| matmul | 3 elements | 511.4 | 106.2 | 4.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.5 | 666.0 | 4.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,406.4 | 498.7 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,683.6 | 8,622.3 | 4.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D vector addition | existing row, tuple as right operand | 458.5 | 94.6 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 584.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| moveaxis | 16 × 64 | 1,562.5 | 321.6 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 583.0 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,866.6 | 1,000.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 735.7 | 151.0 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 736.8 | 151.2 | 4.87× faster |
| where | 3 elements | 520.0 | 106.7 | 4.87× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 678,392.3 | 139,149.4 | 4.88× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 640.4 | 130.8 | 4.90× faster |
| 2D vector addition | existing row, tuple as left operand | 451.6 | 92.2 | 4.90× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,317.8 | 268.8 | 4.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.9 | 91.8 | 4.91× faster |
| Output reuse: greater | 512 × 3, float64 | 918.3 | 186.8 | 4.92× faster |
| Output reuse: greater equal | 512 × 3, float64 | 918.3 | 186.8 | 4.92× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,204.2 | 3,903.6 | 4.92× faster |
| 2D vector subtraction | existing row, tuple as left operand | 455.7 | 92.6 | 4.92× faster |
| Output reuse: equal | 512 × 3, float64 | 918.3 | 186.6 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,352.9 | 883.5 | 4.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| ones like | 1,024 elements | 902.3 | 182.8 | 4.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,875.0 | 2,000.0 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,545.6 | 2,135.7 | 4.94× faster |
| full like | 3 elements | 613.4 | 124.2 | 4.94× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| Output reuse: less | 512 × 3, float64 | 923.5 | 186.9 | 4.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 922.3 | 186.6 | 4.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,270.5 | 459.0 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 444.5 | 89.7 | 4.96× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 958.5 | 4.96× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 958.0 | 4.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,916.5 | 2,000.0 | 4.96× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,265.5 | 255.2 | 4.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,556.6 | 717.1 | 4.96× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 329.2 | 4.97× faster |
| fromiter | 1,024 elements | 11,814.3 | 2,371.0 | 4.98× faster |
| zeros like | 1,024 elements | 803.1 | 161.1 | 4.99× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,352.1 | 6,088.1 | 4.99× faster |
| zeros like: dtype=int | 512 elements | 810.5 | 162.5 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,828.0 | 1,967.6 | 4.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| Array method: sum | 3 elements | 383.9 | 76.8 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 162.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 583.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 446.8 | 89.0 | 5.02× faster |
| mod | 1,024 elements | 5,227.8 | 1,041.0 | 5.02× faster |
| all | 1,024 elements | 1,467.2 | 291.5 | 5.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.4 | 94.3 | 5.04× faster |
| remainder | 1,024 elements | 5,237.8 | 1,037.7 | 5.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 1,667.0 | 5.05× faster |
| 3D vector addition | existing row, tuple as right operand | 474.5 | 93.9 | 5.05× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,169.3 | 2,993.2 | 5.07× faster |
| Output reuse: stack | 8 × 3, float64 | 1,464.8 | 289.0 | 5.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,619.5 | 713.2 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.0 | 291.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.5 | 500.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.5 | 500.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,911.5 | 768.9 | 5.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,490.9 | 881.8 | 5.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,122.9 | 416.7 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,656.3 | 5,816.7 | 5.10× faster |
| Output reuse: hypot | 8 × 3, float64 | 397.3 | 77.7 | 5.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.0 | 93.2 | 5.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,513.3 | 881.8 | 5.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,479.5 | 875.0 | 5.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 478.7 | 93.5 | 5.12× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,227.4 | 3,748.8 | 5.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 587.4 | 114.4 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 470.5 | 91.4 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,559.9 | 882.8 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 500.0 | 5.17× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 318.9 | 61.7 | 5.17× faster |
| 3D vector addition | existing row, tuple as left operand | 478.1 | 92.4 | 5.17× faster |
| stack | 3 elements | 1,241.1 | 239.7 | 5.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 678.4 | 131.0 | 5.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 583.0 | 5.18× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 678.6 | 130.9 | 5.18× faster |
| repeat | 3 elements | 572.6 | 110.2 | 5.20× faster |
| 3D vector subtraction | existing row, tuple as left operand | 481.6 | 92.6 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 494.8 | 94.8 | 5.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 472.5 | 90.5 | 5.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,177.1 | 5,754.1 | 5.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,170.6 | 412.8 | 5.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,604.0 | 875.0 | 5.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,821.4 | 535.4 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| sum | 1,024 elements | 1,047.2 | 198.1 | 5.29× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,577.9 | 298.4 | 5.29× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,831.9 | 535.4 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,584.5 | 298.8 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 301.3 | 56.8 | 5.30× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,722.9 | 6,166.7 | 5.31× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,812.5 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.0 | 583.5 | 5.32× faster |
| clip | 1,024 elements | 1,877.9 | 352.9 | 5.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,591.2 | 297.5 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,459.0 | 459.0 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,687.5 | 500.0 | 5.38× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.9 | 287.5 | 5.38× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,598.1 | 297.2 | 5.38× faster |
| flatnonzero | 1,024 elements | 2,634.8 | 489.7 | 5.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 662.1 | 123.0 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 541.5 | 5.39× faster |
| integer true divide | 1,024 elements, int64 | 1,590.8 | 294.2 | 5.41× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,031.2 | 6,104.2 | 5.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,217.1 | 224.8 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 500.0 | 5.42× faster |
| Output reuse: less | 8 × 3, float64 | 365.3 | 67.4 | 5.42× faster |
| broadcast to | 3 elements | 1,380.4 | 254.2 | 5.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.5 | 5.43× faster |
| integer divide | 1,024 elements, int64 | 1,602.1 | 294.8 | 5.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| nonzero | 1,024 elements | 2,389.1 | 439.1 | 5.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 436.9 | 80.1 | 5.45× faster |
| broadcast to | 1,024 elements | 1,389.8 | 254.7 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 542.0 | 5.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 500.0 | 5.46× faster |
| Output reuse: greater | 8 × 3, float64 | 367.0 | 67.2 | 5.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 541.0 | 5.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,354.0 | 247.6 | 5.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 366.3 | 66.9 | 5.48× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,800.0 | 510.5 | 5.48× faster |
| Output reuse: greater equal | 8 × 3, float64 | 367.0 | 66.9 | 5.49× faster |
| Output reuse: equal | 8 × 3, float64 | 366.7 | 66.8 | 5.49× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,224.6 | 769.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,145.0 | 752.6 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,488.5 | 268.8 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 459.0 | 5.54× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,479.0 | 266.9 | 5.54× faster |
| random.randint | 1,024 elements | 8,506.2 | 1,534.0 | 5.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 458.0 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,406.7 | 974.0 | 5.55× faster |
| Output reuse: less equal | 8 × 3, float64 | 370.3 | 66.7 | 5.55× faster |
| amax | 1,024 elements | 917.2 | 164.9 | 5.56× faster |
| amin | 1,024 elements | 915.6 | 164.6 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,618.0 | 650.4 | 5.56× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,381.4 | 964.5 | 5.58× faster |
| meshgrid | two 3-element vectors | 5,922.9 | 1,061.4 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,396.0 | 250.0 | 5.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 366.6 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 417.0 | 5.60× faster |
| interp.unordered | 1,024 elements | 51,957.1 | 9,273.8 | 5.60× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 562.8 | 100.4 | 5.61× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,258.3 | 402.1 | 5.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.6 | 375.0 | 5.64× faster |
| argwhere | 1,024 elements | 3,777.1 | 668.8 | 5.65× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 133.3 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 328.8 | 58.0 | 5.67× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,710.4 | 654.1 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 459.0 | 5.67× faster |
| linspace: dtype=float64 | 512 samples | 3,014.6 | 529.1 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 270.5 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 125.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,605.8 | 281.6 | 5.70× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 328.8 | 57.6 | 5.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| zeros like: dtype=int | 8 elements | 716.6 | 125.0 | 5.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.6 | 582.8 | 5.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 333.0 | 5.75× faster |
| Output reuse: stack | 512 × 3, float64 | 6,091.2 | 1,058.4 | 5.76× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,690.6 | 813.5 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,834.0 | 5.77× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,637.5 | 283.4 | 5.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 500.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 416.0 | 5.81× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 459.0 | 5.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,268.7 | 562.5 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 458.5 | 5.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 458.0 | 5.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 283.3 | 5.82× faster |
| Array method: any | 1,024 elements | 1,125.2 | 193.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,827.1 | 312.5 | 5.85× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,601.5 | 9,675.9 | 5.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 458.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 666.0 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 333.0 | 5.88× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,209.8 | 545.6 | 5.88× faster |
| array split | 1,024 elements | 3,516.5 | 595.6 | 5.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,211.6 | 205.2 | 5.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,343.4 | 227.5 | 5.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 458.5 | 5.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 479.5 | 5.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 500.0 | 5.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.1 | 345.8 | 5.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 420.0 | 70.7 | 5.94× faster |
| searchsorted | 3 elements | 574.4 | 96.6 | 5.95× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| tile | 1,024 elements | 1,923.1 | 322.7 | 5.96× faster |
| split | 1,024 elements | 3,841.7 | 643.9 | 5.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,955.2 | 662.8 | 5.97× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 158.4 | 5.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 421.7 | 70.5 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 436.2 | 72.9 | 5.98× faster |
| Output reuse: amin | 512 × 3, float64 | 6,589.2 | 1,101.1 | 5.98× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 425.9 | 71.1 | 5.99× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,208.5 | 201.7 | 5.99× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 436.8 | 72.9 | 5.99× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 436.8 | 72.9 | 5.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,045.8 | 1,175.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 667.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 419.5 | 69.9 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 208.0 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 434.9 | 72.3 | 6.02× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,584.9 | 2,257.4 | 6.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,001.0 | 166.3 | 6.02× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,003.6 | 166.7 | 6.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,656.3 | 275.0 | 6.02× faster |
| degrees | 1,024 elements | 1,272.1 | 211.1 | 6.03× faster |
| expand dims | 1,024 elements | 923.9 | 153.1 | 6.03× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 425.5 | 70.5 | 6.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,191.9 | 196.9 | 6.05× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 443.4 | 73.2 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,396.0 | 395.5 | 6.06× faster |
| operator.matmul | 3 elements | 513.8 | 84.6 | 6.07× faster |
| isneginf | 1,024 elements | 1,161.1 | 191.0 | 6.08× faster |
| rad2deg | 1,024 elements | 1,273.4 | 209.4 | 6.08× faster |
| expand dims | 3 elements | 929.2 | 152.7 | 6.09× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.5 | 71.6 | 6.10× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,347.0 | 220.7 | 6.10× faster |
| argsort | 3 elements, non-monotonic | 737.0 | 120.6 | 6.11× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 709.4 | 116.0 | 6.12× faster |
| inner | 3 elements | 470.7 | 76.9 | 6.12× faster |
| radians | 1,024 elements | 1,272.7 | 207.9 | 6.12× faster |
| around | 3 elements | 609.3 | 99.3 | 6.14× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,448.8 | 235.9 | 6.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,666.6 | 270.9 | 6.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 250.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 250.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 479.5 | 6.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,416.7 | 391.7 | 6.17× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,884.1 | 4,673.0 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 209.0 | 6.18× faster |
| deg2rad | 1,024 elements | 1,274.0 | 206.0 | 6.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 894.2 | 144.5 | 6.19× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,365.8 | 381.9 | 6.19× faster |
| take | 3 elements | 601.8 | 97.0 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,310.1 | 211.1 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 208.0 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,057.0 | 975.3 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 208.0 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,057.8 | 974.8 | 6.21× faster |
| argmax | 3 elements | 610.5 | 98.2 | 6.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,216.1 | 195.6 | 6.22× faster |
| split | 3 elements | 3,337.2 | 536.6 | 6.22× faster |
| array split | 3 elements | 3,021.7 | 485.3 | 6.23× faster |
| hstack | 3 elements | 821.2 | 131.4 | 6.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 250.0 | 6.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,562.5 | 250.0 | 6.25× faster |
| Array method: mean | 3 elements | 1,180.1 | 188.2 | 6.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 209.0 | 6.28× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,339.0 | 690.3 | 6.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 208.5 | 6.29× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,970.8 | 1,579.2 | 6.31× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.0 | 50.8 | 6.32× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,794.3 | 441.9 | 6.32× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 75,489.3 | 11,927.4 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 375.0 | 6.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 418.3 | 65.8 | 6.36× faster |
| Output reuse: left shift | 8 × 3, int64 | 417.2 | 65.6 | 6.36× faster |
| argmin | 3 elements | 614.8 | 96.3 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 208.5 | 6.39× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,068.8 | 479.2 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 832.5 | 129.9 | 6.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 832.5 | 129.9 | 6.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,482.9 | 537.8 | 6.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,483.5 | 537.6 | 6.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 851.2 | 131.2 | 6.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 334.0 | 6.49× faster |
| linspace: dtype=int64 | 512 samples | 3,787.5 | 583.3 | 6.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 852.9 | 131.2 | 6.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,109.9 | 473.0 | 6.57× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,089.1 | 165.4 | 6.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.5 | 354.0 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| dot | 3 elements | 363.4 | 54.6 | 6.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,093.7 | 314.5 | 6.66× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,858.3 | 1,179.2 | 6.66× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,208.3 | 331.3 | 6.67× faster |
| 3D vector dot product | pre-existing rows | 364.0 | 54.6 | 6.67× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,195.8 | 779.2 | 6.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 209.0 | 6.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,395.5 | 209.0 | 6.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,395.5 | 209.0 | 6.68× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 809.6 | 121.1 | 6.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,630.0 | 1,290.5 | 6.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,149.1 | 470.4 | 6.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,168.8 | 322.9 | 6.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 828.3 | 123.0 | 6.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 666.0 | 6.76× faster |
| 2D vector dot product | pre-existing rows | 364.2 | 53.9 | 6.76× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,559.1 | 230.1 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,529.2 | 372.9 | 6.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,715.4 | 252.9 | 6.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,937.5 | 875.0 | 6.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 417.0 | 6.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,562.5 | 667.0 | 6.84× faster |
| mean | 1,024 elements | 1,583.7 | 230.6 | 6.87× faster |
| diagflat | 32 elements | 2,540.6 | 369.6 | 6.87× faster |
| ones | 3 elements | 541.0 | 78.7 | 6.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 187.5 | 6.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 375.0 | 6.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 375.0 | 6.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,092.6 | 158.6 | 6.89× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,583.4 | 229.0 | 6.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,133.9 | 739.9 | 6.94× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,215.0 | 175.1 | 6.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,163.1 | 454.4 | 6.96× faster |
| Output reuse: radians | 512 × 3, float64 | 1,716.2 | 246.1 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,538.2 | 649.9 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 417.0 | 6.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 291.0 | 7.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 500.0 | 7.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 292.0 | 7.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,417.0 | 625.0 | 7.07× faster |
| round | 3 elements | 595.1 | 84.2 | 7.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.0 | 208.0 | 7.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| linspace: dtype=bool | 512 samples | 3,412.5 | 479.2 | 7.12× faster |
| fabs | 1,024 elements | 1,294.7 | 181.8 | 7.12× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.4 | 625.0 | 7.13× faster |
| Arguments: unique options | 512 elements | 20,283.4 | 2,839.6 | 7.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.5 | 250.0 | 7.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,479.5 | 625.0 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 250.0 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.5 | 7.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| Output reuse: all | 512 × 3, float64 | 4,433.2 | 610.1 | 7.27× faster |
| 3D vector squared length | pre-existing rows | 385.2 | 53.0 | 7.27× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 209.0 | 7.28× faster |
| unique: return index | 8 elements | 2,608.3 | 358.3 | 7.28× faster |
| squared length | 3 elements | 386.8 | 53.0 | 7.30× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.4 | 54.7 | 7.30× faster |
| isclose | 1,024 elements | 9,768.3 | 1,336.9 | 7.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 208.0 | 7.31× faster |
| 2D vector squared length | pre-existing rows | 384.4 | 52.3 | 7.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,057.7 | 688.0 | 7.35× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 363.9 | 49.5 | 7.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,062.5 | 687.7 | 7.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 416.0 | 7.36× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 399.1 | 54.0 | 7.39× faster |
| linspace: dtype=float64 | 8 samples | 2,602.0 | 350.0 | 7.43× faster |
| outer | 3 elements | 1,078.6 | 144.5 | 7.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,507.2 | 469.1 | 7.48× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 168,583.7 | 22,540.4 | 7.48× faster |
| ones like | 3 elements | 731.5 | 97.7 | 7.49× faster |
| linspace: dtype=int64 | 8 samples | 2,997.9 | 400.0 | 7.49× faster |
| Output reuse: sum | 8 × 3, float64 | 1,127.3 | 150.4 | 7.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,542.0 | 736.7 | 7.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,548.0 | 736.6 | 7.53× faster |
| unique: return index | 512 elements | 13,616.7 | 1,806.2 | 7.54× faster |
| allclose | 1,024 elements | 10,746.5 | 1,424.6 | 7.54× faster |
| argmin | 1,024 elements | 1,297.1 | 171.0 | 7.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,054.1 | 1,583.3 | 7.61× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,154.8 | 151.6 | 7.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 458.0 | 7.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 561.5 | 73.3 | 7.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.5 | 585.6 | 7.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 541.5 | 7.70× faster |
| cumsum | 3 elements | 855.6 | 111.0 | 7.71× faster |
| vector norm: ord=1, axis=0 | 8 elements | 964.5 | 125.0 | 7.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 375.0 | 7.72× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 566,861.4 | 73,307.7 | 7.73× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,159.4 | 149.7 | 7.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,519.2 | 452.8 | 7.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 375.0 | 7.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.5 | 166.0 | 7.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 417.0 | 7.79× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,833.2 | 875.6 | 7.80× faster |
| isposinf | 1,024 elements | 1,489.5 | 190.7 | 7.81× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,526.5 | 4,290.4 | 7.81× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 167.0 | 7.86× faster |
| Output reuse: round | 8 × 3, float64 | 567.1 | 71.8 | 7.90× faster |
| random.uniform | 3 elements | 1,068.0 | 135.0 | 7.91× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,708.5 | 1,479.5 | 7.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,979.5 | 250.0 | 7.92× faster |
| Arguments: interp period | 8 elements | 5,399.4 | 679.1 | 7.95× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 167.0 | 7.98× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,474.8 | 184.2 | 8.01× faster |
| take | 1,024 elements | 2,902.6 | 362.3 | 8.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 208.0 | 8.01× faster |
| outer | 1,024 elements | 8,587.0 | 1,064.4 | 8.07× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,619.6 | 200.7 | 8.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,052.1 | 2,606.3 | 8.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,178.6 | 145.9 | 8.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,094.6 | 258.9 | 8.09× faster |
| Output reuse: prod | 8 × 3, float64 | 1,096.6 | 134.9 | 8.13× faster |
| linspace: retstep=True | 512 samples | 2,852.1 | 350.0 | 8.15× faster |
| squared distance | 3 elements | 627.8 | 77.0 | 8.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 333.0 | 8.20× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,804.1 | 341.7 | 8.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,709.0 | 208.0 | 8.22× faster |
| isneginf | 3 elements | 807.8 | 98.0 | 8.24× faster |
| var | 1,024 elements | 5,165.0 | 626.3 | 8.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,063.0 | 250.0 | 8.25× faster |
| linspace: endpoint=False | 512 samples | 2,650.0 | 320.8 | 8.26× faster |
| 3D vector squared distance | pre-existing rows | 632.4 | 76.5 | 8.27× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,241.7 | 150.0 | 8.28× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 35,414.6 | 4,276.1 | 8.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,489.6 | 300.0 | 8.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,462.5 | 295.9 | 8.32× faster |
| indices | 2 × 2 | 1,492.1 | 179.2 | 8.33× faster |
| std | 1,024 elements | 5,449.8 | 653.9 | 8.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 417.0 | 8.34× faster |
| cross | 1,024 × 3 | 14,921.5 | 1,787.7 | 8.35× faster |
| zeros like | 3 elements | 635.1 | 75.7 | 8.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 500.0 | 8.42× faster |
| linspace: dtype=bool | 8 samples | 2,781.2 | 329.2 | 8.45× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,718.0 | 202.3 | 8.49× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,487.5 | 645.8 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.1 | 129.2 | 8.55× faster |
| 2D vector squared distance | pre-existing rows | 630.1 | 73.7 | 8.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,209.0 | 375.0 | 8.56× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 302,858.0 | 35,373.8 | 8.56× faster |
| cumprod | 3 elements | 815.9 | 95.0 | 8.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 334.0 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 312.5 | 8.67× faster |
| diagflat | 3 elements | 2,238.3 | 258.1 | 8.67× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,921.7 | 1,489.9 | 8.67× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 399.5 | 46.0 | 8.68× faster |
| linspace: retstep=True | 8 samples | 2,425.0 | 279.2 | 8.69× faster |
| Arguments: index memoryview | 8 × 3, float64 | 953.5 | 109.6 | 8.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,271.0 | 375.0 | 8.72× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,646.0 | 1,334.0 | 8.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 167.0 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 167.0 | 8.74× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 399.4 | 45.7 | 8.74× faster |
| linspace: endpoint=False | 8 samples | 2,227.1 | 254.2 | 8.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 208.0 | 8.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,181.3 | 133.9 | 8.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,116.2 | 125.3 | 8.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.5 | 208.0 | 8.92× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,022.5 | 114.6 | 8.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,813.1 | 651.0 | 8.93× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 803.3 | 89.8 | 8.95× faster |
| Output reuse: any | 8 × 3, float64 | 1,115.9 | 124.5 | 8.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 209.0 | 8.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 167.0 | 8.98× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 334.0 | 8.98× faster |
| ptp | 3 elements | 1,336.7 | 148.4 | 9.01× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 209.0 | 9.07× faster |
| Output reuse: any | 512 × 3, float64 | 4,119.9 | 454.1 | 9.07× faster |
| interp.periodic | 3 elements | 5,221.9 | 575.0 | 9.08× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,140.1 | 235.0 | 9.11× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,598.0 | 614.6 | 9.11× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,160.4 | 2,212.5 | 9.11× faster |
| prod | 3 elements | 849.6 | 92.7 | 9.17× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,273.4 | 138.8 | 9.17× faster |
| distance | 3 elements | 948.8 | 102.8 | 9.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,080.0 | 116.7 | 9.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 879.7 | 94.7 | 9.29× faster |
| 3D vector distance | pre-existing rows | 954.6 | 102.5 | 9.31× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,086.4 | 116.3 | 9.34× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 130,481.1 | 13,963.4 | 9.34× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,162.7 | 124.4 | 9.35× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,274.6 | 136.3 | 9.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 865.6 | 92.5 | 9.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,897.5 | 307.3 | 9.43× faster |
| any | 3 elements | 1,099.7 | 116.5 | 9.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,193.7 | 229.1 | 9.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,455.8 | 151.8 | 9.59× faster |
| nansum | 1,024 elements, finite/NaN | 4,155.7 | 433.3 | 9.59× faster |
| linspace | 1,024 elements | 2,974.4 | 309.1 | 9.62× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,525.8 | 158.4 | 9.63× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,175.0 | 225.0 | 9.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,042.0 | 625.0 | 9.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,042.0 | 625.0 | 9.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,042.0 | 625.0 | 9.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,591.9 | 1,195.4 | 9.70× faster |
| 2D vector distance | pre-existing rows | 959.2 | 98.8 | 9.71× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,079.2 | 316.6 | 9.73× faster |
| Array method: all | 3 elements | 644.5 | 66.2 | 9.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 417.0 | 9.89× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,546.5 | 156.1 | 9.91× faster |
| Output reuse: take | 512 × 3, float64 | 3,835.1 | 387.1 | 9.91× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 98,472.4 | 9,935.5 | 9.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.5 | 417.0 | 9.99× faster |
| Output reuse: logical or | 8 × 3, float64 | 877.9 | 87.7 | 10.01× faster |
| clip | 3 elements | 1,155.6 | 115.2 | 10.03× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,609.9 | 159.9 | 10.07× faster |
| Output reuse: take | 8 × 3, float64 | 967.1 | 96.0 | 10.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,550.5 | 153.6 | 10.09× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,170.3 | 115.6 | 10.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,375.0 | 625.0 | 10.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,417.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,459.0 | 625.0 | 10.33× faster |
| isposinf | 3 elements | 1,027.6 | 99.0 | 10.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,718.8 | 1,220.9 | 10.42× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,598.2 | 152.0 | 10.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,414.6 | 1,164.6 | 10.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,443.8 | 1,162.5 | 10.70× faster |
| roll | 1,024 elements | 3,471.3 | 321.0 | 10.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,655.9 | 152.2 | 10.88× faster |
| sum | 3 elements | 845.3 | 77.5 | 10.91× faster |
| linalg.norm | 3 elements | 673.8 | 61.7 | 10.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,668.9 | 152.3 | 10.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,417.0 | 584.0 | 10.99× faster |
| 3D vector length (norm) | pre-existing rows | 678.2 | 61.7 | 10.99× faster |
| amax | 3 elements | 824.0 | 74.7 | 11.03× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,632.3 | 147.6 | 11.06× faster |
| amin | 3 elements | 821.5 | 74.1 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 676.7 | 60.7 | 11.15× faster |
| squared length | 16,384 values, stepped bool | 5,449.8 | 483.5 | 11.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,270.8 | 641.7 | 11.33× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,020.0 | 89.8 | 11.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 209.0 | 11.36× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,709.6 | 406.7 | 11.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,581.1 | 136.4 | 11.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 208.0 | 11.62× faster |
| random.randint | 3 elements | 2,236.8 | 190.8 | 11.72× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,228.2 | 104.3 | 11.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,028.0 | 87.0 | 11.82× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,479.1 | 125.0 | 11.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 250.0 | 12.16× faster |
| interp | 1,024 elements | 4,965.1 | 407.4 | 12.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,062.5 | 1,233.3 | 12.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,791.5 | 458.5 | 12.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,791.0 | 458.0 | 12.64× faster |
| mean | 3 elements | 1,380.9 | 109.2 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.5 | 458.5 | 12.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.0 | 459.0 | 12.71× faster |
| any | 1,024 elements | 1,490.3 | 116.8 | 12.76× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,926.9 | 150.7 | 12.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 250.0 | 12.83× faster |
| linalg.det | 3 × 3 | 1,428.3 | 110.5 | 12.93× faster |
| determinant | 3 × 3 | 1,427.8 | 110.4 | 12.93× faster |
| all | 3 elements | 1,065.7 | 81.7 | 13.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.0 | 250.0 | 13.16× faster |
| Output reuse: mean | 8 × 3, float64 | 2,006.9 | 151.7 | 13.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,083.0 | 458.0 | 13.28× faster |
| Output reuse: isneginf | 8 × 3, float64 | 756.4 | 56.9 | 13.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,104.5 | 458.0 | 13.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,223.6 | 166.5 | 13.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,221.8 | 166.3 | 13.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,145.5 | 458.5 | 13.40× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,691.6 | 2,287.5 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,145.5 | 458.0 | 13.42× faster |
| Output reuse: clip | 8 × 3, float64 | 1,164.7 | 86.5 | 13.46× faster |
| sum | 16,384 values, packed bool | 4,735.6 | 348.3 | 13.60× faster |
| sum | 128 values, packed bool | 1,243.9 | 91.3 | 13.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,222.9 | 2,262.5 | 13.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 250.0 | 13.83× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,454.0 | 104.9 | 13.86× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,758.6 | 126.6 | 13.89× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,856.2 | 133.4 | 13.91× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,401.5 | 100.7 | 13.92× faster |
| argwhere | 3 elements | 1,269.4 | 90.7 | 14.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| unique: return counts | 8 elements | 4,379.2 | 312.5 | 14.01× faster |
| tile | 3 elements | 1,636.4 | 115.6 | 14.16× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,370.2 | 4,177.5 | 14.21× faster |
| linspace | 3 elements | 2,278.4 | 159.4 | 14.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,979.5 | 208.0 | 14.32× faster |
| normalize | 3 elements | 1,077.2 | 74.4 | 14.48× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,102.4 | 144.5 | 14.55× faster |
| roll | 3 elements | 3,281.6 | 224.2 | 14.64× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,572.9 | 516.7 | 14.66× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,021.1 | 137.7 | 14.68× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,729.2 | 2,287.5 | 14.75× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,168.7 | 1,833.3 | 14.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,339.6 | 1,833.3 | 14.91× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,712.1 | 180.6 | 15.02× faster |
| 3D vector normalization | pre-existing rows | 1,117.6 | 74.4 | 15.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,997.9 | 2,262.5 | 15.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,709.0 | 375.0 | 15.22× faster |
| 2D vector normalization | pre-existing rows | 1,116.9 | 73.1 | 15.28× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,693.8 | 1,808.4 | 15.31× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,687.5 | 1,806.3 | 15.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 209.0 | 15.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 208.0 | 15.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,318.2 | 147.3 | 15.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,354.0 | 334.0 | 16.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.0 | 334.0 | 16.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,766.6 | 416.7 | 16.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.5 | 209.0 | 16.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,837.9 | 417.6 | 16.37× faster |
| Arguments: unique equal nan | 8 elements | 4,283.3 | 261.2 | 16.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,893.3 | 1,699.5 | 16.41× faster |
| Output reuse: var | 8 × 3, float64 | 5,006.4 | 304.2 | 16.46× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,496.4 | 150.5 | 16.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,707.4 | 765.7 | 16.60× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,133.3 | 1,566.6 | 16.68× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,285.4 | 1,566.7 | 16.78× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,917.0 | 291.5 | 16.87× faster |
| random.seed | seed value | 1,548.2 | 91.6 | 16.90× faster |
| nanmax | 3 elements, finite/NaN | 1,533.1 | 89.9 | 17.05× faster |
| Arguments: unique options | 8 elements | 7,482.4 | 437.5 | 17.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,999.5 | 292.0 | 17.12× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,483.4 | 1,545.8 | 17.13× faster |
| nanmin | 3 elements, finite/NaN | 1,533.2 | 89.4 | 17.15× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,504.2 | 1,541.6 | 17.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,791.0 | 334.0 | 17.34× faster |
| Output reuse: isposinf | 8 × 3, float64 | 995.6 | 57.3 | 17.38× faster |
| Output reuse: std | 8 × 3, float64 | 5,309.8 | 299.2 | 17.75× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,286.8 | 615.6 | 18.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,130.5 | 276.2 | 18.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,437.5 | 292.0 | 18.62× faster |
| Array protocol: contains | 3 int64 elements | 958.8 | 50.8 | 18.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,645.5 | 292.0 | 19.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,085.7 | 261.2 | 19.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,885.6 | 145.8 | 19.79× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,562.5 | 675.0 | 20.09× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,440.6 | 504.1 | 20.71× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,977.6 | 235.2 | 21.16× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,408.9 | 253.3 | 21.35× faster |
| unique: return counts | 512 elements | 7,481.3 | 345.9 | 21.63× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,274.7 | 102.4 | 22.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,314.3 | 235.6 | 22.56× faster |
| Arguments: std correction | 8 × 3, float64 | 5,377.5 | 237.4 | 22.65× faster |
| unique | 3 elements | 3,604.0 | 156.6 | 23.01× faster |
| nansum | 3 elements, finite/NaN | 2,140.6 | 91.7 | 23.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,515.0 | 146.2 | 24.04× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,592.6 | 412.6 | 25.67× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,175.0 | 156.0 | 26.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,729.2 | 6,304.2 | 27.40× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,156.0 | 151.2 | 27.49× faster |
| unique | 1,024 elements | 13,610.4 | 484.1 | 28.11× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,924.7 | 1,323.0 | 28.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,006.2 | 587.5 | 30.65× faster |
| unique: axis=0, return index | 8 × 2 | 12,906.3 | 416.7 | 30.97× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,690.1 | 499.4 | 31.42× faster |
| unique: axis=0, return counts | 512 × 2 | 126,208.3 | 3,877.1 | 32.55× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,060.2 | 858.8 | 32.67× faster |
| unique: axis=0, return counts | 8 × 2 | 14,623.0 | 429.2 | 34.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,195.8 | 4,077.1 | 34.63× faster |
| std | 3 elements | 4,702.0 | 122.3 | 38.45× faster |
| isclose | 3 elements | 7,554.5 | 192.3 | 39.28× faster |
| unique: axis=0, return index | 512 × 2 | 133,731.3 | 3,389.6 | 39.45× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 60,416.4 | 1,371.1 | 44.06× faster |
| var | 3 elements | 4,418.2 | 93.0 | 47.51× faster |
| allclose | 3 elements | 8,418.3 | 122.8 | 68.55× faster |
| cross | 3 elements | 9,505.2 | 79.3 | 119.86× faster |
| 3D vector cross product | pre-existing rows | 9,552.0 | 79.4 | 120.30× faster |
| Array protocol: repr | 3 int64 elements | 9,885.1 | 81.8 | 120.84× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,335.9 | 131.8 | 192.23× faster |
| coplanar | 4 points | 11,657.2 | 49.8 | 234.08× faster |
| coplanar | 1,024 points | 698,968.3 | 1,085.6 | 643.85× faster |
| get vector math | Python setting | — | 41.7 | — |
| set vector math | Python setting | — | 40.9 | — |
| vector math | Python setting | — | 754.3 | — |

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
