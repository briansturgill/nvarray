# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-18 09:24 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2276/2291**
Output reuse at or above 2.0× NumPy: **192/272**
Median nvarray vs NumPy: **3.11× faster** · Average nvarray vs NumPy: **4.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 81.8 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.3 | 1.06× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 105.0 | 110.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.7 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,799.8 | 7,068.0 | 1.04× slower |
| log10 **NumPy wins** | 1,024 elements | 4,718.5 | 4,868.0 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,779.5 | 10,034.0 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,723.0 | 6,836.0 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 6,888.0 | 6,938.3 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,889.0 | 6,938.3 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 79.0 | 79.5 | 1.01× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,123.2 | 7,132.5 | 1.00× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 6,499.9 | 6,500.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 51.1 | 51.1 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 899.9 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.2 | 51.1 | 1.00× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,106.8 | 10,036.7 | 1.01× faster |
| sinh | 1,024 elements | 4,930.5 | 4,894.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,136.7 | 6,070.3 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,035.3 | 6,958.8 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,479.0 | 4,430.0 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,447.8 | 4,397.7 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,159.7 | 5,099.0 | 1.01× faster |
| Arguments: asarray copy | 8 × 3, float64 | 92.0 | 90.5 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,340.5 | 4,258.0 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,193.7 | 3,129.7 | 1.02× faster |
| log1p | 1,024 elements | 4,865.5 | 4,759.8 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 198.8 | 194.3 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 7,999.9 | 1.03× faster |
| arcsin | 1,024 elements | 4,252.3 | 4,145.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.0 | 1.03× faster |
| arctan2 | 1,024 elements | 8,735.7 | 8,494.5 | 1.03× faster |
| arctan | 1,024 elements | 3,612.0 | 3,510.5 | 1.03× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,966.0 | 10,644.3 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,799.9 | 6,600.1 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,337.7 | 10,995.2 | 1.03× faster |
| log2 | 1,024 elements | 3,149.8 | 3,052.2 | 1.03× faster |
| log | 1,024 elements | 3,166.5 | 3,067.3 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,459.7 | 5,288.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,900.1 | 1.03× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,532.0 | 4,370.5 | 1.04× faster |
| expm1 | 1,024 elements | 2,990.3 | 2,879.8 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,140.8 | 3,987.2 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 11,100.1 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,496.5 | 4,320.0 | 1.04× faster |
| Arguments: array copy | 8 × 3, float64 | 94.5 | 90.5 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.1 | 8,900.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,999.9 | 1.05× faster |
| exp | 1,024 elements | 2,329.0 | 2,212.7 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,000.0 | 1.06× faster |
| arccos | 1,024 elements | 4,311.6 | 4,069.4 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,257.5 | 2,127.0 | 1.06× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,971.5 | 10,306.2 | 1.06× faster |
| sin | 1,024 elements | 4,161.3 | 3,895.4 | 1.07× faster |
| tan | 1,024 elements | 3,768.4 | 3,522.3 | 1.07× faster |
| Array method: tolist | 3 elements | 104.5 | 97.6 | 1.07× faster |
| sin out | 512 elements | 2,770.0 | 2,560.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 84.1 | 77.4 | 1.09× faster |
| cos | 1,024 elements | 2,890.5 | 2,652.9 | 1.09× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 710.0 | 651.5 | 1.09× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 15,226.4 | 13,710.2 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,045.7 | 44,989.2 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,094.0 | 48,832.7 | 1.13× faster |
| Arguments: astype copy | 512 × 3, float64 | 115.0 | 100.0 | 1.15× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 462.8 | 401.5 | 1.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 7,200.1 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.5 | 103.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,675.0 | 10,054.5 | 1.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,399.9 | 7,200.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: reshape | 1,024 elements | 151.5 | 129.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 173.5 | 148.2 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 162.0 | 137.7 | 1.18× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,598.3 | 7,259.4 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 214.6 | 181.1 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 105.0 | 88.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,343.5 | 1,110.4 | 1.21× faster |
| Array method: transpose | 3 elements | 187.2 | 152.7 | 1.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,851.2 | 4,738.8 | 1.23× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 100.1 | 79.1 | 1.27× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,813.0 | 3,009.0 | 1.27× faster |
| Array method: ravel | 3 elements | 100.2 | 79.0 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 361.8 | 284.0 | 1.27× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,900.1 | 1.29× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,065.7 | 13,134.6 | 1.30× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,674.2 | 39,534.8 | 1.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,800.1 | 1.31× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,388.0 | 19,396.7 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,970.7 | 35,862.3 | 1.31× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,069.7 | 19,896.5 | 1.31× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,169.4 | 3,929.2 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,194.8 | 38,898.8 | 1.32× faster |
| Array method: reshape | 3 elements | 150.9 | 114.4 | 1.32× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,715.0 | 2,053.6 | 1.32× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 875.8 | 661.5 | 1.32× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 876.5 | 661.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,014.0 | 4,529.8 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 317.5 | 239.0 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.1 | 6,850.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,045.8 | 4,543.7 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 315.5 | 236.0 | 1.34× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,120.3 | 39,695.5 | 1.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,850.0 | 1.34× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,627.7 | 6,303.2 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,543.1 | 1,126.6 | 1.37× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 311.0 | 226.7 | 1.37× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 739.8 | 539.0 | 1.37× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 288.2 | 208.2 | 1.38× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,003.2 | 147,715.5 | 1.39× faster |
| float64 | scalar 3 | 109.5 | 78.8 | 1.39× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,417.5 | 1,016.5 | 1.39× faster |
| float64 | scalar 1,024 | 109.8 | 78.7 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 321.0 | 229.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.2 | 226.0 | 1.43× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 266.5 | 186.2 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.2 | 204.0 | 1.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,700.1 | 1.44× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 267.2 | 184.3 | 1.45× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,497.4 | 3,778.8 | 1.45× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 285.8 | 195.2 | 1.46× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.5 | 220.7 | 1.47× faster |
| zeros | 1,024 elements | 244.7 | 166.6 | 1.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,799.9 | 1.47× faster |
| iterable | 1,024 elements | 111.7 | 75.0 | 1.49× faster |
| iterable | 3 elements | 112.2 | 75.2 | 1.49× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 252.0 | 167.8 | 1.50× faster |
| negative | 1,024 elements | 463.9 | 307.0 | 1.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,900.1 | 1.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,999.9 | 1.54× faster |
| nvarray | 1,024 elements | 243.9 | 157.5 | 1.55× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,963.5 | 10,113.8 | 1.58× faster |
| interp.periodic | 1,024 elements | 25,784.7 | 16,249.0 | 1.59× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 302.2 | 189.2 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| integer add | 1,024 elements, int64 | 510.7 | 317.6 | 1.61× faster |
| sin out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.0 | 199.8 | 1.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,961.3 | 1,207.8 | 1.62× faster |
| nvarray | 3 elements | 134.8 | 83.0 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 170.2 | 104.0 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 549.9 | 1.64× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,629.2 | 994.5 | 1.64× faster |
| frombuffer.writable | 3 elements | 170.8 | 104.0 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,967.2 | 1,193.7 | 1.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,971.1 | 1,192.2 | 1.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,971.5 | 1,187.1 | 1.66× faster |
| log10 | 3 elements | 288.7 | 173.5 | 1.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,967.2 | 1,182.0 | 1.66× faster |
| zeros | 3 elements | 134.7 | 80.9 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 281.0 | 168.5 | 1.67× faster |
| integer operator.add | 1,024 elements, int64 | 505.2 | 302.9 | 1.67× faster |
| empty | 3 elements | 135.0 | 80.9 | 1.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,800.0 | 1.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,998.8 | 1,187.1 | 1.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,299.9 | 1.69× faster |
| sqrt | 1,024 elements | 665.8 | 394.1 | 1.69× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 285.5 | 168.7 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.8 | 193.3 | 1.70× faster |
| sinh | 3 elements | 289.7 | 170.5 | 1.70× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 402.5 | 236.3 | 1.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,800.1 | 1.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,299.9 | 1.71× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.0 | 179.2 | 1.72× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,543.2 | 4,945.9 | 1.73× faster |
| frombuffer | 1,024 elements | 171.3 | 99.0 | 1.73× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,796.5 | 2,179.3 | 1.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 685.5 | 392.2 | 1.75× faster |
| arcsinh | 3 elements | 293.7 | 168.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| arcsin | 3 elements | 286.5 | 163.5 | 1.75× faster |
| frombuffer | 3 elements | 174.5 | 99.2 | 1.76× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,648.5 | 2,067.2 | 1.76× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 413.8 | 234.2 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,269.7 | 5,239.5 | 1.77× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 880.0 | 1.77× faster |
| arctan | 3 elements | 287.2 | 162.0 | 1.77× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,271.8 | 4,665.3 | 1.77× faster |
| log1p | 3 elements | 286.0 | 161.2 | 1.77× faster |
| absolute | 1,024 elements | 466.9 | 263.0 | 1.78× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 260.2 | 146.5 | 1.78× faster |
| sqrt out | 512 elements | 480.0 | 270.0 | 1.78× faster |
| empty | 1,024 elements | 157.9 | 88.8 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 699.9 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 530.0 | 296.3 | 1.79× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,447.2 | 169,069.8 | 1.79× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,075.3 | 1,718.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 970.3 | 541.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 726.6 | 403.9 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,500.1 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| expm1 | 3 elements | 286.8 | 158.0 | 1.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 7,600.1 | 1.82× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 380.0 | 1.82× faster |
| abs | 1,024 elements | 478.2 | 262.9 | 1.82× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,385.3 | 4,604.7 | 1.82× faster |
| exp | 3 elements | 283.0 | 155.3 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,128.9 | 1,168.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.9 | 399.2 | 1.83× faster |
| size | 3 elements | 184.2 | 100.8 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,114.8 | 1,157.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,127.0 | 1,163.3 | 1.83× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 900.0 | 491.5 | 1.83× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.5 | 160.5 | 1.83× faster |
| size | 1,024 elements | 185.2 | 100.5 | 1.84× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,128.1 | 1,153.1 | 1.85× faster |
| Column-major output: square | 16 × 8, float64, transposed | 344.5 | 186.5 | 1.85× faster |
| ones | 1,024 elements | 769.8 | 416.0 | 1.85× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 370.5 | 200.0 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.7 | 176.8 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 814.1 | 439.1 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,364.5 | 735.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.0 | 159.3 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 717.2 | 384.4 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 298.2 | 159.8 | 1.87× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 407.2 | 218.0 | 1.87× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,334.0 | 4,457.8 | 1.87× faster |
| Array method: prod | 1,024 elements | 1,730.0 | 924.0 | 1.87× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,320.5 | 7,646.5 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.8 | 427.3 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 803.1 | 428.5 | 1.87× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,259.0 | 4,938.0 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 296.3 | 158.0 | 1.88× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,565.3 | 4,567.1 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 803.9 | 427.3 | 1.88× faster |
| isscalar | 1,024 elements | 441.0 | 234.3 | 1.88× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 660.3 | 350.5 | 1.88× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 849.8 | 451.0 | 1.88× faster |
| log2 | 3 elements | 285.3 | 151.2 | 1.89× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 376.0 | 199.2 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,859.3 | 2,044.4 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,225.1 | 1,177.6 | 1.89× faster |
| integer maximum | 1,024 elements, int64 | 566.4 | 299.0 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 567.0 | 298.8 | 1.90× faster |
| copysign | 1,024 elements | 752.5 | 396.2 | 1.90× faster |
| log | 3 elements | 283.2 | 149.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,952.0 | 1,026.2 | 1.90× faster |
| isinf | 1,024 elements | 456.0 | 239.7 | 1.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 693.7 | 364.1 | 1.91× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,405.0 | 737.3 | 1.91× faster |
| Column-major output: add | 16 × 8, float64, transposed | 380.2 | 199.5 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.5 | 170.0 | 1.91× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 408.5 | 214.0 | 1.91× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 329.5 | 172.5 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 783.6 | 410.2 | 1.91× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 326.0 | 170.5 | 1.91× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,494.7 | 6,533.8 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 968.0 | 505.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,252.4 | 4,304.2 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 771.5 | 402.3 | 1.92× faster |
| 2D vector component-wise division | pre-existing rows | 280.0 | 146.0 | 1.92× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 958.0 | 499.5 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,224.6 | 1,159.8 | 1.92× faster |
| square | 3 elements | 278.7 | 145.2 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.8 | 417.2 | 1.92× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 544.8 | 283.8 | 1.92× faster |
| integer floor divide | 3 elements, int64 | 291.7 | 151.9 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 749.2 | 389.1 | 1.93× faster |
| isscalar | 3 elements | 445.0 | 231.0 | 1.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 689.8 | 357.8 | 1.93× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 413.0 | 214.2 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 336.2 | 174.0 | 1.93× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 376.7 | 194.5 | 1.94× faster |
| squared length | 128 values, packed bool | 208.7 | 107.7 | 1.94× faster |
| isnan | 1,024 elements | 452.5 | 233.5 | 1.94× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 741.0 | 382.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,923.4 | 989.8 | 1.94× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 10,200.0 | 1.95× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 742.5 | 380.5 | 1.95× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 744.3 | 381.0 | 1.95× faster |
| add | 1,024 elements | 539.8 | 275.7 | 1.96× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 742.5 | 379.2 | 1.96× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 371.2 | 189.5 | 1.96× faster |
| Array method: flatten | 3 elements | 174.0 | 88.8 | 1.96× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 746.0 | 380.5 | 1.96× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.5 | 142.5 | 1.96× faster |
| divmod | 1,024 elements | 7,907.1 | 4,030.9 | 1.96× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 10,300.0 | 1.97× faster |
| multiply | 1,024 elements | 538.4 | 273.2 | 1.97× faster |
| Array method: astype | 3 elements | 216.3 | 109.3 | 1.98× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,257.8 | 1,140.2 | 1.98× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 410.0 | 207.0 | 1.98× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 752.7 | 379.7 | 1.98× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 213.0 | 107.3 | 1.99× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 226.5 | 114.0 | 1.99× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,260.9 | 1,137.9 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 843.4 | 424.2 | 1.99× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,269.1 | 1,139.1 | 1.99× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,268.0 | 1,138.3 | 1.99× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.3 | 1,138.3 | 1.99× faster |
| subtract | 1,024 elements | 547.9 | 274.4 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 848.0 | 424.6 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.2 | 400.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 849.2 | 425.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 425.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,898.0 | 182,176.8 | 2.00× faster |
| full | 1,024 elements | 725.7 | 361.8 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,011.7 | 503.3 | 2.01× faster |
| ndim | 3 elements | 156.8 | 78.0 | 2.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 389.8 | 193.8 | 2.01× faster |
| Array method: flatten | 1,024 elements | 354.8 | 176.3 | 2.01× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 367.5 | 182.5 | 2.01× faster |
| Output reuse: negative | 512 × 3, float64 | 415.0 | 206.0 | 2.01× faster |
| ndim | 1,024 elements | 157.5 | 78.0 | 2.02× faster |
| Output reuse: isnan | 512 × 3, float64 | 391.0 | 193.5 | 2.02× faster |
| Array method: copy | 3 elements | 172.8 | 85.5 | 2.02× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,413.7 | 1,193.7 | 2.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,407.0 | 1,190.2 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,410.5 | 1,191.0 | 2.02× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.5 | 795.7 | 2.02× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,189.1 | 2,562.3 | 2.03× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,030.1 | 1,002.0 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,422.7 | 1,194.1 | 2.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,028.5 | 998.8 | 2.03× faster |
| isinf | 3 elements | 286.0 | 140.5 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,423.0 | 1,189.5 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,417.6 | 1,185.2 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,775.0 | 1,360.2 | 2.04× faster |
| integer mod | 3 elements, int64 | 294.1 | 144.1 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,781.2 | 1,359.8 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,006.3 | 978.1 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,308.6 | 1,125.0 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 766.4 | 373.4 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 313.5 | 152.7 | 2.05× faster |
| Column-major output: add | 16 × 8, int64, transposed | 371.7 | 181.0 | 2.05× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 341.0 | 166.0 | 2.05× faster |
| integer operator.power | 3 elements, int64 | 287.7 | 139.9 | 2.06× faster |
| arctan2 | 3 elements | 319.7 | 155.3 | 2.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 746.9 | 362.5 | 2.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 703.5 | 341.4 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,899.9 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,034.2 | 501.5 | 2.06× faster |
| empty like | 3 elements | 228.7 | 110.7 | 2.07× faster |
| where(condition): 1d | 8 elements | 290.0 | 140.0 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 709.8 | 342.6 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 729.3 | 351.6 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 725.0 | 349.2 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 717.2 | 345.3 | 2.08× faster |
| Output reuse: radians | 8 × 3, float64 | 226.0 | 108.5 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| nanmax | 1,024 elements, finite/NaN | 1,886.5 | 905.2 | 2.08× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 357.0 | 171.2 | 2.09× faster |
| integer remainder | 3 elements, int64 | 301.1 | 144.3 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 5,050.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 943.5 | 451.0 | 2.09× faster |
| signbit | 3 elements | 279.2 | 133.3 | 2.09× faster |
| square | 1,024 elements | 484.8 | 230.8 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 689.5 | 328.1 | 2.10× faster |
| fromiter | 3 elements | 402.5 | 191.5 | 2.10× faster |
| divide | 1,024 elements | 533.6 | 253.8 | 2.10× faster |
| squeeze | 1 × 16 × 64 | 258.5 | 122.8 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 696.1 | 330.5 | 2.11× faster |
| nanmin | 1,024 elements, finite/NaN | 1,908.0 | 905.5 | 2.11× faster |
| Array method: copy | 1,024 elements | 367.0 | 174.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,303.9 | 1,092.2 | 2.11× faster |
| operator.divmod | 3 elements | 592.9 | 280.9 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,250.0 | 4,850.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 847.7 | 400.8 | 2.12× faster |
| Output reuse: invert | 512 × 3, int64 | 420.0 | 198.5 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.0 | 600.0 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| isnan | 3 elements | 285.3 | 134.7 | 2.12× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,020.5 | 953.7 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,697.2 | 7,407.7 | 2.12× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 344.2 | 162.3 | 2.12× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,738.2 | 7,410.2 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,762.3 | 7,417.0 | 2.13× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 364.2 | 171.2 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.1 | 4,700.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,699.9 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 364.1 | 171.1 | 2.13× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 361.8 | 170.0 | 2.13× faster |
| isfinite | 3 elements | 285.2 | 134.0 | 2.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 749.2 | 352.0 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,802.0 | 7,419.8 | 2.13× faster |
| array | 3 elements | 232.6 | 109.2 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,778.3 | 5,993.8 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 844.5 | 396.1 | 2.13× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 346.0 | 162.2 | 2.13× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,944.8 | 7,005.5 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.1 | 4,499.9 | 2.13× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 354.3 | 166.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 733.6 | 343.7 | 2.13× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 361.0 | 169.0 | 2.14× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 440.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 364.1 | 170.3 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,000.0 | 2.14× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 346.5 | 161.8 | 2.14× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,425.6 | 3,933.7 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,506.0 | 5,826.0 | 2.15× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 349.0 | 162.5 | 2.15× faster |
| Output reuse: signbit | 512 × 3, float64 | 355.5 | 165.5 | 2.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,870.0 | 870.0 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 364.5 | 169.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 365.8 | 169.8 | 2.15× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 349.0 | 162.0 | 2.15× faster |
| fmin | 1,024 elements | 564.5 | 261.8 | 2.16× faster |
| true divide | 1,024 elements | 547.5 | 253.8 | 2.16× faster |
| Output reuse: floor divide | 8 × 3, float64 | 589.8 | 273.2 | 2.16× faster |
| fmax | 1,024 elements | 562.0 | 260.3 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,400.0 | 2.16× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,861.2 | 7,808.1 | 2.16× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 375.2 | 173.7 | 2.16× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,040.0 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,512.1 | 1,160.9 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,199.9 | 2.17× faster |
| full like | 1,024 elements | 873.0 | 402.5 | 2.17× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,525.1 | 2,547.2 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 276.7 | 127.5 | 2.17× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,766.8 | 1,735.6 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,524.6 | 1,162.9 | 2.17× faster |
| Column-major output: less | 16 × 8, float64, transposed | 368.0 | 169.5 | 2.17× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 362.2 | 166.8 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 696.1 | 320.3 | 2.17× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 548.5 | 252.2 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 746.1 | 343.0 | 2.18× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 367.2 | 168.8 | 2.18× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 358.5 | 164.7 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 696.1 | 319.5 | 2.18× faster |
| result type | 3 elements | 152.3 | 69.9 | 2.18× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| result type | 1,024 elements | 152.2 | 69.8 | 2.18× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 592.5 | 271.5 | 2.18× faster |
| operator.floordiv | 3 elements | 282.2 | 129.2 | 2.18× faster |
| minimum | 1,024 elements | 538.1 | 246.2 | 2.19× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 390.2 | 178.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 747.3 | 341.8 | 2.19× faster |
| maximum | 1,024 elements | 543.5 | 248.5 | 2.19× faster |
| Output reuse: fmax | 512 × 3, float64 | 786.3 | 359.5 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 743.4 | 339.8 | 2.19× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 395.3 | 180.5 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,547.3 | 1,161.7 | 2.19× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,399.5 | 3,827.7 | 2.19× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,502.9 | 2,506.5 | 2.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,299.5 | 26,069.8 | 2.20× faster |
| Output reuse: sign | 512 × 3, float64 | 956.5 | 435.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.5 | 1,153.9 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 300.0 | 2.20× faster |
| Arguments: empty like shape | 512 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,472.7 | 1,123.0 | 2.20× faster |
| Arguments: fromiter count | 8 Python integers | 496.0 | 225.2 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.8 | 1,154.7 | 2.20× faster |
| right shift | 1,024 elements | 579.1 | 262.6 | 2.21× faster |
| concatenate | 3 elements | 445.0 | 201.5 | 2.21× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,570.0 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 329.5 | 149.0 | 2.21× faster |
| copysign | 3 elements | 302.0 | 136.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 749.2 | 338.3 | 2.21× faster |
| Arguments: interp period | 512 elements | 11,155.0 | 5,030.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,173.0 | 978.9 | 2.22× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 275.3 | 124.0 | 2.22× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 341.0 | 153.5 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 721.1 | 324.6 | 2.22× faster |
| Output reuse: fmin | 512 × 3, float64 | 790.0 | 355.5 | 2.22× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 274.5 | 123.5 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 726.2 | 326.6 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 710.9 | 319.5 | 2.23× faster |
| shape | 1,024 elements | 174.5 | 78.3 | 2.23× faster |
| shape | 3 elements | 175.0 | 78.5 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 705.5 | 316.4 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 777.3 | 348.4 | 2.23× faster |
| rint | 3 elements | 277.8 | 124.5 | 2.23× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,050.0 | 470.0 | 2.23× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 386.3 | 172.8 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.4 | 1,139.1 | 2.24× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 268.5 | 120.0 | 2.24× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 210.0 | 2.24× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 407.3 | 181.5 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 709.0 | 315.6 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,561.7 | 1,140.2 | 2.25× faster |
| operator.right shift | 1,024 elements | 567.3 | 252.5 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,567.2 | 1,142.2 | 2.25× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,382.0 | 6,835.5 | 2.25× faster |
| logical and | 3 elements | 299.3 | 133.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,571.9 | 1,141.8 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 347.0 | 154.0 | 2.25× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,204.3 | 2,752.3 | 2.25× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 386.3 | 171.3 | 2.26× faster |
| trunc | 3 elements | 281.5 | 124.7 | 2.26× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 346.2 | 153.3 | 2.26× faster |
| fmin.different | 1,024 elements | 535.5 | 237.0 | 2.26× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,175.7 | 3,618.2 | 2.26× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,013.5 | 447.5 | 2.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 741.8 | 327.3 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,582.8 | 1,139.1 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 728.5 | 321.1 | 2.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 317.8 | 140.0 | 2.27× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 387.3 | 170.5 | 2.27× faster |
| round.decimals | 3 elements | 1,546.8 | 680.2 | 2.27× faster |
| around.decimals | 3 elements | 1,552.8 | 680.8 | 2.28× faster |
| integer divmod | 3 elements, int64 | 605.1 | 265.2 | 2.28× faster |
| left shift | 1,024 elements | 556.9 | 243.9 | 2.28× faster |
| arccos | 3 elements | 278.8 | 121.8 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 754.7 | 329.7 | 2.29× faster |
| ones like | 1,024 elements | 1,017.0 | 443.8 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,009.8 | 875.0 | 2.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 470.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Array method: max | 1,024 elements | 526.5 | 228.9 | 2.30× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,051.7 | 1,326.7 | 2.30× faster |
| rint | 1,024 elements | 471.3 | 204.7 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,274.2 | 987.1 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 733.6 | 318.4 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,136.7 | 1,360.9 | 2.30× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,552.6 | 1,106.1 | 2.31× faster |
| operator.left shift | 1,024 elements | 539.3 | 233.5 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 704.7 | 305.1 | 2.31× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,638.9 | 3,735.3 | 2.31× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 411.8 | 178.0 | 2.31× faster |
| tan | 3 elements | 278.1 | 120.2 | 2.31× faster |
| sin | 3 elements | 278.4 | 120.3 | 2.31× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,840.8 | 2,520.9 | 2.32× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 470.0 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| cos | 3 elements | 272.9 | 117.6 | 2.32× faster |
| Array method: min | 1,024 elements | 537.5 | 231.6 | 2.32× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,860.7 | 2,524.3 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,162.1 | 1,360.9 | 2.32× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 909.8 | 391.5 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 714.8 | 307.0 | 2.33× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 300.5 | 129.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 728.1 | 312.5 | 2.33× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 794.2 | 340.8 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 283.5 | 121.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,577.7 | 3,672.4 | 2.34× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,509.4 | 2,358.5 | 2.34× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 579.0 | 247.8 | 2.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,005.0 | 430.0 | 2.34× faster |
| Array protocol: unpickle | 3 int64 elements | 1,950.3 | 833.5 | 2.34× faster |
| hypot | 3 elements | 297.5 | 127.1 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 608.2 | 259.8 | 2.34× faster |
| transpose | 1 × 3 | 293.2 | 125.2 | 2.34× faster |
| isfinite | 1,024 elements | 443.8 | 189.5 | 2.34× faster |
| transpose | 16 × 64 | 294.2 | 125.5 | 2.34× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 530.7 | 226.2 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 608.2 | 259.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.7 | 162.0 | 2.35× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,200.5 | 3,487.3 | 2.35× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,558.8 | 2,363.7 | 2.35× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,321.7 | 1,412.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.8 | 1,164.5 | 2.35× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 588.5 | 249.5 | 2.36× faster |
| signbit | 1,024 elements | 427.0 | 181.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,743.8 | 1,162.9 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,734.4 | 1,158.6 | 2.36× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,388.0 | 6,094.7 | 2.36× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 373,536.0 | 157,969.2 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 732.4 | 309.4 | 2.37× faster |
| empty like | 1,024 elements | 251.5 | 106.2 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,748.4 | 1,160.2 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,734.0 | 1,153.9 | 2.37× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 410,053.8 | 172,978.7 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 733.6 | 309.4 | 2.37× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,137.0 | 6,805.8 | 2.37× faster |
| trunc | 1,024 elements | 477.5 | 201.3 | 2.37× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,999.2 | 841.4 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.5 | 258.6 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.3 | 1,006.3 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.1 | 257.8 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,300.0 | 2.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 683.5 | 286.5 | 2.39× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 339.5 | 142.3 | 2.39× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 615.5 | 257.7 | 2.39× faster |
| degrees | 3 elements | 269.0 | 112.6 | 2.39× faster |
| bitwise xor | 1,024 elements | 522.0 | 218.4 | 2.39× faster |
| Output reuse: logical not | 8 × 3, float64 | 219.2 | 91.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 570.5 | 238.5 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.2 | 714.1 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,475.3 | 5,214.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 555.9 | 232.0 | 2.40× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,925.0 | 1,220.0 | 2.40× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 581.5 | 242.5 | 2.40× faster |
| rad2deg | 3 elements | 270.0 | 112.5 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,397.3 | 997.7 | 2.40× faster |
| reshape | 1,024 elements | 479.5 | 199.3 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.3 | 103.2 | 2.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.9 | 230.1 | 2.41× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,879.8 | 2,438.3 | 2.41× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.3 | 230.5 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.5 | 228.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 232.4 | 2.42× faster |
| fmin | 3 elements | 315.7 | 130.2 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 564.5 | 232.8 | 2.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,750.0 | 6,490.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 230.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 586.2 | 241.5 | 2.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 6,500.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.4 | 254.7 | 2.43× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,608.3 | 6,839.5 | 2.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,955.0 | 6,570.0 | 2.43× faster |
| prod | 1,024 elements | 2,176.5 | 895.5 | 2.43× faster |
| count nonzero | 3 elements | 229.8 | 94.5 | 2.43× faster |
| radians | 3 elements | 269.2 | 110.7 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 573.0 | 235.5 | 2.43× faster |
| Array protocol: pickle | 3 int64 elements | 3,128.2 | 1,285.6 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 230.5 | 2.43× faster |
| bitwise or | 1,024 elements | 528.9 | 217.3 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.3 | 230.5 | 2.44× faster |
| Output reuse: add | 512 × 3, float64 | 600.3 | 246.5 | 2.44× faster |
| deg2rad | 3 elements | 269.9 | 110.8 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 626.6 | 257.0 | 2.44× faster |
| bincount | 3 elements | 288.5 | 118.3 | 2.44× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,666.7 | 10,519.0 | 2.44× faster |
| integer subtract | 1,024 elements, int64 | 523.2 | 214.4 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 232.0 | 2.44× faster |
| maximum | 3 elements | 298.7 | 122.2 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,034.0 | 1,648.0 | 2.45× faster |
| bitwise and | 1,024 elements | 528.9 | 216.0 | 2.45× faster |
| round.decimals | 1,024 elements | 2,181.8 | 890.2 | 2.45× faster |
| around.decimals | 1,024 elements | 2,213.2 | 902.5 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 918.0 | 374.2 | 2.45× faster |
| isclose | 1,024 elements | 11,266.3 | 4,592.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,066.4 | 842.2 | 2.45× faster |
| Output reuse: sum | 512 × 3, float64 | 4,024.5 | 1,640.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 757.8 | 308.6 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 744.5 | 303.1 | 2.46× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,832.9 | 2,369.0 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.4 | 229.7 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,200.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,199.9 | 2.47× faster |
| unravel index | 3 elements | 538.0 | 217.7 | 2.47× faster |
| linspace: retstep=True | 512 samples | 3,240.0 | 1,310.0 | 2.47× faster |
| integer operator.subtract | 1,024 elements, int64 | 502.4 | 202.9 | 2.48× faster |
| integer multiply | 1,024 elements, int64 | 819.1 | 330.7 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 372.8 | 150.5 | 2.48× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 508.8 | 205.2 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 225.8 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 575.8 | 232.0 | 2.48× faster |
| fmax | 3 elements | 314.0 | 126.5 | 2.48× faster |
| integer negative | 3 elements, int64 | 270.1 | 108.6 | 2.49× faster |
| fabs | 3 elements | 280.0 | 112.5 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 718.0 | 288.3 | 2.49× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 507.7 | 203.8 | 2.49× faster |
| integer negative | 1,024 elements, int64 | 476.2 | 190.9 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 247.7 | 2.49× faster |
| pow | 3 elements | 313.9 | 125.8 | 2.50× faster |
| frombuffer.offset | 3 elements | 343.5 | 137.5 | 2.50× faster |
| frombuffer.offset | 1,024 elements | 346.0 | 138.5 | 2.50× faster |
| operator.divmod | 1,024 elements | 1,949.6 | 779.9 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 660.2 | 264.1 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.4 | 249.2 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.7 | 228.9 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 623.8 | 249.2 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 624.2 | 249.2 | 2.50× faster |
| Output reuse: sign | 8 × 3, float64 | 223.5 | 89.2 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 5,900.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 5,900.0 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 838.3 | 333.5 | 2.51× faster |
| bitwise invert | 3 elements | 272.3 | 108.3 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,850.0 | 5,900.0 | 2.52× faster |
| operator.xor | 1,024 elements | 514.5 | 204.4 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,711.3 | 679.3 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 572.7 | 227.3 | 2.52× faster |
| integer operator.multiply | 1,024 elements, int64 | 801.6 | 318.1 | 2.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 262.9 | 2.52× faster |
| mod | 1,024 elements | 7,554.9 | 2,997.2 | 2.52× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,771.3 | 1,495.6 | 2.52× faster |
| Output reuse: concatenate | 8 × 3, float64 | 539.8 | 214.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,871.9 | 1,138.3 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,873.4 | 1,138.3 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,100.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 5,900.0 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 572.3 | 226.5 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,879.7 | 1,139.5 | 2.53× faster |
| bitwise not | 3 elements | 273.7 | 108.3 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 718.8 | 284.4 | 2.53× faster |
| ceil | 1,024 elements | 465.9 | 184.3 | 2.53× faster |
| integer absolute | 1,024 elements, int64 | 477.1 | 188.6 | 2.53× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 727.3 | 287.5 | 2.53× faster |
| floor | 1,024 elements | 471.4 | 185.9 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 725.8 | 285.9 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,894.1 | 1,139.8 | 2.54× faster |
| invert | 3 elements | 272.4 | 107.2 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.3 | 98.5 | 2.54× faster |
| integer abs | 1,024 elements, int64 | 479.9 | 188.6 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 537.5 | 211.0 | 2.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 598.7 | 234.8 | 2.55× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,010.5 | 6,670.9 | 2.55× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,604.7 | 3,372.5 | 2.55× faster |
| remainder | 1,024 elements | 7,556.4 | 2,961.1 | 2.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.5 | 236.0 | 2.55× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,350.0 | 920.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 538.8 | 210.8 | 2.56× faster |
| invert | 1,024 elements | 474.7 | 185.6 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,150.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 575.8 | 225.0 | 2.56× faster |
| bitwise not | 1,024 elements | 474.5 | 185.4 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,497.5 | 585.0 | 2.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| integer operator.negative | 1,024 elements, int64 | 461.0 | 180.0 | 2.56× faster |
| linspace: dtype=bool | 512 samples | 3,920.0 | 1,530.0 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.5 | 257.4 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,923.4 | 1,139.1 | 2.57× faster |
| power | 3 elements | 322.6 | 125.7 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 753.1 | 293.4 | 2.57× faster |
| minimum | 3 elements | 300.3 | 116.9 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,066.4 | 803.9 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 551.0 | 214.0 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 448.6 | 174.1 | 2.58× faster |
| Output reuse: sqrt | 8 × 3, float64 | 210.0 | 81.5 | 2.58× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,677.5 | 6,083.7 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.7 | 212.5 | 2.58× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,276.4 | 3,211.1 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,500.0 | 2.58× faster |
| concatenate | 1,024 elements | 975.8 | 378.5 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,799.9 | 2.58× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,306.7 | 3,220.8 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.0 | 255.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 552.8 | 214.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,982.4 | 1,153.9 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 1,960.3 | 758.0 | 2.59× faster |
| integer minimum | 3 elements, int64 | 290.8 | 112.3 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,900.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.1 | 3,900.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,699.9 | 2,200.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,699.9 | 2,200.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.1 | 4,400.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,564.8 | 989.8 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,016.8 | 1,163.7 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 4,300.0 | 2.59× faster |
| integer maximum | 3 elements, int64 | 292.7 | 112.6 | 2.60× faster |
| bitwise invert | 1,024 elements | 482.0 | 185.4 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,737.1 | 668.0 | 2.60× faster |
| column stack | 1,024 elements | 2,384.7 | 916.7 | 2.60× faster |
| bool | scalar 1,024 | 199.8 | 76.8 | 2.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 217.2 | 2.60× faster |
| arange | 1,024 elements | 486.9 | 187.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,031.3 | 1,163.3 | 2.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 464.8 | 178.3 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,039.1 | 1,165.6 | 2.61× faster |
| where | 1,024 elements | 1,160.1 | 444.6 | 2.61× faster |
| integer positive | 1,024 elements, int64 | 476.0 | 182.4 | 2.61× faster |
| bool | scalar 3 | 201.0 | 77.0 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.1 | 240.6 | 2.61× faster |
| logical xor | 3 elements | 294.5 | 112.8 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,750.0 | 2.61× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,299.4 | 3,175.1 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,599.9 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.7 | 217.2 | 2.62× faster |
| Output reuse: floor | 8 × 3, float64 | 214.2 | 81.8 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 571.8 | 218.3 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 573.7 | 219.0 | 2.62× faster |
| Output reuse: isinf | 8 × 3, float64 | 217.5 | 83.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,497.5 | 570.0 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 626.2 | 238.3 | 2.63× faster |
| Output reuse: invert | 8 × 3, int64 | 213.7 | 81.3 | 2.63× faster |
| Output reuse: isfinite | 8 × 3, float64 | 216.5 | 82.3 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.9 | 207.8 | 2.63× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.8 | 153.8 | 2.63× faster |
| Output reuse: isnan | 8 × 3, float64 | 218.5 | 83.0 | 2.63× faster |
| unravel index | 1,024 elements | 1,936.7 | 735.5 | 2.63× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 589.3 | 223.7 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| atleast 1d | 3 elements | 233.5 | 88.5 | 2.64× faster |
| Output reuse: signbit | 8 × 3, float64 | 212.5 | 80.5 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.3 | 238.3 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,048.4 | 1,153.9 | 2.64× faster |
| atleast 1d | 1,024 elements | 233.5 | 88.3 | 2.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 568.4 | 214.8 | 2.65× faster |
| fliplr | 1,024 elements | 284.5 | 107.5 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 474.2 | 178.9 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 208.6 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 632.0 | 238.3 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.6 | 216.4 | 2.66× faster |
| integer less equal | 1,024 elements, int64 | 488.7 | 183.9 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.7 | 252.3 | 2.66× faster |
| Output reuse: abs | 8 × 3, float64 | 218.0 | 82.0 | 2.66× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,635.0 | 990.0 | 2.66× faster |
| normalize | 1,024 elements | 1,993.6 | 748.8 | 2.66× faster |
| Output reuse: rint | 8 × 3, float64 | 209.2 | 78.5 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,033.6 | 1,138.3 | 2.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,432.8 | 1,287.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 899.9 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 636.7 | 238.7 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 665.6 | 249.2 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.4 | 236.7 | 2.67× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,587.2 | 10,322.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,046.5 | 1,139.1 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,050.4 | 1,139.8 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.6 | 236.7 | 2.68× faster |
| Output reuse: negative | 8 × 3, float64 | 218.2 | 81.5 | 2.68× faster |
| diagonal | 32 × 32 | 478.0 | 178.5 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.1 | 2,500.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.1 | 2,500.0 | 2.68× faster |
| integer operator.invert | 1,024 elements, int64 | 464.6 | 173.3 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 672.7 | 250.8 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.5 | 236.7 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 745.7 | 277.7 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,062.5 | 1,140.2 | 2.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 577.0 | 214.8 | 2.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 253.4 | 94.3 | 2.69× faster |
| integer absolute | 3 elements, int64 | 272.2 | 101.2 | 2.69× faster |
| integer abs | 3 elements, int64 | 272.5 | 101.3 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 209.0 | 2.69× faster |
| fliplr | 3 elements | 289.5 | 107.5 | 2.69× faster |
| integer operator.invert | 3 elements, int64 | 261.2 | 96.9 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.3 | 235.9 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 741.8 | 275.0 | 2.70× faster |
| reshape | 3 elements | 491.0 | 182.0 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.4 | 246.9 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,074.6 | 1,139.1 | 2.70× faster |
| Array method: all | 1,024 elements | 1,178.3 | 436.4 | 2.70× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,760.0 | 1,392.3 | 2.70× faster |
| integer operator.power | 1,024 elements, int64 | 1,334.0 | 493.6 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,000.4 | 739.1 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 550.0 | 203.1 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 478.9 | 176.6 | 2.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 465.8 | 171.7 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 670.7 | 246.9 | 2.72× faster |
| integer operator.negative | 3 elements, int64 | 260.6 | 95.9 | 2.72× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,599.2 | 3,164.0 | 2.72× faster |
| integer greater equal | 1,024 elements, int64 | 499.0 | 183.6 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.9 | 246.9 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 411.0 | 151.0 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 558.0 | 205.0 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 646.9 | 237.5 | 2.72× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,616.2 | 3,162.5 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.9 | 236.7 | 2.72× faster |
| logical or | 3 elements | 299.8 | 110.0 | 2.73× faster |
| linspace: dtype=int64 | 512 samples | 4,280.0 | 1,570.0 | 2.73× faster |
| integer greater | 1,024 elements, int64 | 502.9 | 184.4 | 2.73× faster |
| integer equal | 1,024 elements, int64 | 500.5 | 183.4 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,300.0 | 2.73× faster |
| diagonal | 1 × 3 | 487.5 | 178.5 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.8 | 237.5 | 2.73× faster |
| Output reuse: positive | 8 × 3, float64 | 218.2 | 79.8 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 480.9 | 175.8 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 558.2 | 203.9 | 2.74× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 598.0 | 218.2 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 929.3 | 338.3 | 2.75× faster |
| Output reuse: trunc | 8 × 3, float64 | 214.3 | 78.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.0 | 204.5 | 2.75× faster |
| integer less | 1,024 elements, int64 | 503.3 | 183.1 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 440.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| atleast 2d | 3 elements | 412.5 | 150.0 | 2.75× faster |
| atleast 2d | 1,024 elements | 412.8 | 150.0 | 2.75× faster |
| fmin.different | 3 elements | 290.5 | 105.5 | 2.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 473.0 | 171.7 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 648.0 | 235.2 | 2.76× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 370.0 | 2.76× faster |
| sqrt | 3 elements | 267.0 | 96.6 | 2.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 213.7 | 77.3 | 2.76× faster |
| integer operator.greater | 1,024 elements, int64 | 473.3 | 171.1 | 2.77× faster |
| sign | 3 elements | 277.3 | 100.2 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| integer floor divide | 1,024 elements, int64 | 1,458.9 | 526.5 | 2.77× faster |
| integer operator.less | 1,024 elements, int64 | 473.9 | 170.9 | 2.77× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,147.2 | 1,856.2 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,165.3 | 1,858.8 | 2.78× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,625.6 | 3,822.1 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| integer remainder | 1,024 elements, int64 | 1,446.7 | 519.3 | 2.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,058.2 | 736.7 | 2.79× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,025.0 | 5,376.5 | 2.79× faster |
| integer mod | 1,024 elements, int64 | 1,455.2 | 519.8 | 2.80× faster |
| negative | 3 elements | 275.2 | 98.3 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,250.0 | 2.80× faster |
| positive | 3 elements | 272.8 | 97.3 | 2.80× faster |
| arange | 3 elements | 292.7 | 104.3 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,533.2 | 901.6 | 2.81× faster |
| integer not equal | 1,024 elements, int64 | 519.0 | 184.7 | 2.81× faster |
| sum method: out | 8 × 4 × 3, float64 | 985.0 | 350.0 | 2.81× faster |
| integer positive | 3 elements, int64 | 271.4 | 96.4 | 2.82× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 631.5 | 224.3 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 275.5 | 97.8 | 2.82× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,082.0 | 1,093.7 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 4,500.0 | 2.82× faster |
| Array method: max | 3 elements | 409.2 | 144.9 | 2.82× faster |
| absolute | 3 elements | 276.1 | 97.7 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,499.9 | 2,300.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.1 | 4,599.9 | 2.83× faster |
| abs | 3 elements | 276.9 | 97.9 | 2.83× faster |
| copy | 1,024 elements | 537.5 | 190.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,007.2 | 1,062.3 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 677.7 | 239.1 | 2.83× faster |
| integer operator.equal | 1,024 elements, int64 | 485.9 | 171.4 | 2.83× faster |
| operator.floordiv | 1,024 elements | 1,446.5 | 510.1 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 234.4 | 2.84× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,443.7 | 508.4 | 2.84× faster |
| outer | 1,024 elements | 6,988.0 | 2,460.0 | 2.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,200.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.1 | 4,400.0 | 2.84× faster |
| floor divide | 3 elements | 316.9 | 111.5 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,250.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,250.0 | 4,300.0 | 2.85× faster |
| 2D vector absolute value | pre-existing rows | 276.6 | 97.0 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 670.7 | 235.2 | 2.85× faster |
| diag | 32 elements | 1,005.5 | 352.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| divide | 3 elements | 287.8 | 100.7 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 259.3 | 90.7 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 234.4 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,300.0 | 2.86× faster |
| Array method: min | 3 elements | 410.5 | 143.5 | 2.86× faster |
| true divide | 3 elements | 288.1 | 100.7 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,299.9 | 2,200.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,600.0 | 4,400.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 699.0 | 243.7 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,031.6 | 708.2 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 672.7 | 234.4 | 2.87× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 597.0 | 208.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,650.0 | 5,450.0 | 2.87× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,333.0 | 3,944.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 1,130.0 | 2.88× faster |
| nonzero | 3 elements | 412.2 | 143.3 | 2.88× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,083.2 | 1,766.2 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,350.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,550.0 | 5,399.9 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| flip | 3 elements | 360.0 | 125.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 2,500.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 4,400.0 | 2.89× faster |
| floor | 3 elements | 273.8 | 94.8 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,599.9 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 4,500.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.1 | 238.3 | 2.89× faster |
| logical not | 3 elements | 273.8 | 94.5 | 2.90× faster |
| Output reuse: fmax | 8 × 3, float64 | 379.7 | 131.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,400.0 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.0 | 232.8 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.2 | 237.9 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 4,500.0 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.8 | 232.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.4 | 737.9 | 2.91× faster |
| ceil | 3 elements | 273.7 | 93.9 | 2.91× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.6 | 232.0 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 704.5 | 241.5 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 258.3 | 88.5 | 2.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,965.6 | 673.4 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,299.9 | 2,500.0 | 2.92× faster |
| flip | 1,024 elements | 366.5 | 125.5 | 2.92× faster |
| squeeze | 1 × 3 | 281.0 | 96.2 | 2.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,892.5 | 59,850.0 | 2.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 499.5 | 170.9 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| Array method: prod | 3 elements | 481.3 | 164.5 | 2.93× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,789.0 | 5,388.2 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 259.1 | 88.4 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 694.5 | 236.7 | 2.93× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,975.5 | 1,013.0 | 2.94× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 663.0 | 225.7 | 2.94× faster |
| integer pow | 1,024 elements, int64 | 1,343.7 | 457.4 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 270.3 | 92.0 | 2.94× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,056.8 | 59,546.3 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| subtract | 3 elements | 295.0 | 100.3 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 260.1 | 88.4 | 2.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 561.3 | 190.4 | 2.95× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,072.8 | 1,380.3 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,400.0 | 2.95× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,262.2 | 3,471.5 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,353.5 | 1,133.8 | 2.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| matmul | 1,024 elements | 959.3 | 324.1 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.1 | 232.8 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 5,100.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 5,100.0 | 2.96× faster |
| allclose | 1,024 elements | 12,514.8 | 4,226.5 | 2.96× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,281.5 | 7,517.0 | 2.96× faster |
| column stack | 3 elements | 1,287.2 | 434.0 | 2.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 693.0 | 233.6 | 2.97× faster |
| add | 3 elements | 293.9 | 98.9 | 2.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,247.7 | 1,092.2 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 402.3 | 135.2 | 2.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 561.9 | 188.7 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 5,100.0 | 2.98× faster |
| intp | scalar 1,024 | 223.7 | 75.0 | 2.98× faster |
| Output reuse: left shift | 512 × 3, int64 | 659.0 | 220.7 | 2.99× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 665.0 | 222.7 | 2.99× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,084.8 | 1,702.5 | 2.99× faster |
| int64 | scalar 3 | 224.0 | 75.0 | 2.99× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.2 | 1,115.6 | 2.99× faster |
| multiply | 3 elements | 294.6 | 98.6 | 2.99× faster |
| integer power | 1,024 elements, int64 | 1,349.9 | 451.7 | 2.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 698.4 | 233.6 | 2.99× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,341.2 | 7,467.0 | 2.99× faster |
| 2D vector addition | indexed row, tuple as right operand | 565.5 | 188.7 | 3.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 668.0 | 222.7 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,199.9 | 2,400.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| intp | scalar 3 | 225.0 | 75.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 899.9 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 199.9 | 3.00× faster |
| Array method: any | 3 elements | 782.5 | 260.7 | 3.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 240.2 | 80.0 | 3.00× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,978.2 | 3,655.0 | 3.00× faster |
| random.rand | 1,024 elements | 3,826.0 | 1,272.3 | 3.01× faster |
| integer not equal | 3 elements, int64 | 294.3 | 97.8 | 3.01× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 701.6 | 232.8 | 3.01× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,275.8 | 4,403.0 | 3.02× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,459.5 | 3,467.1 | 3.02× faster |
| eye | 32 × 32 | 1,041.0 | 345.0 | 3.02× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 812.0 | 269.0 | 3.02× faster |
| int64 | scalar 1,024 | 225.5 | 74.7 | 3.02× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,890.2 | 1,619.8 | 3.02× faster |
| clip | 1,024 elements | 1,964.6 | 649.8 | 3.02× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 557.6 | 184.4 | 3.02× faster |
| linalg.norm | 1,024 elements | 1,254.2 | 414.7 | 3.02× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,277.8 | 4,390.2 | 3.02× faster |
| Output reuse: fmin | 8 × 3, float64 | 377.5 | 124.8 | 3.02× faster |
| sign | 1,024 elements | 1,014.0 | 335.1 | 3.03× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 1,000.0 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,650.0 | 3.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 559.5 | 184.4 | 3.03× faster |
| integer greater equal | 3 elements, int64 | 294.5 | 97.0 | 3.04× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,749.2 | 6,833.7 | 3.04× faster |
| where(condition): 2d | 512 × 2 | 4,555.0 | 1,500.0 | 3.04× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,268.7 | 9,307.2 | 3.04× faster |
| Array method: sum | 1,024 elements | 614.7 | 202.1 | 3.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.6 | 232.8 | 3.04× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,217.6 | 1,713.1 | 3.05× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 724.2 | 237.5 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,520.2 | 2,791.8 | 3.05× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,317.3 | 2,724.8 | 3.05× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 405.5 | 132.8 | 3.05× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 405.5 | 132.8 | 3.05× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 588.3 | 192.6 | 3.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 530.0 | 3.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,986.3 | 1,303.8 | 3.06× faster |
| Output reuse: remainder | 8 × 3, float64 | 589.5 | 192.8 | 3.06× faster |
| sort | 3 elements, non-monotonic | 614.3 | 200.8 | 3.06× faster |
| bitwise xor | 3 elements | 293.1 | 95.8 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 4,050.0 | 3.06× faster |
| diag | 3 elements | 783.2 | 255.8 | 3.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,026.0 | 8,498.7 | 3.06× faster |
| not equal | 3 elements | 300.3 | 98.0 | 3.06× faster |
| Array method: astype | 1,024 elements | 647.1 | 211.0 | 3.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,166.4 | 706.2 | 3.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,501.5 | 815.2 | 3.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 584.9 | 190.6 | 3.07× faster |
| 3D vector negation | pre-existing rows | 266.5 | 86.8 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 708.2 | 230.5 | 3.07× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,308.1 | 2,703.1 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 649.9 | 3.08× faster |
| bitwise or | 3 elements | 294.8 | 95.7 | 3.08× faster |
| 3D vector addition | indexed row, tuple as right operand | 586.6 | 190.4 | 3.08× faster |
| count nonzero | 128 values, packed bool | 207.5 | 67.3 | 3.08× faster |
| integer less | 3 elements, int64 | 293.9 | 95.3 | 3.08× faster |
| Output reuse: right shift | 512 × 3, int64 | 679.0 | 220.0 | 3.09× faster |
| less equal | 3 elements | 302.1 | 97.8 | 3.09× faster |
| integer equal | 3 elements, int64 | 294.2 | 95.2 | 3.09× faster |
| 2D vector negation | pre-existing rows | 265.9 | 86.0 | 3.09× faster |
| integer add | 3 elements, int64 | 291.6 | 94.3 | 3.09× faster |
| greater equal | 3 elements | 303.0 | 97.9 | 3.09× faster |
| 2D vector addition | indexed row, tuple as left operand | 571.2 | 184.5 | 3.10× faster |
| integer greater | 3 elements, int64 | 295.2 | 95.3 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| isclose | 128 × 128, strided int64, broadcast column | 52,719.8 | 16,991.8 | 3.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,420.3 | 1,102.3 | 3.10× faster |
| eye | 2 × 2 | 756.0 | 243.5 | 3.10× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,739.7 | 560.0 | 3.11× faster |
| less | 3 elements | 298.7 | 96.1 | 3.11× faster |
| equal | 3 elements | 301.5 | 96.7 | 3.12× faster |
| Output reuse: divide | 8 × 3, float64 | 368.0 | 118.0 | 3.12× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,835.0 | 5,397.8 | 3.12× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,607.0 | 3,079.0 | 3.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 581.6 | 186.3 | 3.12× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 456.5 | 146.2 | 3.12× faster |
| integer multiply | 3 elements, int64 | 292.0 | 93.5 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,600.0 | 3.12× faster |
| greater | 3 elements | 303.0 | 96.9 | 3.13× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,278.9 | 6,163.4 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,950.0 | 3.13× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 584.1 | 186.6 | 3.13× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 559.5 | 178.7 | 3.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,225.8 | 710.9 | 3.13× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,875.7 | 1,876.0 | 3.13× faster |
| Output reuse: add | 8 × 3, float64 | 375.7 | 119.8 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.1 | 2,200.0 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,550.0 | 4,000.0 | 3.14× faster |
| bitwise and | 3 elements | 292.5 | 93.1 | 3.14× faster |
| integer subtract | 3 elements, int64 | 294.0 | 93.4 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,299.9 | 2,000.0 | 3.15× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 560.8 | 178.0 | 3.15× faster |
| integer power | 3 elements, int64 | 291.6 | 92.5 | 3.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 587.5 | 186.3 | 3.15× faster |
| left shift | 3 elements | 294.2 | 93.2 | 3.16× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,768.3 | 560.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,959.8 | 935.9 | 3.16× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,303.7 | 2,625.5 | 3.16× faster |
| integer pow | 3 elements, int64 | 292.4 | 92.4 | 3.16× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,493.8 | 6,159.9 | 3.16× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,774.3 | 560.2 | 3.17× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,344.7 | 2,633.8 | 3.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,095.0 | 345.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 2,000.0 | 3.17× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,506.9 | 2,678.3 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| squared distance | 1,024 elements | 1,406.4 | 441.8 | 3.18× faster |
| right shift | 3 elements | 292.9 | 92.0 | 3.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 4,000.0 | 3.20× faster |
| floor divide | 1,024 elements | 7,564.7 | 2,356.5 | 3.21× faster |
| random.rand | 3 elements | 441.5 | 137.5 | 3.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 369.5 | 115.0 | 3.21× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,680.3 | 3,323.1 | 3.21× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,514.3 | 2,647.5 | 3.22× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 834.7 | 259.5 | 3.22× faster |
| integer less equal | 3 elements, int64 | 306.0 | 95.1 | 3.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 630.0 | 3.22× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 584.9 | 181.5 | 3.22× faster |
| copy | 3 elements | 340.7 | 105.7 | 3.22× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 582.0 | 180.1 | 3.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,499.9 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,350.8 | 2,575.5 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 4,000.0 | 3.25× faster |
| 3D vector subtraction | pre-existing rows | 284.2 | 87.4 | 3.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,050.0 | 629.7 | 3.26× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,523.3 | 2,615.0 | 3.26× faster |
| logical and | 1,024 elements | 1,072.6 | 329.0 | 3.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,201.6 | 674.2 | 3.27× faster |
| Output reuse: copysign | 8 × 3, float64 | 371.3 | 113.7 | 3.27× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 460.3 | 140.8 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,405.0 | 735.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,455.0 | 1,360.0 | 3.28× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 842.8 | 257.0 | 3.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 672.7 | 204.7 | 3.29× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,547.5 | 2,599.1 | 3.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,335.0 | 710.0 | 3.29× faster |
| 2D vector subtraction | pre-existing rows | 283.6 | 86.1 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,599.9 | 1,700.0 | 3.29× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 465.3 | 141.2 | 3.30× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 630.5 | 191.3 | 3.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 376.7 | 114.2 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 747.7 | 226.6 | 3.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,230.0 | 2,190.0 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.5 | 205.5 | 3.30× faster |
| operator.matmul | 1,024 elements | 951.7 | 288.2 | 3.30× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,900.0 | 3,299.9 | 3.30× faster |
| 3D vector component-wise division | pre-existing rows | 279.2 | 84.4 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 730.0 | 3.32× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 459.5 | 138.5 | 3.32× faster |
| mod | 3 elements | 315.9 | 95.0 | 3.33× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.6 | 84.6 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 757.0 | 227.3 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 3D vector component-wise multiplication | pre-existing rows | 286.0 | 85.5 | 3.35× faster |
| random.uniform | 1,024 elements | 4,740.3 | 1,414.5 | 3.35× faster |
| determinant | 32 × 32 | 6,552.6 | 1,950.3 | 3.36× faster |
| Output reuse: round | 512 × 3, float64 | 809.8 | 241.0 | 3.36× faster |
| 3D vector addition | pre-existing rows | 289.0 | 86.0 | 3.36× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,336.0 | 694.2 | 3.37× faster |
| count nonzero | 1,024 elements | 590.7 | 175.3 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,750.0 | 3.37× faster |
| 2D vector addition | pre-existing rows | 284.7 | 84.4 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,314.6 | 1,276.9 | 3.38× faster |
| 2D vector subtraction | existing row, tuple as right operand | 472.1 | 139.7 | 3.38× faster |
| integer operator.not equal | 3 elements, int64 | 285.2 | 84.3 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 693.0 | 204.7 | 3.39× faster |
| repeat | 1,024 elements | 1,770.5 | 522.0 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,027.3 | 597.7 | 3.39× faster |
| array equiv | 3 elements | 1,112.8 | 328.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.1 | 3,300.0 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| count nonzero | 16,384 values, packed bool | 791.2 | 232.5 | 3.40× faster |
| Arguments: searchsorted right | 8 elements | 638.7 | 187.5 | 3.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 468.4 | 137.4 | 3.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 981.5 | 287.5 | 3.41× faster |
| logical or | 1,024 elements | 1,062.1 | 311.0 | 3.42× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,926.0 | 563.2 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,019.9 | 590.6 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 690.0 | 3.42× faster |
| operator.left shift | 3 elements | 281.4 | 82.2 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,058.6 | 600.8 | 3.43× faster |
| Output reuse: logical not | 512 × 3, float64 | 793.5 | 231.5 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| remainder | 3 elements | 325.7 | 94.9 | 3.43× faster |
| diff | 3 elements | 1,335.5 | 389.0 | 3.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 485.9 | 141.4 | 3.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 285.7 | 83.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,964.5 | 570.7 | 3.44× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 447.5 | 130.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 899.9 | 3.44× faster |
| linalg.det | 32 × 32 | 6,759.8 | 1,959.8 | 3.45× faster |
| diff | 1,024 elements | 1,608.2 | 466.0 | 3.45× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,100.0 | 3.45× faster |
| integer operator.equal | 3 elements, int64 | 283.9 | 82.1 | 3.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,279.7 | 947.7 | 3.46× faster |
| integer operator.greater equal | 3 elements, int64 | 284.4 | 82.1 | 3.46× faster |
| rollaxis | 1 × 3 | 535.0 | 154.3 | 3.47× faster |
| 2D vector addition | existing row, tuple as right operand | 483.5 | 139.4 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| matmul | 3 elements | 537.3 | 154.6 | 3.48× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 188.3 | 3.48× faster |
| not equal | 1,024 elements | 647.1 | 186.0 | 3.48× faster |
| operator.right shift | 3 elements | 284.3 | 81.7 | 3.48× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.1 | 3,200.0 | 3.48× faster |
| integer operator.greater | 3 elements, int64 | 286.2 | 82.1 | 3.49× faster |
| squared length | 16,384 values, packed bool | 789.3 | 226.2 | 3.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 655.5 | 187.5 | 3.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 485.3 | 138.8 | 3.50× faster |
| vstack | 1,024 elements | 2,009.0 | 574.5 | 3.50× faster |
| rollaxis | 16 × 64 | 540.3 | 154.5 | 3.50× faster |
| 2D vector subtraction | existing row, tuple as left operand | 472.0 | 134.9 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 659.4 | 188.3 | 3.50× faster |
| 2D vector addition | existing row, tuple as left operand | 471.4 | 134.6 | 3.50× faster |
| dot | 1,024 elements | 841.8 | 240.3 | 3.50× faster |
| less equal | 1,024 elements | 647.4 | 184.7 | 3.51× faster |
| inner | 1,024 elements | 977.5 | 278.7 | 3.51× faster |
| equal | 1,024 elements | 646.6 | 184.3 | 3.51× faster |
| integer operator.less equal | 3 elements, int64 | 288.4 | 82.2 | 3.51× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 550.0 | 3.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 286.9 | 81.7 | 3.51× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,038.6 | 3,142.6 | 3.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 370.0 | 3.51× faster |
| integer operator.subtract | 3 elements, int64 | 286.2 | 81.4 | 3.52× faster |
| integer operator.add | 3 elements, int64 | 281.7 | 80.1 | 3.52× faster |
| integer operator.less | 3 elements, int64 | 289.1 | 82.2 | 3.52× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 686.0 | 195.0 | 3.52× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 472.2 | 134.2 | 3.52× faster |
| Arguments: unique equal nan | 512 elements | 7,920.0 | 2,250.0 | 3.52× faster |
| all | 1,024 elements | 1,617.7 | 459.5 | 3.52× faster |
| less | 1,024 elements | 643.8 | 182.8 | 3.52× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 23,979.3 | 6,803.2 | 3.52× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 661.3 | 187.5 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,213.7 | 910.9 | 3.53× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,428.2 | 2,955.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,002.0 | 1,133.5 | 3.53× faster |
| integer operator.multiply | 3 elements, int64 | 280.7 | 79.5 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,107.0 | 879.7 | 3.53× faster |
| operator.xor | 3 elements | 287.5 | 81.4 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,285.0 | 1,210.0 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 735.9 | 207.8 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,299.8 | 1,496.5 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,101.6 | 875.0 | 3.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| greater equal | 1,024 elements | 653.7 | 183.8 | 3.56× faster |
| 3D vector addition | existing row, tuple as right operand | 500.9 | 140.8 | 3.56× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,867.8 | 1,086.0 | 3.56× faster |
| logical xor | 1,024 elements | 966.7 | 271.2 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 739.8 | 207.4 | 3.57× faster |
| trace | 32 × 32 | 772.2 | 216.2 | 3.57× faster |
| broadcast arrays | 1,024 elements | 859.8 | 240.7 | 3.57× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 189.8 | 53.1 | 3.57× faster |
| identity | 32 × 32 | 1,353.0 | 378.2 | 3.58× faster |
| array equal | 3 elements | 966.3 | 270.0 | 3.58× faster |
| broadcast arrays | 3 elements | 862.7 | 241.0 | 3.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.2 | 188.3 | 3.58× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,485.0 | 414.5 | 3.58× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,243.8 | 6,766.9 | 3.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 157.0 | 3.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.8 | 188.3 | 3.59× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 190.6 | 53.1 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 558.2 | 155.5 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.3 | 156.3 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 155.5 | 3.60× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 15,534.6 | 4,316.9 | 3.60× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 469.0 | 130.2 | 3.60× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.9 | 51.6 | 3.60× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,182.0 | 328.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,007.8 | 555.9 | 3.61× faster |
| integer divide | 3 elements, int64 | 596.0 | 165.0 | 3.61× faster |
| greater | 1,024 elements | 665.5 | 184.1 | 3.61× faster |
| 3D vector subtraction | existing row, tuple as left operand | 493.9 | 136.6 | 3.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,055.1 | 2,502.3 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,424.6 | 668.8 | 3.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 643.0 | 177.3 | 3.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 562.5 | 3.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 375.2 | 103.0 | 3.64× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,951.3 | 1,358.0 | 3.65× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 193.7 | 53.1 | 3.65× faster |
| trace | 1 × 3 | 744.5 | 204.0 | 3.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,833.6 | 1,050.4 | 3.65× faster |
| ravel multi index | 3 elements | 677.2 | 185.5 | 3.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 564.8 | 154.7 | 3.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,316.8 | 908.2 | 3.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,845.3 | 1,050.8 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,317.6 | 906.3 | 3.66× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 497.9 | 136.0 | 3.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 563.7 | 153.9 | 3.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,840.2 | 1,048.4 | 3.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,092.6 | 571.1 | 3.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,914.7 | 1,068.0 | 3.67× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,369.6 | 373.6 | 3.67× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,299.2 | 3,350.2 | 3.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.6 | 183.6 | 3.67× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,301.2 | 3,347.7 | 3.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 195.3 | 53.1 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,116.8 | 2,477.3 | 3.68× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,589.2 | 55,591.5 | 3.68× faster |
| Array protocol: iter | 3 int64 elements | 403.0 | 109.5 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 470.7 | 127.7 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,673.0 | 993.8 | 3.70× faster |
| Output reuse: positive | 512 × 3, float64 | 754.2 | 203.8 | 3.70× faster |
| 3D vector addition | existing row, tuple as left operand | 503.0 | 135.9 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 183.6 | 3.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,277.3 | 885.2 | 3.70× faster |
| Arguments: take clip | 8 × 3, float64 | 718.3 | 194.0 | 3.70× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,111.5 | 1,649.8 | 3.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,299.9 | 1,700.0 | 3.71× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,803.0 | 2,645.0 | 3.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 383.5 | 103.2 | 3.72× faster |
| ix  | 1,024 elements | 1,549.9 | 416.8 | 3.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 651.6 | 175.0 | 3.72× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,396.1 | 911.7 | 3.73× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 491.9 | 132.0 | 3.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,083.2 | 559.0 | 3.73× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 186.7 | 50.0 | 3.73× faster |
| cross | 1,024 × 3 | 16,982.0 | 4,547.5 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,650.0 | 2,850.0 | 3.74× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 677.7 | 181.3 | 3.74× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,065.8 | 1,355.0 | 3.74× faster |
| integer true divide | 3 elements, int64 | 616.3 | 164.8 | 3.74× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,900.4 | 2,645.3 | 3.74× faster |
| integer operator.matmul | 3 elements, int64 | 499.7 | 133.4 | 3.75× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,962.8 | 3,459.7 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 659.8 | 175.8 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,674.2 | 978.1 | 3.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,487.5 | 927.3 | 3.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,485.5 | 926.0 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 648.4 | 171.9 | 3.77× faster |
| Output reuse: prod | 512 × 3, float64 | 3,936.0 | 1,043.0 | 3.77× faster |
| interp.unordered | 3 elements | 674.7 | 178.7 | 3.78× faster |
| array equiv | 1,024 elements | 1,562.7 | 413.8 | 3.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,240.0 | 3.78× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,156.7 | 7,965.8 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 910.0 | 240.0 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 641.4 | 168.8 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,640.2 | 694.5 | 3.80× faster |
| vecdot | 3 elements | 506.8 | 133.2 | 3.80× faster |
| positive | 1,024 elements | 695.7 | 182.8 | 3.81× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 733.8 | 192.8 | 3.81× faster |
| vstack | 3 elements | 1,386.8 | 364.0 | 3.81× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 637.9 | 167.2 | 3.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 500.0 | 3.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,435.5 | 899.2 | 3.82× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,239.3 | 323.8 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,630.0 | 1,470.0 | 3.83× faster |
| squared length | 128 values, stepped bool | 254.7 | 66.5 | 3.83× faster |
| Output reuse: less | 8 × 3, float64 | 378.2 | 98.7 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: greater | 8 × 3, float64 | 381.5 | 99.5 | 3.83× faster |
| Arguments: index range | 512 × 3, float64 | 17,190.0 | 4,480.0 | 3.84× faster |
| divmod | 3 elements | 623.6 | 162.4 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 633.6 | 164.8 | 3.84× faster |
| squared length | 1,024 elements | 885.3 | 230.2 | 3.85× faster |
| identity | 2 × 2 | 1,052.0 | 273.5 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 643.7 | 167.2 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 637.9 | 165.6 | 3.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 379.5 | 98.5 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,717.0 | 1,481.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,585.9 | 2,478.5 | 3.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,292.6 | 850.8 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| ix  | 3 elements | 1,558.0 | 401.9 | 3.88× faster |
| logical not | 1,024 elements | 743.6 | 191.8 | 3.88× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 490.0 | 3.88× faster |
| array equal | 1,024 elements | 1,382.0 | 356.3 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,370.0 | 4,991.8 | 3.88× faster |
| flatnonzero | 3 elements | 769.0 | 198.0 | 3.88× faster |
| distance | 1,024 elements | 1,872.4 | 482.1 | 3.88× faster |
| where | 3 elements | 513.8 | 132.2 | 3.89× faster |
| Output reuse: equal | 8 × 3, float64 | 379.3 | 97.5 | 3.89× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 505.6 | 129.7 | 3.90× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,941.0 | 752.2 | 3.91× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,276.7 | 837.5 | 3.91× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,364.5 | 1,114.8 | 3.92× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 711.3 | 181.6 | 3.92× faster |
| Output reuse: less equal | 8 × 3, float64 | 379.8 | 96.8 | 3.92× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 890.0 | 3.93× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,652.0 | 1,180.5 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,745.7 | 696.5 | 3.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 722.0 | 183.0 | 3.95× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,976.0 | 5,062.4 | 3.95× faster |
| Output reuse: greater equal | 8 × 3, float64 | 382.0 | 96.8 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,750.8 | 695.7 | 3.95× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 888.8 | 224.0 | 3.97× faster |
| argmax | 1,024 elements | 1,218.5 | 307.0 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,757.4 | 2,455.5 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 700.0 | 175.8 | 3.98× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,315.0 | 330.0 | 3.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,199.9 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place floor divide | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 848.3 | 211.5 | 4.01× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,620.2 | 1,644.0 | 4.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,750.0 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 714.1 | 176.2 | 4.05× faster |
| interp | 3 elements | 675.0 | 166.5 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 864.8 | 212.5 | 4.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,666.3 | 12,134.8 | 4.09× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 37,056.7 | 9,040.0 | 4.10× faster |
| stack | 1,024 elements | 1,907.4 | 464.8 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 873.5 | 212.5 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,251.3 | 9,779.7 | 4.12× faster |
| interp.unordered | 1,024 elements | 42,380.2 | 10,294.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,584.2 | 383.8 | 4.13× faster |
| Array protocol: repr | 1,024 int64 elements | 16,133.0 | 3,901.4 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,408.8 | 14,543.2 | 4.15× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 455.0 | 109.5 | 4.16× faster |
| integer operator.true divide | 3 elements, int64 | 589.4 | 141.8 | 4.16× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 380.0 | 4.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,287.5 | 788.3 | 4.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,294.9 | 788.3 | 4.18× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 458.8 | 109.5 | 4.19× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,515.8 | 361.0 | 4.20× faster |
| around | 1,024 elements | 893.0 | 212.5 | 4.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.4 | 572.7 | 4.21× faster |
| cumsum | 1,024 elements | 4,286.5 | 1,017.7 | 4.21× faster |
| vecdot | 1,024 elements | 928.8 | 220.0 | 4.22× faster |
| full like | 3 elements | 709.5 | 168.0 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,266.4 | 299.2 | 4.23× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 486.0 | 114.5 | 4.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,000.0 | 4.25× faster |
| searchsorted | 3 elements | 629.3 | 148.0 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,407.0 | 799.2 | 4.26× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 568.5 | 133.0 | 4.27× faster |
| full | 3 elements | 544.0 | 127.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: argmin | 8 × 3, float64 | 607.7 | 141.2 | 4.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,480.1 | 807.8 | 4.31× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,619.5 | 375.2 | 4.32× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,419.9 | 792.2 | 4.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 719.5 | 166.4 | 4.32× faster |
| hypot | 1,024 elements | 3,097.5 | 716.3 | 4.32× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 758.5 | 175.0 | 4.33× faster |
| degrees | 1,024 elements | 1,261.8 | 290.8 | 4.34× faster |
| meshgrid | two 32-element vectors | 7,177.2 | 1,653.0 | 4.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,577.3 | 591.4 | 4.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 730.1 | 167.2 | 4.37× faster |
| repeat | 3 elements | 624.5 | 143.0 | 4.37× faster |
| rad2deg | 1,024 elements | 1,271.1 | 290.8 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.5 | 141.5 | 4.39× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 400.0 | 4.40× faster |
| operator.matmul | 3 elements | 518.2 | 117.5 | 4.41× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,769.5 | 400.2 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 676.5 | 152.2 | 4.44× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,637.1 | 593.0 | 4.45× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,636.3 | 10,023.0 | 4.45× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,390.0 | 1,210.0 | 4.45× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,765.0 | 395.8 | 4.46× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 370.0 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,648.8 | 591.8 | 4.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,457.8 | 771.9 | 4.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,617.2 | 1,028.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Arguments: index range | 8 × 3, float64 | 1,276.0 | 283.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,425.4 | 538.3 | 4.51× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,784.5 | 394.3 | 4.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,840.0 | 6,145.0 | 4.53× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,790.5 | 394.3 | 4.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,598.8 | 572.3 | 4.54× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,095.0 | 6,830.0 | 4.55× faster |
| integer divide | 1,024 elements, int64 | 1,766.8 | 387.2 | 4.56× faster |
| integer true divide | 1,024 elements, int64 | 1,763.8 | 386.5 | 4.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 437.3 | 95.7 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 349.9 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,382.0 | 301.6 | 4.58× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,761.5 | 384.3 | 4.58× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,044.0 | 9,607.0 | 4.58× faster |
| Array method: mean | 1,024 elements | 1,639.2 | 357.0 | 4.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,651.6 | 576.6 | 4.60× faster |
| broadcast shapes | 1,024 elements | 869.0 | 188.7 | 4.61× faster |
| round | 1,024 elements | 847.3 | 182.6 | 4.64× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 448.7 | 96.5 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| broadcast shapes | 3 elements | 880.0 | 188.5 | 4.67× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,655.0 | 6,745.0 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,346.5 | 286.0 | 4.71× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,625.0 | 6,080.0 | 4.71× faster |
| hstack | 1,024 elements | 1,503.8 | 319.3 | 4.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 733.6 | 155.5 | 4.72× faster |
| take | 3 elements | 664.5 | 140.7 | 4.72× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,527.7 | 322.5 | 4.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,215.6 | 466.4 | 4.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,402.7 | 715.6 | 4.76× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 297.7 | 62.5 | 4.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 445.5 | 93.5 | 4.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 649.9 | 4.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 649.9 | 4.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 446.2 | 93.5 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 298.4 | 62.5 | 4.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,246.0 | 260.3 | 4.79× faster |
| ptp | 1,024 elements | 1,742.5 | 363.8 | 4.79× faster |
| ravel multi index | 1,024 elements | 3,708.0 | 773.0 | 4.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 292.2 | 60.9 | 4.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 550.0 | 4.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,754.5 | 363.9 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,245.7 | 257.8 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Array method: any | 1,024 elements | 1,257.8 | 260.2 | 4.83× faster |
| moveaxis | 16 × 64 | 1,735.5 | 358.7 | 4.84× faster |
| around | 3 elements | 665.0 | 137.2 | 4.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,666.2 | 343.5 | 4.85× faster |
| moveaxis | 1 × 3 | 1,730.8 | 356.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D vector cross product | pre-existing rows | 346.8 | 70.4 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,266.4 | 257.0 | 4.93× faster |
| Output reuse: right shift | 8 × 3, int64 | 445.0 | 90.2 | 4.93× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 160.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,551.3 | 516.7 | 4.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 443.7 | 89.8 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,356.6 | 273.4 | 4.96× faster |
| Array method: sum | 3 elements | 414.4 | 83.4 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,999.9 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,999.9 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 450.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 100.0 | 5.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,405.5 | 679.7 | 5.01× faster |
| argsort | 3 elements, non-monotonic | 788.2 | 157.3 | 5.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,180.0 | 5,000.0 | 5.04× faster |
| inner | 3 elements | 549.0 | 109.0 | 5.04× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,503.2 | 298.2 | 5.04× faster |
| Arguments: fromiter count | 512 Python integers | 7,310.0 | 1,450.0 | 5.04× faster |
| argmax | 3 elements | 698.3 | 138.5 | 5.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,225.0 | 4,990.0 | 5.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,004.7 | 198.4 | 5.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,486.5 | 293.5 | 5.06× faster |
| argmin | 3 elements | 705.7 | 139.3 | 5.07× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,280.0 | 450.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,380.1 | 271.9 | 5.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 435.0 | 5.08× faster |
| broadcast to | 1,024 elements | 1,526.2 | 300.2 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,799.9 | 550.0 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,257.8 | 246.9 | 5.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,580.0 | 310.0 | 5.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,008.2 | 197.7 | 5.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,457.3 | 676.0 | 5.11× faster |
| indices | 32 × 32 | 2,466.7 | 482.2 | 5.12× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 405.3 | 79.0 | 5.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,266.4 | 246.1 | 5.15× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,216.2 | 1,205.8 | 5.16× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,897.0 | 561.7 | 5.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,875.4 | 556.2 | 5.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,446.2 | 665.5 | 5.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,335.0 | 450.0 | 5.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 868.0 | 167.2 | 5.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,810.0 | 4,970.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,678.3 | 514.7 | 5.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,020.0 | 580.0 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,585.0 | 1,070.0 | 5.22× faster |
| broadcast to | 3 elements | 1,571.5 | 301.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 180.0 | 5.22× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 180.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,860.0 | 4,945.0 | 5.23× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,105.2 | 1,166.7 | 5.23× faster |
| sum | 1,024 elements | 1,117.7 | 213.2 | 5.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,354.3 | 1,019.5 | 5.25× faster |
| nonzero | 1,024 elements | 2,978.2 | 566.5 | 5.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 876.2 | 166.4 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,375.0 | 1,019.9 | 5.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,699.9 | 700.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| amax | 1,024 elements | 997.8 | 188.3 | 5.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,670.0 | 5,025.0 | 5.31× faster |
| array | 1,024 elements | 21,011.0 | 3,954.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,599.9 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,712.5 | 2,560.9 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,830.0 | 5,010.0 | 5.36× faster |
| flatnonzero | 1,024 elements | 3,349.0 | 625.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,727.0 | 2,560.9 | 5.36× faster |
| amin | 1,024 elements | 1,006.5 | 187.7 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,867.6 | 2,585.2 | 5.36× faster |
| fromiter | 1,024 elements | 14,141.7 | 2,631.2 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 160.0 | 5.38× faster |
| take | 1,024 elements | 2,481.2 | 461.5 | 5.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,765.0 | 700.0 | 5.38× faster |
| stack | 3 elements | 1,445.9 | 267.8 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,699.9 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 410.0 | 5.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,775.0 | 2,543.8 | 5.42× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,863.0 | 343.2 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,010.0 | 4,975.0 | 5.43× faster |
| zeros like | 1,024 elements | 916.7 | 168.2 | 5.45× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 913.7 | 167.2 | 5.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,047.3 | 557.0 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,195.0 | 4,970.0 | 5.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,146.5 | 575.0 | 5.47× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 916.0 | 167.2 | 5.48× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,619.2 | 295.5 | 5.48× faster |
| argwhere | 1,024 elements | 4,047.7 | 736.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| interp | 1,024 elements | 4,810.5 | 872.7 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,343.8 | 2,593.7 | 5.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,394.5 | 252.0 | 5.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 410.0 | 5.54× faster |
| Output reuse: stack | 8 × 3, float64 | 1,579.0 | 284.8 | 5.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.3 | 1,788.7 | 5.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,010.5 | 2,518.8 | 5.56× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,470.0 | 620.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 249.9 | 5.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,191.8 | 569.5 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,354.7 | 2,560.5 | 5.61× faster |
| split | 1,024 elements | 4,417.2 | 787.8 | 5.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,360.9 | 2,559.8 | 5.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,367.2 | 2,559.8 | 5.61× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,685.0 | 300.0 | 5.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| unique: return index | 512 elements | 13,340.0 | 2,370.0 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 140.0 | 5.64× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 140.0 | 5.64× faster |
| Output reuse: var | 512 × 3, float64 | 13,394.2 | 2,370.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,232.8 | 2,518.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| expand dims | 3 elements | 1,064.7 | 187.5 | 5.68× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,483.5 | 787.0 | 5.70× faster |
| array split | 1,024 elements | 4,033.3 | 707.2 | 5.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,617.6 | 2,561.3 | 5.71× faster |
| Output reuse: amax | 8 × 3, float64 | 1,267.2 | 221.8 | 5.71× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,515.0 | 440.0 | 5.72× faster |
| expand dims | 1,024 elements | 1,070.5 | 187.2 | 5.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 900.0 | 5.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,353.9 | 585.9 | 5.72× faster |
| Output reuse: stack | 512 × 3, float64 | 4,423.7 | 770.0 | 5.75× faster |
| fabs | 1,024 elements | 1,581.5 | 274.8 | 5.76× faster |
| dot | 3 elements | 411.3 | 71.4 | 5.76× faster |
| Output reuse: std | 512 × 3, float64 | 13,958.3 | 2,419.2 | 5.77× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,905.0 | 330.0 | 5.77× faster |
| 3D vector dot product | pre-existing rows | 412.2 | 71.4 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,255.3 | 217.0 | 5.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,948.4 | 1,027.3 | 5.79× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 497,028.0 | 85,828.2 | 5.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 899.2 | 155.1 | 5.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 320.0 | 5.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,639.5 | 2,515.6 | 5.82× faster |
| meshgrid | two 3-element vectors | 6,493.5 | 1,114.0 | 5.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 909.8 | 155.5 | 5.85× faster |
| 2D vector dot product | pre-existing rows | 412.1 | 70.2 | 5.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,880.0 | 320.0 | 5.88× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,457.0 | 588.2 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.5 | 185.8 | 5.90× faster |
| split | 3 elements | 3,890.0 | 659.5 | 5.90× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,515.0 | 16,685.7 | 5.90× faster |
| round | 3 elements | 626.5 | 105.4 | 5.94× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 456.2 | 76.6 | 5.96× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 456.2 | 76.6 | 5.96× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 456.3 | 76.6 | 5.96× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 457.0 | 76.6 | 5.97× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 457.0 | 76.6 | 5.97× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 310.0 | 5.97× faster |
| Array method: mean | 3 elements | 1,436.3 | 240.5 | 5.97× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 457.8 | 76.6 | 5.98× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,926.3 | 488.5 | 5.99× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,484.5 | 414.2 | 6.00× faster |
| in-place bitwise or | 3 elements | 599.9 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 599.9 | 100.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,099.9 | 849.9 | 6.00× faster |
| searchsorted | 1,024 elements | 9,538.7 | 1,587.0 | 6.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,390.0 | 560.0 | 6.05× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,950.2 | 1,639.2 | 6.07× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,684.3 | 2,412.0 | 6.09× faster |
| nansum | 1,024 elements, finite/NaN | 4,560.3 | 749.0 | 6.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,041.8 | 171.1 | 6.09× faster |
| argmin | 1,024 elements | 1,223.3 | 200.7 | 6.10× faster |
| random.randint | 1,024 elements | 8,038.5 | 1,318.5 | 6.10× faster |
| cumsum | 3 elements | 870.5 | 142.5 | 6.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,241.0 | 203.1 | 6.11× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,945.0 | 2,280.0 | 6.12× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,406.0 | 3,007.7 | 6.12× faster |
| array split | 3 elements | 3,596.8 | 587.7 | 6.12× faster |
| Arguments: var correction | 512 × 3, float64 | 13,870.0 | 2,265.0 | 6.12× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,795.0 | 2,245.0 | 6.14× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,754.5 | 284.5 | 6.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 380.0 | 6.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,435.0 | 2,320.0 | 6.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,478.9 | 558.6 | 6.23× faster |
| Arguments: std correction | 512 × 3, float64 | 14,450.0 | 2,320.0 | 6.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,490.0 | 2,320.0 | 6.25× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,789.5 | 286.0 | 6.26× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,245.7 | 7,070.7 | 6.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 463.5 | 73.5 | 6.31× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 462.3 | 73.2 | 6.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| bincount | 1,024 elements | 1,578.2 | 249.0 | 6.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,215.2 | 507.0 | 6.34× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,355.0 | 370.0 | 6.36× faster |
| radians | 1,024 elements | 1,267.8 | 198.3 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,199.9 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,790.9 | 1,998.2 | 6.40× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 170.0 | 6.41× faster |
| deg2rad | 1,024 elements | 1,270.8 | 197.8 | 6.42× faster |
| ones like | 3 elements | 825.7 | 127.3 | 6.49× faster |
| isneginf | 1,024 elements | 1,373.0 | 211.3 | 6.50× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,143.3 | 24,909.3 | 6.51× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 7,890.0 | 1,210.0 | 6.52× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 367.2 | 56.3 | 6.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 410.0 | 6.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,299.9 | 500.0 | 6.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 373.4 | 56.3 | 6.63× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 560.0 | 6.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| Arguments: interp period | 8 elements | 6,084.7 | 903.0 | 6.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 381.2 | 56.3 | 6.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.2 | 473.0 | 6.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,295.0 | 1,220.0 | 6.80× faster |
| Output reuse: radians | 512 × 3, float64 | 1,617.5 | 237.2 | 6.82× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,349.0 | 7,226.3 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,155.3 | 168.5 | 6.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,855.0 | 2,310.0 | 6.86× faster |
| diagflat | 32 elements | 2,804.8 | 407.5 | 6.88× faster |
| outer | 3 elements | 1,228.8 | 178.5 | 6.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,490.0 | 1,230.0 | 6.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,615.6 | 523.8 | 6.90× faster |
| ones | 3 elements | 590.6 | 85.0 | 6.95× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,531.5 | 219.5 | 6.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,199.9 | 600.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,931.8 | 1,984.7 | 7.02× faster |
| Output reuse: round | 8 × 3, float64 | 592.0 | 84.3 | 7.02× faster |
| any | 3 elements | 1,207.5 | 170.7 | 7.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,358.0 | 191.3 | 7.10× faster |
| clip | 3 elements | 1,223.1 | 171.8 | 7.12× faster |
| Output reuse: logical and | 8 × 3, float64 | 908.5 | 127.5 | 7.13× faster |
| random.uniform | 3 elements | 1,229.8 | 172.3 | 7.14× faster |
| mean | 1,024 elements | 1,899.7 | 265.5 | 7.16× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,244.7 | 173.7 | 7.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 567.5 | 78.8 | 7.20× faster |
| tile | 1,024 elements | 2,275.3 | 314.5 | 7.23× faster |
| Output reuse: sum | 8 × 3, float64 | 1,181.5 | 162.8 | 7.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,605.5 | 358.6 | 7.27× faster |
| 3D vector squared length | pre-existing rows | 450.5 | 61.9 | 7.28× faster |
| isneginf | 3 elements | 948.5 | 130.0 | 7.30× faster |
| squared length | 3 elements | 454.2 | 62.0 | 7.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,574.2 | 487.5 | 7.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 390.0 | 7.33× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,929.0 | 261.5 | 7.38× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,733.8 | 4,023.7 | 7.39× faster |
| unique: return index | 8 elements | 2,885.0 | 390.0 | 7.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| hstack | 3 elements | 1,027.9 | 138.7 | 7.41× faster |
| 2D vector squared length | pre-existing rows | 449.2 | 60.6 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,199.9 | 700.0 | 7.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,250.0 | 300.0 | 7.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 700.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,148.3 | 153.0 | 7.51× faster |
| interp.periodic | 3 elements | 5,954.5 | 792.5 | 7.51× faster |
| cumprod | 3 elements | 833.8 | 110.3 | 7.56× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,515.0 | 2,840.0 | 7.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,799.9 | 500.0 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 249.9 | 7.60× faster |
| prod | 3 elements | 930.5 | 122.0 | 7.63× faster |
| ptp | 3 elements | 1,487.0 | 193.0 | 7.70× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,116.3 | 144.5 | 7.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 927.3 | 118.5 | 7.83× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,340.3 | 171.2 | 7.83× faster |
| Arguments: index memoryview | 8 × 3, float64 | 964.7 | 122.5 | 7.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,245.0 | 158.0 | 7.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,132.0 | 143.5 | 7.89× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,319.2 | 166.5 | 7.92× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 140.0 | 7.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,199.9 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| var | 1,024 elements | 5,873.5 | 734.0 | 8.00× faster |
| zeros like | 3 elements | 737.6 | 92.0 | 8.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,126.3 | 140.0 | 8.04× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 1,500.0 | 8.07× faster |
| linspace: dtype=int64 | 8 samples | 3,395.0 | 420.0 | 8.08× faster |
| Output reuse: logical xor | 8 × 3, float64 | 893.7 | 110.5 | 8.09× faster |
| indices | 2 × 2 | 1,657.2 | 204.8 | 8.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 907.5 | 112.0 | 8.10× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,713.3 | 1,322.0 | 8.10× faster |
| std | 1,024 elements | 6,278.0 | 772.0 | 8.13× faster |
| Arguments: unique options | 512 elements | 20,810.0 | 2,550.0 | 8.16× faster |
| diagflat | 3 elements | 2,529.8 | 309.3 | 8.18× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,705.0 | 330.0 | 8.20× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 330.0 | 8.21× faster |
| linspace: dtype=float64 | 8 samples | 2,960.0 | 360.0 | 8.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 332,749.5 | 40,262.8 | 8.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 1,500.0 | 8.27× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,060.0 | 370.0 | 8.27× faster |
| Array method: all | 3 elements | 678.0 | 81.9 | 8.28× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,341.2 | 282.3 | 8.29× faster |
| isposinf | 1,024 elements | 1,727.5 | 207.8 | 8.31× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,285.8 | 272.3 | 8.39× faster |
| Output reuse: all | 8 × 3, float64 | 1,176.5 | 139.2 | 8.45× faster |
| Output reuse: any | 8 × 3, float64 | 1,189.7 | 140.5 | 8.47× faster |
| amax | 3 elements | 876.4 | 102.7 | 8.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,375.0 | 160.0 | 8.59× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 150.0 | 8.60× faster |
| amin | 3 elements | 879.0 | 102.2 | 8.60× faster |
| Output reuse: take | 8 × 3, float64 | 1,033.8 | 119.5 | 8.65× faster |
| sum | 128 values, packed bool | 1,295.5 | 149.2 | 8.68× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,790.0 | 550.0 | 8.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,688.3 | 191.3 | 8.83× faster |
| isposinf | 3 elements | 1,157.0 | 129.0 | 8.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,575.0 | 1,510.0 | 8.99× faster |
| linspace: dtype=bool | 8 samples | 3,160.0 | 350.0 | 9.03× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,606.8 | 177.0 | 9.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.1 | 800.0 | 9.13× faster |
| squared length | 16,384 values, stepped bool | 5,085.0 | 555.7 | 9.15× faster |
| Output reuse: take | 512 × 3, float64 | 3,452.0 | 374.0 | 9.23× faster |
| sum | 3 elements | 899.8 | 97.1 | 9.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 749.9 | 9.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,728.5 | 185.2 | 9.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,734.8 | 185.2 | 9.37× faster |
| roll | 1,024 elements | 3,993.0 | 425.8 | 9.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,125.0 | 118.7 | 9.48× faster |
| 3D vector squared distance | pre-existing rows | 711.1 | 75.0 | 9.48× faster |
| linspace: retstep=True | 8 samples | 2,770.0 | 290.0 | 9.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| any | 1,024 elements | 1,675.3 | 175.0 | 9.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,799.9 | 500.0 | 9.60× faster |
| squared distance | 3 elements | 725.0 | 75.1 | 9.65× faster |
| linspace | 1,024 elements | 3,398.6 | 351.8 | 9.66× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,146.2 | 118.0 | 9.71× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,322.3 | 136.0 | 9.72× faster |
| Output reuse: any | 512 × 3, float64 | 4,295.3 | 441.7 | 9.72× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,747.3 | 179.2 | 9.75× faster |
| Output reuse: clip | 8 × 3, float64 | 1,266.8 | 129.0 | 9.82× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 260.0 | 9.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,899.9 | 700.0 | 9.86× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,390.0 | 240.0 | 9.96× faster |
| 2D vector squared distance | pre-existing rows | 721.2 | 72.0 | 10.02× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,365.0 | 235.0 | 10.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,079.0 | 204.7 | 10.16× faster |
| linalg.norm | 3 elements | 816.9 | 80.4 | 10.16× faster |
| 3D vector length (norm) | pre-existing rows | 817.1 | 80.4 | 10.16× faster |
| 3D vector distance | pre-existing rows | 1,139.7 | 111.9 | 10.18× faster |
| distance | 3 elements | 1,145.3 | 111.9 | 10.24× faster |
| 2D vector distance | pre-existing rows | 1,142.8 | 111.3 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,410.0 | 330.0 | 10.33× faster |
| random.randint | 3 elements | 2,398.5 | 231.8 | 10.35× faster |
| all | 3 elements | 1,100.9 | 106.2 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,299.9 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.1 | 700.0 | 10.43× faster |
| Output reuse: all | 512 × 3, float64 | 4,586.8 | 439.0 | 10.45× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,748.0 | 167.0 | 10.47× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,724.2 | 163.3 | 10.56× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,751.0 | 164.5 | 10.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,747.5 | 163.7 | 10.68× faster |
| 2D vector length (norm) | pre-existing rows | 840.0 | 78.6 | 10.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,160.0 | 760.0 | 10.74× faster |
| determinant | 3 × 3 | 1,477.8 | 137.1 | 10.78× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,824.7 | 169.2 | 10.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,825.0 | 1,180.0 | 10.87× faster |
| linalg.det | 3 × 3 | 1,495.7 | 137.0 | 10.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| mean | 3 elements | 1,657.3 | 149.2 | 11.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 872.0 | 78.5 | 11.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,540.0 | 1,120.0 | 11.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,600.0 | 1,115.0 | 11.30× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,580.8 | 1,100.5 | 11.43× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,579.0 | 136.5 | 11.57× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,082.3 | 436.2 | 11.65× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,050.0 | 1,120.0 | 11.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,499.9 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,340.6 | 198.4 | 11.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,340.2 | 197.7 | 11.84× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 140.0 | 11.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,955.1 | 164.8 | 11.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,599.9 | 300.0 | 12.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,425.7 | 943.0 | 12.12× faster |
| tile | 3 elements | 1,759.0 | 143.5 | 12.26× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,400.5 | 113.7 | 12.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,015.2 | 163.3 | 12.34× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,876.7 | 227.7 | 12.63× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,116.2 | 167.5 | 12.63× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 107,113.5 | 8,403.7 | 12.75× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,740.0 | 2,090.0 | 12.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,755.0 | 2,090.0 | 12.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,050.0 | 160.0 | 12.81× faster |
| argwhere | 3 elements | 1,406.5 | 109.2 | 12.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,206.2 | 171.1 | 12.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,280.5 | 174.4 | 13.08× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 206,784.0 | 15,699.3 | 13.17× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,150.0 | 2,050.0 | 13.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,876.8 | 141.5 | 13.26× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,960.0 | 900.0 | 13.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,180.0 | 2,040.0 | 13.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 200.0 | 13.50× faster |
| unique: return counts | 8 elements | 4,905.0 | 360.0 | 13.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| Output reuse: mean | 8 × 3, float64 | 2,254.5 | 164.3 | 13.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.1 | 500.0 | 13.80× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,086.8 | 78.0 | 13.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,999.9 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| nanmin | 3 elements, finite/NaN | 1,754.7 | 123.0 | 14.27× faster |
| nanmax | 3 elements, finite/NaN | 1,745.2 | 122.0 | 14.30× faster |
| normalize | 3 elements | 1,289.7 | 90.0 | 14.33× faster |
| roll | 3 elements | 3,710.3 | 255.5 | 14.52× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,760.0 | 600.0 | 14.60× faster |
| 3D vector normalization | pre-existing rows | 1,325.1 | 90.1 | 14.71× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 54,761.5 | 3,713.2 | 14.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,899.9 | 400.0 | 14.75× faster |
| 2D vector normalization | pre-existing rows | 1,319.6 | 88.8 | 14.86× faster |
| random.seed | seed value | 1,437.5 | 96.7 | 14.87× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,949.9 | 400.0 | 14.87× faster |
| Output reuse: var | 8 × 3, float64 | 5,432.2 | 363.3 | 14.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 1,960.0 | 15.12× faster |
| linspace | 3 elements | 2,662.8 | 173.3 | 15.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,065.0 | 1,600.0 | 15.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,860.0 | 1,580.0 | 15.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 400.0 | 15.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,325.0 | 1,910.0 | 15.88× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,376.0 | 463.3 | 15.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,595.3 | 162.5 | 15.97× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 400.0 | 16.00× faster |
| Array protocol: contains | 3 int64 elements | 974.0 | 60.5 | 16.10× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,685.0 | 166.0 | 16.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 400.0 | 16.25× faster |
| Output reuse: std | 8 × 3, float64 | 5,740.0 | 351.8 | 16.32× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,635.0 | 1,540.0 | 16.65× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,805.0 | 1,530.0 | 16.87× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,455.0 | 440.0 | 16.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,330.0 | 1,960.0 | 17.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,695.0 | 1,910.0 | 17.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,299.9 | 350.0 | 18.00× faster |
| Arguments: unique equal nan | 8 elements | 4,724.2 | 260.0 | 18.17× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,905.5 | 210.5 | 18.55× faster |
| nansum | 3 elements, finite/NaN | 2,334.0 | 124.0 | 18.82× faster |
| Arguments: unique options | 8 elements | 8,417.3 | 443.2 | 18.99× faster |
| Arguments: var correction | 8 × 3, float64 | 5,583.3 | 285.5 | 19.56× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,881.0 | 198.3 | 19.57× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,647.0 | 285.5 | 19.78× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,493.5 | 120.0 | 20.78× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,070.7 | 798.5 | 22.63× faster |
| sum | 16,384 values, packed bool | 6,199.5 | 272.5 | 22.75× faster |
| unique: return counts | 512 elements | 7,395.0 | 325.0 | 22.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,587.5 | 241.2 | 23.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,977.2 | 255.5 | 23.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,914.2 | 250.0 | 23.66× faster |
| Arguments: std correction | 8 × 3, float64 | 5,939.0 | 247.5 | 24.00× faster |
| unique | 3 elements | 4,100.0 | 164.2 | 24.97× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,546.8 | 444.7 | 25.97× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 25,467.0 | 926.8 | 27.48× faster |
| unique | 1,024 elements | 12,543.0 | 407.0 | 30.82× faster |
| std | 3 elements | 5,346.2 | 161.0 | 33.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,566.2 | 528.5 | 33.24× faster |
| isclose | 3 elements | 8,473.0 | 254.2 | 33.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,590.0 | 5,320.0 | 35.07× faster |
| unique: axis=0, return counts | 512 × 2 | 136,460.0 | 3,640.0 | 37.49× faster |
| unique: axis=0, return counts | 8 × 2 | 16,415.0 | 430.0 | 38.17× faster |
| unique: axis=0, return index | 8 × 2 | 14,535.0 | 380.0 | 38.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,075.0 | 3,990.0 | 38.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,145.0 | 510.0 | 39.50× faster |
| var | 3 elements | 5,105.5 | 127.5 | 40.04× faster |
| unique: axis=0, return index | 512 × 2 | 145,665.0 | 3,605.0 | 40.41× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 67,200.0 | 1,492.0 | 45.04× faster |
| allclose | 3 elements | 9,593.2 | 187.3 | 51.22× faster |
| 3D vector cross product | pre-existing rows | 10,159.0 | 95.7 | 106.15× faster |
| cross | 3 elements | 10,234.0 | 95.6 | 107.05× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,551.8 | 194.8 | 110.64× faster |
| Array protocol: repr | 3 int64 elements | 11,479.5 | 86.5 | 132.71× faster |
| coplanar | 4 points | 12,852.8 | 66.7 | 192.70× faster |
| coplanar | 1,024 points | 798,961.0 | 994.8 | 803.14× faster |
| get vector math | Python setting | — | 54.7 | — |
| set vector math | Python setting | — | 52.7 | — |
| vector math | Python setting | — | 831.7 | — |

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
