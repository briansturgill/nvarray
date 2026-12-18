# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-17 20:46 Mountain Standard Time on **fluffy**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2265/2291**
Output reuse at or above 2.0× NumPy: **179/272**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,400.0 | 38,500.0 | 4.10× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,380.2 | 11,279.8 | 2.10× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,416.0 | 10,228.2 | 1.89× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, reversed | 800.0 | 1,400.0 | 1.75× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,619.3 | 9,801.7 | 1.74× slower |
| isclose **NumPy wins** | 128 × 128, strided int64, broadcast column | 53,340.8 | 86,257.2 | 1.62× slower |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,213.3 | 13,424.8 | 1.20× slower |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,158.7 | 5,615.8 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 88.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 88.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 87.0 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,787.5 | 7,077.0 | 1.04× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,816.0 | 10,134.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.3 | 87.0 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 4,968.7 | 5,108.2 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,070.5 | 7,229.5 | 1.02× slower |
| Array method: tolist **NumPy wins** | 3 elements | 97.6 | 99.7 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 6,836.1 | 6,979.3 | 1.02× slower |
| arcsin **NumPy wins** | 1,024 elements | 4,337.8 | 4,378.5 | 1.01× slower |
| arccos **NumPy wins** | 1,024 elements | 4,263.1 | 4,273.8 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,112.0 | 7,126.5 | 1.00× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,842.6 | 14,860.8 | 1.00× slower |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 3 elements | 79.9 | 79.8 | 1.00× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,184.0 | 3,170.7 | 1.00× faster |
| sinh | 1,024 elements | 4,947.2 | 4,921.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 6,700.1 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,028.7 | 6,963.0 | 1.01× faster |
| pow | 1,024 elements | 7,043.8 | 6,977.4 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,148.5 | 6,088.8 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,476.7 | 4,430.7 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,157.8 | 10,039.8 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 51.7 | 50.9 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,379.0 | 4,306.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,150.0 | 7,999.9 | 1.02× faster |
| log1p | 1,024 elements | 4,885.0 | 4,794.8 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 51.9 | 50.9 | 1.02× faster |
| arctan2 | 1,024 elements | 8,663.4 | 8,495.3 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,000.1 | 8,800.1 | 1.02× faster |
| log2 | 1,024 elements | 3,307.3 | 3,224.5 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 195.6 | 190.5 | 1.03× faster |
| log | 1,024 elements | 3,331.5 | 3,236.8 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,799.9 | 6,599.9 | 1.03× faster |
| arctan | 1,024 elements | 3,633.5 | 3,526.3 | 1.03× faster |
| expm1 | 1,024 elements | 2,972.7 | 2,879.5 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,156.8 | 4,020.0 | 1.03× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,563.7 | 4,409.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,500.5 | 5,308.0 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,511.5 | 11,095.7 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,519.7 | 4,348.5 | 1.04× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,249.5 | 2,164.2 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,150.0 | 1.04× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,621.7 | 4,434.3 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,100.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 9,000.0 | 1.04× faster |
| sin | 1,024 elements | 4,141.5 | 3,959.8 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 8,000.1 | 1.06× faster |
| sin out | 512 elements | 2,870.0 | 2,700.0 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,100.0 | 1.06× faster |
| exp | 1,024 elements | 2,500.0 | 2,348.2 | 1.06× faster |
| cos | 1,024 elements | 2,991.1 | 2,794.5 | 1.07× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 650.0 | 1.08× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 742.0 | 689.0 | 1.08× faster |
| tan | 1,024 elements | 3,785.8 | 3,506.6 | 1.08× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 549.9 | 1.09× faster |
| Array method: tolist | 1,024 elements | 11,582.5 | 10,555.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 93.5 | 85.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 110.0 | 99.5 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: reshape | 1,024 elements | 143.3 | 128.7 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 93.7 | 84.0 | 1.12× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 452.5 | 403.3 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,591.5 | 50,165.2 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 51,964.0 | 45,941.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 154.5 | 136.3 | 1.13× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,461.2 | 1,275.0 | 1.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,599.9 | 7,450.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 216.7 | 186.4 | 1.16× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 7,550.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: transpose | 3 elements | 174.0 | 146.5 | 1.19× faster |
| Arguments: astype copy | 8 × 3, float64 | 103.5 | 86.5 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 176.8 | 147.2 | 1.20× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 388.3 | 321.3 | 1.21× faster |
| Array method: reshape | 3 elements | 137.3 | 113.6 | 1.21× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,783.7 | 4,740.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.1 | 7,250.0 | 1.23× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 384.5 | 309.0 | 1.24× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 355.3 | 284.7 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,549.3 | 1,236.4 | 1.25× faster |
| Array method: ravel | 3 elements | 95.5 | 76.2 | 1.25× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 383.0 | 305.5 | 1.25× faster |
| Array method: ravel | 1,024 elements | 96.1 | 76.3 | 1.26× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,840.2 | 4,633.2 | 1.26× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,163.5 | 4,076.3 | 1.27× faster |
| float64 | scalar 3 | 108.2 | 85.0 | 1.27× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,624.3 | 6,767.0 | 1.27× faster |
| float64 | scalar 1,024 | 109.0 | 85.5 | 1.27× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 306.3 | 238.5 | 1.28× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 855.0 | 662.7 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.1 | 1.29× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 308.5 | 238.8 | 1.29× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 858.5 | 662.5 | 1.30× faster |
| negative | 1,024 elements | 418.4 | 322.7 | 1.30× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,824.3 | 2,171.6 | 1.30× faster |
| isclose | 128 × 128, strided float64, broadcast column | 54,128.5 | 41,566.5 | 1.30× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,989.7 | 19,952.8 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 729.2 | 557.5 | 1.31× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,974.7 | 4,567.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 48,363.2 | 36,744.3 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 54,248.5 | 40,996.2 | 1.32× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 300.2 | 226.5 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,600.1 | 7,200.0 | 1.33× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 280.0 | 209.0 | 1.34× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,022.9 | 6,714.8 | 1.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,200.1 | 1.35× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 327.5 | 242.3 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,485.7 | 1,095.0 | 1.36× faster |
| allclose | 128 × 128, strided float64, broadcast column | 55,355.3 | 40,741.7 | 1.36× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,136.3 | 3,763.0 | 1.36× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,957.3 | 19,677.2 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,779.7 | 4,217.3 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 549.9 | 400.0 | 1.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 211,733.8 | 152,341.2 | 1.39× faster |
| zeros | 1,024 elements | 245.8 | 176.8 | 1.39× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 264.0 | 189.3 | 1.39× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,013.3 | 4,307.7 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 699.9 | 500.0 | 1.40× faster |
| zeros | 3 elements | 120.6 | 85.7 | 1.41× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 259.0 | 184.0 | 1.41× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.8 | 206.5 | 1.41× faster |
| squared length | 128 values, packed bool | 198.3 | 139.7 | 1.42× faster |
| integer add | 1,024 elements, int64 | 488.5 | 342.5 | 1.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 8,199.9 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 274.8 | 192.3 | 1.43× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 9,207.0 | 6,430.2 | 1.43× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.5 | 228.0 | 1.43× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 242.0 | 168.5 | 1.44× faster |
| nvarray | 3 elements | 118.7 | 82.0 | 1.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,200.0 | 8,299.9 | 1.47× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 8,400.0 | 1.48× faster |
| interp.periodic | 1,024 elements | 25,455.2 | 17,196.2 | 1.48× faster |
| nvarray | 1,024 elements | 232.0 | 156.7 | 1.48× faster |
| iterable | 1,024 elements | 119.0 | 80.0 | 1.49× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 347.3 | 233.3 | 1.49× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,049.9 | 700.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,051.0 | 3,343.3 | 1.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,999.9 | 1.51× faster |
| iterable | 3 elements | 116.5 | 76.5 | 1.52× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,870.6 | 3,847.2 | 1.53× faster |
| empty | 1,024 elements | 141.4 | 92.5 | 1.53× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.5 | 190.5 | 1.54× faster |
| empty | 3 elements | 125.9 | 81.2 | 1.55× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,920.3 | 7,038.5 | 1.55× faster |
| integer operator.add | 1,024 elements, int64 | 483.5 | 307.8 | 1.57× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,853.8 | 11,316.8 | 1.58× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,104.7 | 1,330.1 | 1.58× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,974.0 | 10,670.0 | 1.59× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 270.3 | 169.8 | 1.59× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,648.2 | 5,428.4 | 1.59× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 340.2 | 213.5 | 1.59× faster |
| sqrt | 1,024 elements | 629.5 | 394.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| integer floor divide | 3 elements, int64 | 249.6 | 155.4 | 1.61× faster |
| frombuffer.writable | 1,024 elements | 166.0 | 103.0 | 1.61× faster |
| abs | 1,024 elements | 428.8 | 265.8 | 1.61× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 4,061.6 | 2,508.1 | 1.62× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,836.5 | 1,129.3 | 1.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,944.1 | 1,194.5 | 1.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,935.9 | 1,182.0 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,934.8 | 1,180.1 | 1.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,943.7 | 1,181.3 | 1.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,944.9 | 1,181.3 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| absolute | 1,024 elements | 439.0 | 266.4 | 1.65× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 280.0 | 169.8 | 1.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,900.0 | 1.65× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,541.2 | 5,155.9 | 1.66× faster |
| ones | 1,024 elements | 726.5 | 438.0 | 1.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,986.7 | 1,196.9 | 1.66× faster |
| arcsinh | 3 elements | 297.0 | 178.8 | 1.66× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 392.5 | 236.0 | 1.66× faster |
| frombuffer | 1,024 elements | 164.0 | 98.5 | 1.66× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,586.1 | 5,152.3 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 334.2 | 200.5 | 1.67× faster |
| frombuffer.writable | 3 elements | 170.8 | 102.3 | 1.67× faster |
| frombuffer | 3 elements | 164.8 | 98.5 | 1.67× faster |
| sinh | 3 elements | 280.5 | 167.3 | 1.68× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 501.7 | 298.3 | 1.68× faster |
| arctan | 3 elements | 273.2 | 162.0 | 1.69× faster |
| integer mod | 3 elements, int64 | 257.7 | 152.5 | 1.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,150.0 | 1.69× faster |
| arcsin | 3 elements | 275.8 | 162.5 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.2 | 1,374.2 | 1.70× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,497.5 | 4,999.9 | 1.70× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 849.9 | 500.0 | 1.70× faster |
| integer maximum | 1,024 elements, int64 | 512.0 | 301.2 | 1.70× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 834.3 | 490.0 | 1.70× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 4,163.9 | 2,443.1 | 1.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,075.4 | 1,215.6 | 1.71× faster |
| log1p | 3 elements | 292.0 | 171.0 | 1.71× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 306.0 | 179.0 | 1.71× faster |
| integer remainder | 3 elements, int64 | 260.2 | 152.0 | 1.71× faster |
| expm1 | 3 elements | 272.8 | 159.3 | 1.71× faster |
| sqrt out | 512 elements | 480.0 | 280.0 | 1.71× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 248.0 | 144.5 | 1.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,700.1 | 1.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,800.0 | 9,150.0 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 519.8 | 300.8 | 1.73× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 8,199.9 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 398.5 | 230.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 985.9 | 568.7 | 1.73× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 870.0 | 1.74× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,332.2 | 3,071.3 | 1.74× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,799.5 | 2,184.8 | 1.74× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,401.8 | 3,099.8 | 1.74× faster |
| arctan2 | 3 elements | 272.9 | 156.6 | 1.74× faster |
| size | 1,024 elements | 181.7 | 104.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 657.4 | 376.2 | 1.75× faster |
| exp | 3 elements | 282.3 | 161.5 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,284.7 | 734.3 | 1.75× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 357.3 | 204.2 | 1.75× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 377.3 | 215.0 | 1.75× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 343.5 | 195.5 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 708.6 | 403.1 | 1.76× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,222.5 | 5,245.3 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.8 | 398.4 | 1.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 675.0 | 383.6 | 1.76× faster |
| Array method: astype | 3 elements | 201.0 | 114.0 | 1.76× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,256.3 | 5,239.2 | 1.77× faster |
| log10 | 3 elements | 290.7 | 164.5 | 1.77× faster |
| 2D vector component-wise division | pre-existing rows | 255.1 | 144.3 | 1.77× faster |
| Column-major output: add | 16 × 8, float64, transposed | 360.2 | 203.5 | 1.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 696.1 | 393.0 | 1.77× faster |
| log2 | 3 elements | 284.2 | 160.3 | 1.77× faster |
| Column-major output: square | 16 × 8, float64, transposed | 342.7 | 192.2 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| size | 3 elements | 183.0 | 102.5 | 1.79× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,837.2 | 4,945.4 | 1.79× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,738.4 | 3,211.2 | 1.79× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 775.4 | 433.6 | 1.79× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,684.3 | 4,851.7 | 1.79× faster |
| subtract | 1,024 elements | 487.2 | 272.1 | 1.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 730.9 | 408.2 | 1.79× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.0 | 163.0 | 1.79× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 629.0 | 351.0 | 1.79× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 415.5 | 231.8 | 1.79× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 727.5 | 405.5 | 1.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 685.9 | 382.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,090.6 | 1,163.7 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 321.5 | 178.2 | 1.80× faster |
| log | 3 elements | 284.5 | 157.5 | 1.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,092.6 | 1,157.0 | 1.81× faster |
| multiply | 1,024 elements | 494.7 | 273.1 | 1.81× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,034.5 | 4,985.1 | 1.81× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,500.0 | 8,000.1 | 1.81× faster |
| Arguments: empty like shape | 8 × 3, float64 | 272.0 | 150.0 | 1.81× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,368.0 | 753.5 | 1.82× faster |
| square | 3 elements | 281.8 | 155.0 | 1.82× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,656.0 | 2,005.0 | 1.82× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,136.0 | 1,719.0 | 1.82× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,798.0 | 3,178.0 | 1.82× faster |
| copysign | 1,024 elements | 726.8 | 398.3 | 1.82× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 519.5 | 284.2 | 1.83× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.7 | 162.5 | 1.83× faster |
| Array method: prod | 1,024 elements | 1,693.7 | 924.5 | 1.83× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,260.8 | 1,233.9 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 775.8 | 423.4 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 309.0 | 168.5 | 1.83× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,828.8 | 3,163.5 | 1.84× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 264.5 | 143.5 | 1.84× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,148.2 | 2,247.4 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 779.3 | 421.9 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,153.5 | 1,165.2 | 1.85× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.7 | 161.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,002.3 | 1,079.7 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 782.8 | 421.9 | 1.86× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 318.0 | 171.3 | 1.86× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 396.8 | 213.7 | 1.86× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,450.0 | 1.86× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 711.8 | 382.0 | 1.86× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,325.5 | 2,852.1 | 1.87× faster |
| isnan | 1,024 elements | 442.7 | 236.8 | 1.87× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,487.0 | 794.7 | 1.87× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 4,228.6 | 2,259.3 | 1.87× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 317.5 | 169.5 | 1.87× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 276.3 | 147.5 | 1.87× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,405.8 | 2,884.8 | 1.87× faster |
| empty like | 3 elements | 223.0 | 119.0 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 201.5 | 107.5 | 1.87× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 337.0 | 179.7 | 1.88× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,340.0 | 4,979.5 | 1.88× faster |
| full | 1,024 elements | 722.0 | 384.8 | 1.88× faster |
| add | 1,024 elements | 512.3 | 273.0 | 1.88× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,205.5 | 8,082.7 | 1.88× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,773.6 | 4,661.8 | 1.88× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 311,979.5 | 165,629.8 | 1.88× faster |
| logical and | 3 elements | 253.0 | 134.0 | 1.89× faster |
| minimum | 1,024 elements | 490.1 | 259.4 | 1.89× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 720.5 | 381.2 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,096.1 | 1,108.6 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 841.4 | 444.5 | 1.89× faster |
| isinf | 1,024 elements | 445.0 | 235.0 | 1.89× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 724.5 | 382.5 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 762.1 | 402.3 | 1.89× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,248.3 | 5,937.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 988.2 | 521.2 | 1.90× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 387.8 | 204.5 | 1.90× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 721.5 | 380.2 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 960.5 | 505.5 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,687.1 | 4,568.5 | 1.90× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 724.5 | 381.0 | 1.90× faster |
| nanmin | 1,024 elements, finite/NaN | 1,805.0 | 949.0 | 1.90× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,472.8 | 4,449.2 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 756.3 | 396.9 | 1.91× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 930.7 | 488.2 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,350.0 | 1.91× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 906.7 | 475.0 | 1.91× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 396.3 | 206.8 | 1.92× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,708.7 | 4,543.8 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,089.2 | 2,133.0 | 1.92× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 397.3 | 207.0 | 1.92× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 356.0 | 185.2 | 1.92× faster |
| hypot | 3 elements | 250.7 | 130.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| Array method: flatten | 1,024 elements | 345.3 | 179.3 | 1.93× faster |
| Array method: flatten | 3 elements | 166.6 | 86.3 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 831.2 | 430.1 | 1.93× faster |
| true divide | 1,024 elements | 489.4 | 253.2 | 1.93× faster |
| operator.divmod | 3 elements | 571.9 | 295.8 | 1.93× faster |
| divmod | 1,024 elements | 7,927.7 | 4,084.7 | 1.94× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,995.7 | 3,088.7 | 1.94× faster |
| sin | 3 elements | 237.6 | 122.2 | 1.94× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,994.9 | 3,081.2 | 1.95× faster |
| Array method: copy | 3 elements | 169.5 | 87.1 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,925.4 | 989.1 | 1.95× faster |
| nanmax | 1,024 elements, finite/NaN | 1,785.8 | 917.0 | 1.95× faster |
| cos | 3 elements | 232.2 | 119.2 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 771.1 | 395.3 | 1.95× faster |
| square | 1,024 elements | 475.2 | 243.5 | 1.95× faster |
| integer operator.power | 3 elements, int64 | 274.4 | 140.5 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 728.1 | 372.7 | 1.95× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 10,800.0 | 1.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,219.9 | 1,134.8 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 669.9 | 341.8 | 1.96× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,302.0 | 4,740.3 | 1.96× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,194.8 | 3,156.2 | 1.96× faster |
| Column-major output: add | 16 × 8, int64, transposed | 382.8 | 195.0 | 1.96× faster |
| isscalar | 3 elements | 447.0 | 227.7 | 1.96× faster |
| isscalar | 1,024 elements | 450.7 | 229.5 | 1.96× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 868.7 | 441.4 | 1.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,230.9 | 1,133.2 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.0 | 4,799.9 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,550.0 | 5,350.0 | 1.97× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 345.3 | 175.0 | 1.97× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 359.5 | 182.0 | 1.98× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,244.1 | 1,135.2 | 1.98× faster |
| degrees | 3 elements | 238.9 | 120.8 | 1.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,246.1 | 1,135.2 | 1.98× faster |
| operator.floordiv | 3 elements | 273.2 | 138.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,000.0 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 830.1 | 418.8 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 5,650.0 | 1.98× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 344.1 | 173.4 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 735.2 | 370.3 | 1.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 825.4 | 415.6 | 1.99× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,085.9 | 1,050.0 | 1.99× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 411.5 | 207.0 | 1.99× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,258.2 | 1,135.2 | 1.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 679.3 | 341.4 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 5,300.0 | 1.99× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,384.4 | 1,197.7 | 1.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 692.6 | 347.7 | 1.99× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 366.5 | 183.7 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 816.0 | 408.6 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,369.5 | 1,185.9 | 2.00× faster |
| Array method: copy | 1,024 elements | 343.9 | 172.1 | 2.00× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,265.7 | 4,635.2 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,399.9 | 1,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| array | 3 elements | 233.0 | 116.5 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place power | 3 elements | 400.0 | 200.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 460.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| isfinite | 3 elements | 270.0 | 135.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.1 | 5,100.0 | 2.00× faster |
| ndim | 3 elements | 156.8 | 78.3 | 2.00× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,875.2 | 4,428.3 | 2.00× faster |
| ndim | 1,024 elements | 157.0 | 78.3 | 2.01× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 344.7 | 171.5 | 2.01× faster |
| deg2rad | 3 elements | 238.2 | 118.5 | 2.01× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 353.3 | 175.7 | 2.01× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 352.7 | 175.4 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 805.0 | 400.0 | 2.01× faster |
| right shift | 1,024 elements | 529.7 | 263.2 | 2.01× faster |
| signbit | 1,024 elements | 414.0 | 205.5 | 2.01× faster |
| Output reuse: copysign | 512 × 3, float64 | 908.3 | 450.7 | 2.02× faster |
| arccos | 3 elements | 248.6 | 123.3 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,382.4 | 1,181.2 | 2.02× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 368.7 | 182.5 | 2.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,397.7 | 1,186.7 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,750.0 | 2.02× faster |
| tan | 3 elements | 246.5 | 121.9 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,893.0 | 1,430.5 | 2.02× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 272.5 | 134.7 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 718.4 | 355.1 | 2.02× faster |
| signbit | 3 elements | 269.3 | 133.0 | 2.02× faster |
| divide | 1,024 elements | 515.9 | 254.7 | 2.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,554.3 | 1,260.9 | 2.03× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 374.7 | 184.8 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,485.9 | 1,225.4 | 2.03× faster |
| isfinite | 1,024 elements | 430.8 | 212.2 | 2.03× faster |
| linspace: dtype=float64 | 512 samples | 3,340.0 | 1,645.0 | 2.03× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 344.8 | 169.8 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,060.0 | 522.0 | 2.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 730.9 | 359.8 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,762.1 | 1,359.4 | 2.03× faster |
| Arguments: fromiter count | 8 Python integers | 469.5 | 231.0 | 2.03× faster |
| isnan | 3 elements | 278.5 | 137.0 | 2.03× faster |
| Output reuse: invert | 512 × 3, int64 | 407.0 | 200.2 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 304.0 | 149.5 | 2.03× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 361.2 | 177.3 | 2.04× faster |
| isinf | 3 elements | 270.8 | 132.8 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 561.8 | 275.5 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 252.0 | 123.5 | 2.04× faster |
| radians | 3 elements | 230.1 | 112.7 | 2.04× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 267.2 | 130.8 | 2.04× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 369.7 | 180.8 | 2.04× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,021.0 | 988.3 | 2.04× faster |
| rad2deg | 3 elements | 235.6 | 115.2 | 2.05× faster |
| Column-major output: less | 16 × 8, float64, transposed | 365.7 | 178.8 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 351.3 | 171.5 | 2.05× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 551.7 | 269.0 | 2.05× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 373.2 | 181.5 | 2.06× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,985.8 | 4,369.5 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,498.4 | 1,213.3 | 2.06× faster |
| maximum | 1,024 elements | 525.5 | 254.6 | 2.06× faster |
| rint | 3 elements | 269.8 | 130.7 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,442.2 | 1,181.2 | 2.07× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,300.0 | 10,300.0 | 2.07× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,878.8 | 6,227.3 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 713.7 | 344.5 | 2.07× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 344.2 | 166.0 | 2.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 216.7 | 104.5 | 2.07× faster |
| fromiter | 3 elements | 407.0 | 196.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 380.7 | 183.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 721.1 | 345.7 | 2.09× faster |
| left shift | 1,024 elements | 533.6 | 255.4 | 2.09× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 346.0 | 165.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,299.9 | 1,100.0 | 2.09× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 539.5 | 257.7 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 818.8 | 390.6 | 2.10× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 379,641.7 | 180,796.3 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| full like | 1,024 elements | 884.2 | 420.5 | 2.10× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 59,131.5 | 28,100.3 | 2.10× faster |
| bitwise and | 1,024 elements | 472.0 | 224.3 | 2.10× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,768.0 | 4,164.3 | 2.11× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,040.0 | 2.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 753.2 | 357.0 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,099.6 | 994.1 | 2.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 727.0 | 344.1 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 723.4 | 342.2 | 2.11× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 360.7 | 170.5 | 2.12× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 361.0 | 170.5 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| fmin | 1,024 elements | 555.3 | 262.0 | 2.12× faster |
| copysign | 3 elements | 290.5 | 137.0 | 2.12× faster |
| bitwise invert | 3 elements | 230.3 | 108.6 | 2.12× faster |
| fmax | 1,024 elements | 556.5 | 262.2 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,121.1 | 999.2 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.1 | 1,194.1 | 2.12× faster |
| empty like | 1,024 elements | 245.0 | 115.3 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,712.8 | 7,394.5 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,804.7 | 7,425.5 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 16,292.0 | 7,649.5 | 2.13× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 350.0 | 164.3 | 2.13× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 361.2 | 169.5 | 2.13× faster |
| bitwise not | 3 elements | 231.1 | 108.4 | 2.13× faster |
| power | 3 elements | 281.8 | 132.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 756.0 | 354.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 691.4 | 323.4 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 719.9 | 336.7 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,553.8 | 5,869.5 | 2.14× faster |
| integer negative | 3 elements, int64 | 233.2 | 109.0 | 2.14× faster |
| integer divmod | 3 elements, int64 | 584.8 | 273.3 | 2.14× faster |
| shape | 3 elements | 169.7 | 79.3 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,627.3 | 1,227.0 | 2.14× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 333.0 | 155.5 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,402.7 | 1,121.5 | 2.14× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 347.2 | 162.0 | 2.14× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 335.5 | 156.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 773.4 | 360.2 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 624.2 | 290.6 | 2.15× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 349.3 | 162.5 | 2.15× faster |
| trunc | 3 elements | 271.3 | 126.2 | 2.15× faster |
| operator.right shift | 1,024 elements | 542.1 | 251.6 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 575.0 | 2.16× faster |
| Output reuse: sign | 512 × 3, float64 | 946.5 | 438.8 | 2.16× faster |
| shape | 1,024 elements | 171.5 | 79.5 | 2.16× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 390.3 | 180.7 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 732.8 | 339.1 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 687.5 | 318.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 730.9 | 337.9 | 2.16× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| Output reuse: radians | 8 × 3, float64 | 215.0 | 99.2 | 2.17× faster |
| integer operator.remainder | 3 elements, int64 | 265.4 | 122.4 | 2.17× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,865.0 | 860.0 | 2.17× faster |
| concatenate | 3 elements | 439.3 | 202.5 | 2.17× faster |
| rint | 1,024 elements | 446.0 | 205.5 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,509.8 | 1,154.7 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 689.8 | 317.2 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,435.5 | 1,119.5 | 2.18× faster |
| integer abs | 1,024 elements, int64 | 450.9 | 207.2 | 2.18× faster |
| ones like | 1,024 elements | 1,024.0 | 470.2 | 2.18× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,997.7 | 7,800.5 | 2.18× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,071.0 | 6,900.2 | 2.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 703.5 | 321.9 | 2.19× faster |
| result type | 3 elements | 145.9 | 66.7 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,049.9 | 2.19× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 979.3 | 447.0 | 2.19× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,616.0 | 7,126.7 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 602.7 | 275.0 | 2.19× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 391.3 | 178.5 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 702.3 | 320.3 | 2.19× faster |
| round.decimals | 3 elements | 1,521.7 | 693.5 | 2.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 713.3 | 325.0 | 2.19× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 394.8 | 179.8 | 2.20× faster |
| transpose | 1 × 3 | 286.0 | 130.2 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,160.9 | 983.6 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,275.8 | 1,035.5 | 2.20× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,868.8 | 4,031.5 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| result type | 1,024 elements | 147.0 | 66.8 | 2.20× faster |
| invert | 3 elements | 240.1 | 109.1 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 692.6 | 314.1 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 708.2 | 321.1 | 2.21× faster |
| integer maximum | 3 elements, int64 | 247.5 | 112.2 | 2.21× faster |
| logical xor | 3 elements | 250.5 | 113.5 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,656.2 | 749.6 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 547.5 | 247.5 | 2.21× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 17,751.1 | 8,013.8 | 2.22× faster |
| fmin.different | 1,024 elements | 523.0 | 236.0 | 2.22× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 393.0 | 177.3 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 603.0 | 271.3 | 2.22× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,861.1 | 3,983.5 | 2.22× faster |
| Output reuse: logical not | 8 × 3, float64 | 208.5 | 93.7 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 662.2 | 297.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.5 | 1,162.9 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,526.2 | 1,134.4 | 2.23× faster |
| Array protocol: unpickle | 3 int64 elements | 1,909.3 | 856.9 | 2.23× faster |
| Arguments: interp period | 512 elements | 11,260.0 | 5,050.0 | 2.23× faster |
| bitwise xor | 1,024 elements | 473.0 | 212.1 | 2.23× faster |
| pow | 3 elements | 284.8 | 127.7 | 2.23× faster |
| count nonzero | 3 elements | 223.7 | 100.3 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| where(condition): 1d | 8 elements | 290.0 | 130.0 | 2.23× faster |
| trunc | 1,024 elements | 456.8 | 204.7 | 2.23× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 475.0 | 2.23× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 215.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.1 | 1,135.2 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 849.9 | 2.24× faster |
| operator.left shift | 1,024 elements | 549.6 | 245.7 | 2.24× faster |
| Array method: min | 1,024 elements | 517.2 | 231.1 | 2.24× faster |
| around.decimals | 3 elements | 1,500.3 | 670.2 | 2.24× faster |
| transpose | 16 × 64 | 290.5 | 129.7 | 2.24× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,895.8 | 3,967.1 | 2.24× faster |
| maximum | 3 elements | 262.6 | 117.1 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 550.4 | 245.3 | 2.24× faster |
| bitwise or | 1,024 elements | 480.5 | 214.1 | 2.24× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 597.0 | 266.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,542.6 | 1,132.8 | 2.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 721.5 | 321.1 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 695.7 | 309.4 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,550.4 | 1,133.6 | 2.25× faster |
| reshape | 1,024 elements | 450.0 | 200.0 | 2.25× faster |
| minimum | 3 elements | 262.0 | 116.4 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 584.4 | 259.4 | 2.25× faster |
| integer minimum | 3 elements, int64 | 251.7 | 111.6 | 2.26× faster |
| integer subtract | 1,024 elements, int64 | 483.4 | 214.3 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 717.6 | 318.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 239.7 | 106.2 | 2.26× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 582.7 | 257.8 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 604.7 | 267.2 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 781.6 | 345.3 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 689.8 | 304.7 | 2.26× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 159.0 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,368.7 | 1,046.1 | 2.26× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 865.0 | 382.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 563.0 | 248.3 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,276.6 | 1,003.5 | 2.27× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 782.0 | 344.0 | 2.27× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,262.5 | 2,753.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,237.5 | 983.2 | 2.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 238.0 | 104.5 | 2.28× faster |
| fmin | 3 elements | 296.0 | 129.8 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 709.4 | 310.9 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 733.6 | 321.5 | 2.28× faster |
| integer absolute | 1,024 elements, int64 | 433.6 | 190.0 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,102.3 | 1,359.4 | 2.28× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,180.3 | 1,393.5 | 2.28× faster |
| ceil | 1,024 elements | 415.4 | 182.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.1 | 238.7 | 2.29× faster |
| true divide | 3 elements | 241.2 | 105.4 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 800.8 | 349.6 | 2.29× faster |
| invert | 1,024 elements | 425.6 | 185.8 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 419.6 | 183.1 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 218.8 | 95.3 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| integer negative | 1,024 elements, int64 | 438.7 | 190.5 | 2.30× faster |
| divide | 3 elements | 243.1 | 105.5 | 2.30× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 460.0 | 2.30× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,856.0 | 3,843.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| integer absolute | 3 elements, int64 | 245.4 | 106.3 | 2.31× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,078.5 | 3,499.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,400.0 | 7,099.9 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 593.7 | 257.0 | 2.31× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 600.0 | 259.7 | 2.31× faster |
| floor | 1,024 elements | 454.0 | 196.4 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,848.0 | 1,231.6 | 2.31× faster |
| unravel index | 3 elements | 502.5 | 217.3 | 2.31× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,582.1 | 1,116.0 | 2.31× faster |
| absolute | 3 elements | 246.8 | 106.6 | 2.32× faster |
| operator.xor | 1,024 elements | 494.0 | 212.9 | 2.32× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,025.4 | 3,889.5 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,400.0 | 2.32× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.8 | 212.2 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 1,390.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.9 | 1,228.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,700.1 | 2.33× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 426,371.5 | 183,046.0 | 2.33× faster |
| Array method: max | 1,024 elements | 531.1 | 227.9 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,150.0 | 6,500.0 | 2.33× faster |
| abs | 3 elements | 235.3 | 100.9 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,063.3 | 884.0 | 2.33× faster |
| bitwise invert | 1,024 elements | 430.2 | 184.3 | 2.33× faster |
| logical or | 3 elements | 256.9 | 110.0 | 2.34× faster |
| bitwise not | 1,024 elements | 433.7 | 185.6 | 2.34× faster |
| logical not | 3 elements | 229.5 | 98.2 | 2.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 726.6 | 310.5 | 2.34× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 330.5 | 141.2 | 2.34× faster |
| sign | 3 elements | 239.4 | 102.2 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,706.3 | 1,154.3 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 2,300.0 | 2.35× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 384,610.5 | 163,814.7 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,599.9 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 248.5 | 105.8 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 611.3 | 260.2 | 2.35× faster |
| integer multiply | 1,024 elements, int64 | 775.7 | 329.9 | 2.35× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,328.0 | 1,413.7 | 2.35× faster |
| bool | scalar 1,024 | 181.3 | 77.0 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,734.4 | 1,161.3 | 2.35× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 697.0 | 295.5 | 2.36× faster |
| prod | 1,024 elements | 2,141.0 | 907.0 | 2.36× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,880.0 | 1,220.0 | 2.36× faster |
| bool | scalar 3 | 180.7 | 76.5 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,350.0 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.3 | 266.4 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 878.1 | 371.5 | 2.36× faster |
| integer positive | 3 elements, int64 | 230.3 | 97.4 | 2.36× faster |
| bincount | 3 elements | 280.2 | 118.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,287.1 | 1,387.9 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 536.7 | 226.6 | 2.37× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 323.3 | 136.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 712.5 | 300.8 | 2.37× faster |
| fmax | 3 elements | 303.2 | 128.0 | 2.37× faster |
| integer operator.invert | 1,024 elements, int64 | 440.4 | 185.8 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 532.0 | 224.3 | 2.37× faster |
| negative | 3 elements | 246.5 | 103.9 | 2.37× faster |
| fabs | 3 elements | 283.7 | 119.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| concatenate | 1,024 elements | 914.8 | 384.8 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 258.6 | 2.38× faster |
| sqrt | 3 elements | 231.1 | 97.2 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 589.1 | 247.7 | 2.38× faster |
| positive | 3 elements | 243.3 | 102.3 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 228.9 | 2.38× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,232.8 | 6,820.5 | 2.38× faster |
| integer equal | 1,024 elements, int64 | 437.0 | 183.6 | 2.38× faster |
| Array protocol: pickle | 3 int64 elements | 3,184.4 | 1,337.7 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.4 | 237.9 | 2.38× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,237.5 | 1,779.8 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,276.6 | 1,375.0 | 2.38× faster |
| integer greater equal | 1,024 elements, int64 | 438.9 | 184.1 | 2.38× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,375.7 | 6,449.3 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 542.2 | 227.3 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 505.7 | 211.8 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 528.3 | 221.2 | 2.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 690.6 | 289.1 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 225.8 | 2.39× faster |
| multiply | 3 elements | 247.7 | 103.4 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.9 | 238.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 537.3 | 224.2 | 2.40× faster |
| integer operator.negative | 1,024 elements, int64 | 430.2 | 179.5 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 6,300.0 | 2.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,571.5 | 5,244.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 457.0 | 190.6 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 734.8 | 306.2 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 226.6 | 2.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.2 | 141.5 | 2.40× faster |
| integer greater | 1,024 elements, int64 | 440.6 | 183.2 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 692.2 | 287.5 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 660.5 | 274.2 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,954.7 | 1,226.6 | 2.41× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,897.5 | 4,108.3 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.4 | 235.9 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 593.0 | 246.1 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 227.3 | 2.41× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 487.3 | 202.2 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.8 | 227.7 | 2.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,670.0 | 6,500.0 | 2.41× faster |
| integer less equal | 1,024 elements, int64 | 465.8 | 193.2 | 2.41× faster |
| integer operator.multiply | 1,024 elements, int64 | 789.1 | 327.2 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,260.2 | 935.5 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,200.0 | 2.42× faster |
| around.decimals | 1,024 elements | 2,180.8 | 902.3 | 2.42× faster |
| arange | 1,024 elements | 455.3 | 188.3 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,450.0 | 2.42× faster |
| isclose | 1,024 elements | 10,996.2 | 4,543.7 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,841.8 | 1,174.2 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 504.3 | 208.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| Output reuse: add | 512 × 3, float64 | 584.0 | 240.8 | 2.43× faster |
| reshape | 3 elements | 447.5 | 184.5 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 667.2 | 275.0 | 2.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,880.0 | 6,955.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 526.8 | 217.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 225.8 | 2.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 131.5 | 2.43× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,103.7 | 7,017.2 | 2.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,845.0 | 6,500.0 | 2.44× faster |
| add | 3 elements | 252.7 | 103.6 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 724.2 | 296.9 | 2.44× faster |
| round.decimals | 1,024 elements | 2,173.0 | 890.8 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 520.2 | 213.2 | 2.44× faster |
| Output reuse: sign | 8 × 3, float64 | 213.5 | 87.5 | 2.44× faster |
| integer less | 1,024 elements, int64 | 444.5 | 182.0 | 2.44× faster |
| frombuffer.offset | 1,024 elements | 334.0 | 136.7 | 2.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 573.8 | 234.8 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,150.0 | 4,150.0 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 604.3 | 246.9 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 250.2 | 102.0 | 2.45× faster |
| frombuffer.offset | 3 elements | 335.0 | 136.5 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: invert | 8 × 3, int64 | 202.5 | 82.5 | 2.45× faster |
| floor | 3 elements | 243.8 | 99.3 | 2.46× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 496.8 | 202.3 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,600.0 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.2 | 154.3 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 527.2 | 214.5 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 224.2 | 2.46× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,893.7 | 10,521.7 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,399.9 | 2,600.0 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 533.2 | 216.5 | 2.46× faster |
| linspace: dtype=bool | 512 samples | 3,770.0 | 1,530.0 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,295.0 | 930.0 | 2.47× faster |
| Output reuse: subtract | 512 × 3, float64 | 581.2 | 235.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 515.8 | 209.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,699.9 | 2.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 580.8 | 235.3 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 245.3 | 2.47× faster |
| integer divmod | 1,024 elements, int64 | 1,902.1 | 769.3 | 2.47× faster |
| Output reuse: sum | 512 × 3, float64 | 4,059.2 | 1,641.5 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 378.5 | 153.0 | 2.47× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 564.7 | 227.7 | 2.48× faster |
| operator.divmod | 1,024 elements | 1,936.5 | 780.8 | 2.48× faster |
| Array method: max | 3 elements | 377.8 | 152.3 | 2.48× faster |
| Output reuse: floor | 8 × 3, float64 | 203.2 | 81.8 | 2.48× faster |
| floor divide | 3 elements | 277.0 | 111.4 | 2.49× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,496.9 | 1,003.9 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,851.2 | 1,145.7 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 727.7 | 292.2 | 2.49× faster |
| equal | 3 elements | 256.2 | 102.8 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,829.7 | 1,134.4 | 2.49× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,046.9 | 1,220.7 | 2.50× faster |
| Output reuse: rint | 8 × 3, float64 | 197.2 | 79.0 | 2.50× faster |
| Output reuse: concatenate | 8 × 3, float64 | 525.0 | 210.3 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,260.9 | 905.5 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 571.9 | 228.9 | 2.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.2 | 84.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,499.9 | 2,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 460.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,991.0 | 1,195.7 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 253.7 | 101.2 | 2.51× faster |
| subtract | 3 elements | 248.9 | 99.2 | 2.51× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,610.0 | 1,040.0 | 2.51× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 558.0 | 222.3 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,550.0 | 4,200.0 | 2.51× faster |
| ceil | 3 elements | 231.7 | 92.2 | 2.51× faster |
| arange | 3 elements | 261.9 | 104.2 | 2.51× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 244.5 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 453.9 | 180.5 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,864.5 | 1,138.7 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,850.0 | 4,700.0 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.2 | 267.2 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,450.2 | 574.5 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 6,099.9 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 737.9 | 292.2 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 269.9 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 643.7 | 254.7 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,501.5 | 593.8 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,750.0 | 4,250.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 219.7 | 86.8 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 646.9 | 255.5 | 2.53× faster |
| integer not equal | 1,024 elements, int64 | 484.9 | 191.3 | 2.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,090.0 | 430.0 | 2.53× faster |
| Output reuse: isnan | 8 × 3, float64 | 208.0 | 82.0 | 2.54× faster |
| integer operator.positive | 1,024 elements, int64 | 448.7 | 176.8 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,803.1 | 710.2 | 2.54× faster |
| mod | 1,024 elements | 7,501.5 | 2,952.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,887.9 | 1,133.6 | 2.55× faster |
| Output reuse: isinf | 8 × 3, float64 | 207.7 | 81.5 | 2.55× faster |
| Output reuse: positive | 8 × 3, float64 | 209.0 | 82.0 | 2.55× faster |
| where | 1,024 elements | 1,121.0 | 439.8 | 2.55× faster |
| Output reuse: signbit | 8 × 3, float64 | 201.5 | 79.0 | 2.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 454.9 | 178.3 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 466.8 | 182.8 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 594.5 | 232.8 | 2.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.3 | 213.3 | 2.56× faster |
| remainder | 1,024 elements | 7,587.9 | 2,967.8 | 2.56× faster |
| diagonal | 1 × 3 | 460.8 | 180.2 | 2.56× faster |
| Arguments: bincount weights | 8 elements | 365.8 | 143.0 | 2.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 257.0 | 100.4 | 2.56× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 16,435.7 | 6,417.2 | 2.56× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,175.4 | 3,580.8 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,300.0 | 4,800.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 523.5 | 204.2 | 2.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 548.0 | 213.7 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.3 | 213.3 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 643.8 | 250.8 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,531.6 | 985.9 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 594.1 | 231.2 | 2.57× faster |
| normalize | 1,024 elements | 1,933.0 | 751.8 | 2.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 17,000.0 | 6,600.1 | 2.58× faster |
| Output reuse: abs | 8 × 3, float64 | 207.5 | 80.5 | 2.58× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,470.6 | 6,764.4 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,750.4 | 675.0 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 602.3 | 232.0 | 2.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 606.6 | 233.6 | 2.60× faster |
| fliplr | 1,024 elements | 273.3 | 105.2 | 2.60× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,834.1 | 4,939.6 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,991.8 | 1,151.2 | 2.60× faster |
| Array method: min | 3 elements | 379.8 | 146.1 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 250.1 | 96.2 | 2.60× faster |
| integer operator.greater | 1,024 elements, int64 | 458.6 | 176.3 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.1 | 250.8 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 232.0 | 2.61× faster |
| integer operator.invert | 3 elements, int64 | 253.6 | 97.1 | 2.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 210.2 | 2.61× faster |
| integer mod | 1,024 elements, int64 | 1,396.9 | 534.2 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 653.1 | 249.6 | 2.62× faster |
| fliplr | 3 elements | 278.7 | 106.5 | 2.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.9 | 174.2 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.9 | 204.7 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 550.4 | 210.2 | 2.62× faster |
| integer floor divide | 1,024 elements, int64 | 1,403.4 | 535.9 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 671.3 | 256.3 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 546.5 | 208.6 | 2.62× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| column stack | 1,024 elements | 2,438.5 | 930.0 | 2.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 202.8 | 77.3 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: ceil | 8 × 3, float64 | 202.2 | 77.0 | 2.63× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 398.0 | 151.5 | 2.63× faster |
| diagonal | 32 × 32 | 475.0 | 180.8 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 706.6 | 268.8 | 2.63× faster |
| linspace: dtype=int64 | 512 samples | 4,130.0 | 1,570.0 | 2.63× faster |
| fmin.different | 3 elements | 273.0 | 103.7 | 2.63× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,798.9 | 3,340.3 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.4 | 231.2 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 6,100.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,403.1 | 1,286.3 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.3 | 230.9 | 2.65× faster |
| integer less equal | 3 elements, int64 | 253.1 | 95.3 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,177.7 | 1,196.5 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,010.9 | 1,133.6 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,021.1 | 1,137.1 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 231.2 | 2.66× faster |
| integer not equal | 3 elements, int64 | 261.6 | 98.3 | 2.66× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,104.3 | 1,166.4 | 2.66× faster |
| integer operator.power | 1,024 elements, int64 | 1,321.9 | 496.5 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,185.9 | 1,196.1 | 2.66× faster |
| 2D vector unary plus | pre-existing rows | 249.0 | 93.4 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.7 | 213.3 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place left shift | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| integer less | 3 elements, int64 | 251.6 | 94.3 | 2.67× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 575.0 | 215.5 | 2.67× faster |
| atleast 1d | 1,024 elements | 236.7 | 88.7 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 900.8 | 337.5 | 2.67× faster |
| bitwise and | 3 elements | 247.0 | 92.5 | 2.67× faster |
| sign | 1,024 elements | 948.2 | 354.8 | 2.67× faster |
| less equal | 3 elements | 272.2 | 101.8 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 231.6 | 2.67× faster |
| integer greater equal | 3 elements, int64 | 252.8 | 94.5 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 535.2 | 200.0 | 2.68× faster |
| int64 | scalar 3 | 211.5 | 79.0 | 2.68× faster |
| left shift | 3 elements | 249.8 | 93.3 | 2.68× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 463.3 | 172.7 | 2.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 460.2 | 171.5 | 2.68× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,694.3 | 10,314.0 | 2.69× faster |
| atleast 1d | 3 elements | 236.3 | 88.0 | 2.69× faster |
| integer operator.positive | 3 elements, int64 | 246.6 | 91.8 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 687.5 | 255.9 | 2.69× faster |
| integer pow | 3 elements, int64 | 247.2 | 92.0 | 2.69× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 438.8 | 163.2 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 660.2 | 245.3 | 2.69× faster |
| integer equal | 3 elements, int64 | 257.3 | 95.6 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| integer operator.equal | 1,024 elements, int64 | 459.9 | 170.8 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 367.7 | 136.5 | 2.69× faster |
| atleast 2d | 3 elements | 398.7 | 148.0 | 2.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 519.1 | 192.5 | 2.70× faster |
| int64 | scalar 1,024 | 215.2 | 79.8 | 2.70× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 858.5 | 318.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 4,700.0 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 242.2 | 2.70× faster |
| right shift | 3 elements | 251.2 | 92.9 | 2.70× faster |
| greater equal | 3 elements | 258.8 | 95.7 | 2.70× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 620.0 | 229.2 | 2.71× faster |
| less | 3 elements | 274.6 | 101.5 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,013.7 | 743.8 | 2.71× faster |
| bitwise or | 3 elements | 252.8 | 93.3 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.3 | 241.4 | 2.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.2 | 196.7 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,125.0 | 1,152.7 | 2.71× faster |
| integer power | 3 elements, int64 | 249.4 | 91.9 | 2.71× faster |
| atleast 2d | 1,024 elements | 401.0 | 147.5 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 369.5 | 135.9 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 5,800.0 | 2.72× faster |
| intp | scalar 3 | 203.0 | 74.5 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,450.0 | 2,000.0 | 2.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 609.2 | 223.5 | 2.73× faster |
| copy | 1,024 elements | 518.8 | 190.2 | 2.73× faster |
| unravel index | 1,024 elements | 1,939.0 | 710.2 | 2.73× faster |
| Output reuse: left shift | 512 × 3, int64 | 610.5 | 223.5 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 4,499.9 | 2.73× faster |
| intp | scalar 1,024 | 202.3 | 74.0 | 2.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 619.8 | 226.5 | 2.74× faster |
| nonzero | 3 elements | 391.5 | 143.0 | 2.74× faster |
| integer subtract | 3 elements, int64 | 268.0 | 97.8 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,899.9 | 5,800.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| integer add | 3 elements, int64 | 258.1 | 93.8 | 2.75× faster |
| integer multiply | 3 elements, int64 | 255.5 | 92.8 | 2.75× faster |
| 3D vector unary plus | pre-existing rows | 244.6 | 88.8 | 2.75× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,713.2 | 621.8 | 2.76× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 575.0 | 208.5 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 4,750.0 | 2.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 617.5 | 223.5 | 2.76× faster |
| greater | 3 elements | 266.9 | 96.6 | 2.76× faster |
| integer greater | 3 elements, int64 | 262.5 | 95.0 | 2.76× faster |
| bitwise xor | 3 elements | 255.7 | 92.3 | 2.77× faster |
| operator.floordiv | 1,024 elements | 1,417.9 | 511.4 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 255.7 | 92.1 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,585.0 | 570.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,700.0 | 6,000.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| flip | 3 elements | 351.0 | 126.0 | 2.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.8 | 186.2 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 685.9 | 246.1 | 2.79× faster |
| flip | 1,024 elements | 351.3 | 126.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 620.0 | 222.3 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| Array method: all | 1,024 elements | 1,213.5 | 435.0 | 2.79× faster |
| integer operator.less | 1,024 elements, int64 | 477.6 | 171.1 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,174.2 | 1,134.4 | 2.80× faster |
| diag | 32 elements | 994.0 | 355.2 | 2.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,507.8 | 896.1 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,500.0 | 2.80× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,894.2 | 3,175.6 | 2.80× faster |
| not equal | 3 elements | 269.0 | 96.0 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 1,070.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,300.0 | 5,800.0 | 2.81× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 370.0 | 2.81× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 536.0 | 190.4 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 644.5 | 228.9 | 2.82× faster |
| Output reuse: fmin | 8 × 3, float64 | 347.8 | 123.5 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 643.0 | 228.1 | 2.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 671.9 | 238.3 | 2.82× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,112.7 | 394.5 | 2.82× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,353.0 | 834.2 | 2.82× faster |
| squeeze | 1 × 3 | 273.8 | 97.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 4,700.0 | 2.83× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,609.2 | 5,506.5 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,994.0 | 1,055.8 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 660.5 | 232.8 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.3 | 231.2 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 648.0 | 228.1 | 2.84× faster |
| mod | 3 elements | 271.6 | 95.5 | 2.84× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,087.0 | 1,085.3 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.4 | 231.6 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 4,600.0 | 2.85× faster |
| integer power | 1,024 elements, int64 | 1,364.8 | 479.2 | 2.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 543.7 | 190.9 | 2.85× faster |
| Array method: any | 3 elements | 720.7 | 253.0 | 2.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.3 | 192.8 | 2.85× faster |
| remainder | 3 elements | 272.4 | 95.6 | 2.85× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 670.0 | 235.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 570.3 | 200.0 | 2.85× faster |
| allclose | 1,024 elements | 12,052.3 | 4,224.2 | 2.85× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 379.7 | 132.8 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.0 | 227.3 | 2.86× faster |
| Array method: prod | 3 elements | 449.0 | 157.0 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 651.2 | 227.7 | 2.86× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,504.8 | 3,665.0 | 2.87× faster |
| integer remainder | 1,024 elements, int64 | 1,475.4 | 514.4 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.3 | 227.3 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.5 | 90.0 | 2.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 4,700.0 | 2.87× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,103.2 | 1,775.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 1,200.0 | 2.88× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 1,130.0 | 2.88× faster |
| 3D vector negation | pre-existing rows | 248.1 | 86.2 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 380.1 | 132.0 | 2.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 230.0 | 79.8 | 2.88× faster |
| matmul | 1,024 elements | 946.3 | 328.3 | 2.88× faster |
| sort | 3 elements, non-monotonic | 614.0 | 213.0 | 2.88× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,211.7 | 1,458.2 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,649.7 | 5,413.7 | 2.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,650.0 | 2,300.0 | 2.89× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,384.7 | 3,936.5 | 2.89× faster |
| column stack | 3 elements | 1,279.3 | 442.3 | 2.89× faster |
| integer pow | 1,024 elements, int64 | 1,365.6 | 471.6 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,993.8 | 688.3 | 2.90× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,203.6 | 3,175.1 | 2.90× faster |
| Array method: sum | 1,024 elements | 579.2 | 199.8 | 2.90× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 182,165.3 | 62,822.0 | 2.90× faster |
| Output reuse: add | 8 × 3, float64 | 351.7 | 121.0 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 361.5 | 124.3 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 4,500.0 | 2.91× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,486.0 | 510.3 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,297.8 | 1,132.3 | 2.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 541.6 | 185.9 | 2.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 561.0 | 192.5 | 2.91× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 806.0 | 276.2 | 2.92× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,958.7 | 1,012.5 | 2.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 538.8 | 184.3 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,050.0 | 2.93× faster |
| 3D vector addition | indexed row, tuple as right operand | 560.4 | 191.4 | 2.93× faster |
| diag | 3 elements | 748.0 | 255.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,300.0 | 5,550.0 | 2.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 706.3 | 240.2 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| squared distance | 1,024 elements | 1,363.4 | 463.5 | 2.94× faster |
| eye | 2 × 2 | 719.8 | 244.5 | 2.94× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 8,726.0 | 2,961.7 | 2.95× faster |
| eye | 32 × 32 | 1,025.2 | 347.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,400.0 | 2.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,274.2 | 1,106.3 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,178.5 | 735.2 | 2.96× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,824.0 | 3,648.3 | 2.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 546.8 | 184.3 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 718.8 | 242.2 | 2.97× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,645.5 | 7,966.8 | 2.97× faster |
| 2D vector negation | pre-existing rows | 252.5 | 85.0 | 2.97× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,968.7 | 60,863.0 | 2.97× faster |
| count nonzero | 128 values, packed bool | 197.8 | 66.5 | 2.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 681.6 | 228.1 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,100.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 4,200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 199.9 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 689.5 | 229.7 | 3.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 347.0 | 115.5 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,947.2 | 4,640.8 | 3.01× faster |
| outer | 1,024 elements | 7,637.5 | 2,540.8 | 3.01× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,955.5 | 4,637.8 | 3.01× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,576.6 | 6,504.7 | 3.01× faster |
| Array method: astype | 1,024 elements | 671.2 | 222.6 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,792.7 | 594.2 | 3.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 420.5 | 139.3 | 3.02× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 431.5 | 142.8 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,600.0 | 4,500.0 | 3.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 515.9 | 170.7 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| Output reuse: copysign | 8 × 3, float64 | 344.0 | 113.5 | 3.03× faster |
| Output reuse: subtract | 8 × 3, float64 | 349.0 | 115.0 | 3.03× faster |
| clip | 1,024 elements | 2,033.6 | 669.2 | 3.04× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,712.7 | 563.2 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,699.5 | 9,097.5 | 3.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,200.0 | 3.05× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,782.5 | 3,533.5 | 3.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 770.0 | 3.05× faster |
| copy | 3 elements | 322.0 | 105.5 | 3.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,043.0 | 668.8 | 3.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.8 | 85.2 | 3.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 575.6 | 187.8 | 3.06× faster |
| 3D vector addition | pre-existing rows | 260.3 | 84.9 | 3.07× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 465.3 | 151.7 | 3.07× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,780.0 | 7,419.5 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,189.1 | 712.1 | 3.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,350.8 | 1,088.7 | 3.08× faster |
| logical and | 1,024 elements | 1,016.1 | 330.1 | 3.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.8 | 146.9 | 3.08× faster |
| matmul | 3 elements | 495.4 | 160.4 | 3.09× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 598.7 | 193.8 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.1 | 2,200.0 | 3.09× faster |
| 3D vector component-wise division | pre-existing rows | 274.0 | 88.6 | 3.09× faster |
| 2D vector subtraction | pre-existing rows | 261.4 | 84.5 | 3.09× faster |
| random.rand | 1,024 elements | 3,810.2 | 1,231.5 | 3.09× faster |
| 3D vector subtraction | pre-existing rows | 266.4 | 86.1 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,170.3 | 700.4 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 702.3 | 226.6 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.2 | 143.8 | 3.10× faster |
| linalg.norm | 1,024 elements | 1,280.8 | 412.6 | 3.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,389.1 | 1,089.8 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.5 | 83.6 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,549.9 | 2,100.0 | 3.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,206.2 | 706.5 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,564.8 | 1,138.7 | 3.13× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,442.7 | 460.5 | 3.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 300.0 | 3.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 570.6 | 182.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.1 | 2,200.0 | 3.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 454.4 | 144.8 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 720.0 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,950.4 | 939.8 | 3.14× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,311.0 | 1,372.2 | 3.14× faster |
| 2D vector subtraction | existing row, tuple as left operand | 426.5 | 135.5 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,398.8 | 1,079.7 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,299.9 | 2,000.0 | 3.15× faster |
| operator.matmul | 1,024 elements | 922.3 | 292.7 | 3.15× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 431.4 | 136.8 | 3.15× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 573.6 | 181.8 | 3.16× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 20,245.8 | 6,416.2 | 3.16× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 850.7 | 269.5 | 3.16× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 17,151.3 | 5,413.0 | 3.17× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 571.9 | 180.1 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| determinant | 32 × 32 | 6,551.9 | 2,061.1 | 3.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,400.0 | 3,900.0 | 3.18× faster |
| integer divide | 3 elements, int64 | 557.4 | 175.3 | 3.18× faster |
| Arguments: index tuple | 8 × 3, float64 | 908.0 | 285.5 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,499.9 | 1,100.0 | 3.18× faster |
| integer true divide | 3 elements, int64 | 529.5 | 166.2 | 3.19× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 29,803.7 | 9,353.0 | 3.19× faster |
| less | 1,024 elements | 620.0 | 194.5 | 3.19× faster |
| 2D vector addition | existing row, tuple as left operand | 449.7 | 141.0 | 3.19× faster |
| where(condition): 2d | 512 × 2 | 4,790.0 | 1,500.0 | 3.19× faster |
| 2D vector addition | existing row, tuple as right operand | 439.2 | 137.4 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,399.9 | 1,999.9 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 722.7 | 225.8 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 610.0 | 3.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.6 | 148.3 | 3.21× faster |
| floor divide | 1,024 elements | 7,530.1 | 2,341.5 | 3.22× faster |
| equal | 1,024 elements | 593.1 | 184.4 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| greater | 1,024 elements | 594.5 | 184.5 | 3.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.7 | 203.1 | 3.22× faster |
| Arguments: reshape copy | 8 × 3, float64 | 715.0 | 221.8 | 3.22× faster |
| count nonzero | 1,024 elements | 581.0 | 180.2 | 3.22× faster |
| array equiv | 3 elements | 1,128.5 | 349.5 | 3.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.9 | 81.1 | 3.23× faster |
| greater equal | 1,024 elements | 620.4 | 192.0 | 3.23× faster |
| 3D vector addition | existing row, tuple as right operand | 449.3 | 139.0 | 3.23× faster |
| logical or | 1,024 elements | 1,016.4 | 314.4 | 3.23× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,975.7 | 6,485.2 | 3.23× faster |
| integer operator.greater equal | 3 elements, int64 | 263.6 | 81.4 | 3.24× faster |
| all | 1,024 elements | 1,589.1 | 490.5 | 3.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,906.2 | 1,204.7 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,850.0 | 3.24× faster |
| linalg.det | 32 × 32 | 6,384.5 | 1,965.2 | 3.25× faster |
| random.rand | 3 elements | 473.7 | 145.8 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,197.7 | 676.2 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 999.9 | 3.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 436.6 | 134.3 | 3.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 655.9 | 201.6 | 3.25× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 884.3 | 271.5 | 3.26× faster |
| 2D vector addition | pre-existing rows | 272.9 | 83.7 | 3.26× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 581.6 | 178.3 | 3.26× faster |
| integer operator.equal | 3 elements, int64 | 267.2 | 81.9 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 662.9 | 203.1 | 3.26× faster |
| operator.left shift | 3 elements | 270.7 | 82.9 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,950.0 | 3.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,385.0 | 730.0 | 3.27× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 662.7 | 202.8 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,598.8 | 1,101.2 | 3.27× faster |
| in-place mod | 1,024 elements | 1,800.0 | 550.0 | 3.27× faster |
| integer operator.greater | 3 elements, int64 | 280.3 | 85.6 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,915.6 | 1,194.5 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| diff | 3 elements | 1,287.0 | 391.5 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 1,900.0 | 3.29× faster |
| integer operator.subtract | 3 elements, int64 | 263.1 | 79.8 | 3.30× faster |
| trace | 32 × 32 | 724.2 | 219.5 | 3.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,900.0 | 3.31× faster |
| rollaxis | 16 × 64 | 521.0 | 157.3 | 3.31× faster |
| count nonzero | 16,384 values, packed bool | 788.3 | 238.0 | 3.31× faster |
| integer operator.add | 3 elements, int64 | 263.8 | 79.6 | 3.31× faster |
| integer operator.less equal | 3 elements, int64 | 284.0 | 85.6 | 3.32× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 619.9 | 186.7 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,650.0 | 4,100.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,000.1 | 3,300.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 449.9 | 3.33× faster |
| rollaxis | 1 × 3 | 523.0 | 156.5 | 3.34× faster |
| cumprod | 1,024 elements | 4,283.8 | 1,280.4 | 3.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,450.8 | 1,030.2 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.1 | 2,000.0 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 805.7 | 240.3 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 693.4 | 206.6 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,050.0 | 2,100.0 | 3.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 783.3 | 233.0 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| repeat | 1,024 elements | 1,811.2 | 538.0 | 3.37× faster |
| 3D vector addition | existing row, tuple as left operand | 480.3 | 142.6 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,399.9 | 1,900.0 | 3.37× faster |
| less equal | 1,024 elements | 621.3 | 184.3 | 3.37× faster |
| random.uniform | 1,024 elements | 4,646.7 | 1,378.0 | 3.37× faster |
| logical xor | 1,024 elements | 922.6 | 273.6 | 3.37× faster |
| array equal | 3 elements | 981.5 | 291.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.7 | 82.2 | 3.38× faster |
| integer operator.multiply | 3 elements, int64 | 267.6 | 79.2 | 3.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 353.3 | 104.5 | 3.38× faster |
| diff | 1,024 elements | 1,585.7 | 469.0 | 3.38× faster |
| integer operator.not equal | 3 elements, int64 | 278.4 | 82.3 | 3.38× faster |
| Arguments: searchsorted right | 8 elements | 659.8 | 195.0 | 3.38× faster |
| inner | 1,024 elements | 950.3 | 280.8 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,023.8 | 596.9 | 3.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,051.6 | 604.7 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 644.1 | 189.8 | 3.39× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,150.0 | 3.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,995.7 | 587.5 | 3.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 849.9 | 250.0 | 3.40× faster |
| ravel multi index | 3 elements | 644.7 | 189.5 | 3.40× faster |
| dot | 1,024 elements | 862.9 | 253.2 | 3.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 354.5 | 103.8 | 3.42× faster |
| trace | 1 × 3 | 720.0 | 210.8 | 3.42× faster |
| operator.right shift | 3 elements | 278.9 | 81.6 | 3.42× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.1 | 3,100.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,026.6 | 592.2 | 3.42× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 451.8 | 132.0 | 3.42× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 260.0 | 3.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 450.8 | 131.6 | 3.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 636.3 | 185.2 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,475.0 | 720.0 | 3.44× faster |
| operator.xor | 3 elements | 278.1 | 80.9 | 3.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,960.0 | 570.0 | 3.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 637.9 | 185.2 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,199.9 | 1,800.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.9 | 127.7 | 3.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 714.8 | 207.4 | 3.45× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,515.0 | 2,180.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.1 | 2,000.0 | 3.45× faster |
| integer operator.less | 3 elements, int64 | 282.6 | 81.8 | 3.45× faster |
| divmod | 3 elements | 564.9 | 163.4 | 3.46× faster |
| Arguments: unique equal nan | 512 elements | 7,680.0 | 2,220.0 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,468.5 | 1,580.3 | 3.46× faster |
| integer operator.matmul | 3 elements, int64 | 471.3 | 136.1 | 3.46× faster |
| squared length | 16,384 values, packed bool | 787.5 | 227.0 | 3.47× faster |
| ix  | 1,024 elements | 1,535.8 | 442.4 | 3.47× faster |
| positive | 1,024 elements | 669.7 | 192.9 | 3.47× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,355.0 | 390.0 | 3.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,024.2 | 582.4 | 3.48× faster |
| not equal | 1,024 elements | 636.8 | 183.2 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,108.6 | 2,612.5 | 3.49× faster |
| broadcast arrays | 3 elements | 833.7 | 239.0 | 3.49× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,715.0 | 1,350.0 | 3.49× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,931.5 | 552.7 | 3.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 675.4 | 193.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.1 | 2,000.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.1 | 162.5 | 3.51× faster |
| broadcast arrays | 1,024 elements | 839.2 | 238.5 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,186.3 | 905.5 | 3.52× faster |
| logical not | 1,024 elements | 703.7 | 199.7 | 3.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 565.6 | 160.5 | 3.52× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,817.7 | 1,082.3 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 1,650.0 | 3.55× faster |
| Output reuse: greater | 8 × 3, float64 | 351.0 | 99.0 | 3.55× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.7 | 378.8 | 3.55× faster |
| Output reuse: less | 8 × 3, float64 | 349.5 | 98.5 | 3.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 899.9 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 619.5 | 174.2 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 623.4 | 175.0 | 3.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 354.0 | 99.3 | 3.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.2 | 184.4 | 3.57× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 195.3 | 54.7 | 3.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 612.1 | 171.1 | 3.58× faster |
| Output reuse: less equal | 8 × 3, float64 | 353.0 | 98.5 | 3.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.8 | 153.1 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 624.6 | 174.2 | 3.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,099.9 | 1,700.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 668.4 | 185.9 | 3.60× faster |
| 3D vector subtraction | existing row, tuple as right operand | 509.2 | 141.6 | 3.60× faster |
| ix  | 3 elements | 1,539.6 | 427.6 | 3.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,615.6 | 725.8 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,159.8 | 599.2 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,175.0 | 603.1 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,441.8 | 677.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 583.6 | 161.7 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 153.9 | 3.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,816.0 | 1,057.0 | 3.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.8 | 332.0 | 3.62× faster |
| flatnonzero | 3 elements | 739.7 | 204.5 | 3.62× faster |
| Output reuse: not equal | 8 × 3, float64 | 352.8 | 97.5 | 3.62× faster |
| identity | 32 × 32 | 1,365.7 | 377.0 | 3.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,820.7 | 1,054.7 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| array equiv | 1,024 elements | 1,509.5 | 415.5 | 3.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 548.4 | 150.8 | 3.64× faster |
| cross | 1,024 × 3 | 17,303.5 | 4,756.4 | 3.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.7 | 128.5 | 3.64× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,960.7 | 6,854.7 | 3.64× faster |
| Output reuse: prod | 512 × 3, float64 | 4,000.8 | 1,097.5 | 3.65× faster |
| array equal | 1,024 elements | 1,390.0 | 381.0 | 3.65× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 193.8 | 53.1 | 3.65× faster |
| Output reuse: positive | 512 × 3, float64 | 742.8 | 203.5 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,303.9 | 904.7 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 607.8 | 166.4 | 3.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.5 | 178.9 | 3.65× faster |
| Output reuse: equal | 8 × 3, float64 | 358.5 | 98.0 | 3.66× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 25,123.9 | 6,858.0 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 609.8 | 166.4 | 3.66× faster |
| Array protocol: iter | 3 int64 elements | 398.9 | 108.8 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,859.4 | 1,052.3 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 636.7 | 173.4 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,157.2 | 1,131.8 | 3.67× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,438.5 | 2,841.5 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,441.8 | 936.8 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 2,000.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,538.7 | 2,593.8 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,067.6 | 2,464.5 | 3.68× faster |
| interp.unordered | 3 elements | 651.5 | 177.0 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 612.5 | 166.4 | 3.68× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 201.6 | 54.7 | 3.69× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,251.0 | 3,320.0 | 3.69× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,377.2 | 3,351.8 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 608.6 | 164.8 | 3.69× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 213,402.0 | 57,778.7 | 3.69× faster |
| vstack | 1,024 elements | 2,081.5 | 563.0 | 3.70× faster |
| distance | 1,024 elements | 1,815.3 | 490.8 | 3.70× faster |
| stack | 1,024 elements | 1,841.7 | 497.8 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,399.9 | 2,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,053.1 | 554.7 | 3.70× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 679.3 | 183.2 | 3.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,734.0 | 1,006.2 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 490.0 | 3.71× faster |
| squared length | 128 values, stepped bool | 259.7 | 69.7 | 3.73× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 203.9 | 54.7 | 3.73× faster |
| squared length | 1,024 elements | 860.3 | 230.7 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,450.0 | 2,799.9 | 3.73× faster |
| full like | 3 elements | 704.5 | 188.7 | 3.73× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,222.5 | 1,666.5 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 833.5 | 223.0 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 204.7 | 54.7 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,354.7 | 895.3 | 3.75× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 13,071.7 | 3,487.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 749.9 | 200.0 | 3.75× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 779.2 | 207.8 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,321.1 | 885.2 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,716.0 | 2,587.9 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,746.1 | 728.9 | 3.77× faster |
| Arguments: take clip | 8 × 3, float64 | 714.3 | 189.5 | 3.77× faster |
| vecdot | 3 elements | 504.3 | 133.7 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,470.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| Arguments: index range | 512 × 3, float64 | 17,115.0 | 4,500.0 | 3.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,580.5 | 941.4 | 3.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,708.0 | 5,153.2 | 3.82× faster |
| vstack | 3 elements | 1,426.7 | 372.5 | 3.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,267.8 | 331.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| identity | 2 × 2 | 1,050.5 | 273.3 | 3.84× faster |
| integer operator.true divide | 3 elements, int64 | 545.9 | 141.7 | 3.85× faster |
| Arguments: full like shape | 8 × 3, float64 | 819.3 | 212.5 | 3.86× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 210.9 | 54.7 | 3.86× faster |
| Array protocol: iter | 1,024 int64 elements | 19,315.0 | 5,006.2 | 3.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,728.5 | 966.0 | 3.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 690.6 | 178.9 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 480.0 | 3.86× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,471.0 | 2,967.2 | 3.87× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,480.0 | 900.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,242.5 | 836.5 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 686.3 | 176.6 | 3.89× faster |
| Array protocol: repr | 1,024 int64 elements | 15,927.0 | 4,096.0 | 3.89× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,700.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| argmax | 1,024 elements | 1,220.2 | 313.3 | 3.89× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,248.0 | 1,090.3 | 3.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,317.6 | 847.7 | 3.91× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,957.8 | 753.2 | 3.93× faster |
| interp | 3 elements | 651.3 | 165.2 | 3.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,485.7 | 1,643.5 | 3.95× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 694.9 | 175.8 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,893.0 | 730.9 | 3.96× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,789.0 | 1,460.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,950.0 | 2,000.0 | 3.98× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,239.7 | 1,065.7 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 706.2 | 176.6 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 399.9 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 149.9 | 4.00× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 421.0 | 105.0 | 4.01× faster |
| full | 3 elements | 537.3 | 134.0 | 4.01× faster |
| Arguments: take wrap | 8 × 3, float64 | 742.8 | 184.7 | 4.02× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,782.3 | 12,374.7 | 4.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| operator.matmul | 3 elements | 497.3 | 122.8 | 4.05× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 538.3 | 132.7 | 4.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 721.5 | 177.3 | 4.07× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 427.8 | 105.0 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 852.7 | 209.0 | 4.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,418.4 | 837.5 | 4.08× faster |
| hypot | 1,024 elements | 3,077.6 | 753.9 | 4.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 722.7 | 177.0 | 4.08× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 465.5 | 114.0 | 4.08× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,100.0 | 4.09× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,595.3 | 388.8 | 4.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,252.7 | 304.7 | 4.11× faster |
| where | 3 elements | 537.7 | 130.6 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 399.9 | 4.13× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,486.5 | 360.0 | 4.13× faster |
| rad2deg | 1,024 elements | 1,272.0 | 307.9 | 4.13× faster |
| repeat | 3 elements | 600.7 | 145.3 | 4.13× faster |
| degrees | 1,024 elements | 1,265.5 | 306.0 | 4.14× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.2 | 304.2 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 723.2 | 174.5 | 4.14× faster |
| searchsorted | 3 elements | 642.7 | 154.8 | 4.15× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,574.4 | 3,023.9 | 4.16× faster |
| around | 1,024 elements | 881.8 | 212.0 | 4.16× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,462.5 | 9,946.0 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 867.0 | 207.7 | 4.17× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,652.8 | 2,311.5 | 4.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,382.0 | 569.5 | 4.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,270.7 | 780.9 | 4.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,275.0 | 780.5 | 4.20× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 37,558.5 | 8,944.5 | 4.20× faster |
| cumsum | 1,024 elements | 4,268.7 | 1,012.3 | 4.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 412.0 | 97.7 | 4.22× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,963.5 | 14,637.2 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,554.3 | 599.6 | 4.26× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 405.2 | 94.8 | 4.27× faster |
| broadcast shapes | 1,024 elements | 843.5 | 197.3 | 4.28× faster |
| meshgrid | two 32-element vectors | 7,419.0 | 1,732.5 | 4.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,717.2 | 634.4 | 4.28× faster |
| Arguments: index range | 8 × 3, float64 | 1,210.5 | 282.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| Array method: mean | 1,024 elements | 1,548.3 | 361.0 | 4.29× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 405.7 | 94.5 | 4.29× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 420.8 | 97.8 | 4.30× faster |
| vecdot | 1,024 elements | 976.5 | 225.7 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,603.1 | 601.6 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,608.6 | 602.3 | 4.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| argsort | 64 × 64, bool, strided axis 0 | 31,298.7 | 7,218.5 | 4.34× faster |
| integer true divide | 1,024 elements, int64 | 1,783.2 | 410.0 | 4.35× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 659.3 | 151.5 | 4.35× faster |
| integer divide | 1,024 elements, int64 | 1,687.6 | 387.5 | 4.36× faster |
| Output reuse: argmin | 8 × 3, float64 | 636.5 | 146.0 | 4.36× faster |
| broadcast shapes | 3 elements | 842.3 | 193.0 | 4.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,670.0 | 1,070.0 | 4.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,387.5 | 546.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 370.0 | 4.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,613.0 | 367.5 | 4.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,645.0 | 1,057.3 | 4.39× faster |
| Array protocol: contains | 1,024 int64 elements | 1,161.9 | 263.0 | 4.42× faster |
| 2D vector cross product | pre-existing rows | 331.8 | 75.1 | 4.42× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,729.8 | 391.5 | 4.42× faster |
| interp.unordered | 1,024 elements | 46,183.8 | 10,446.0 | 4.42× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,837.0 | 415.3 | 4.42× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,738.7 | 393.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: right shift | 8 × 3, int64 | 409.7 | 92.5 | 4.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,478.0 | 333.0 | 4.44× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,863.5 | 10,107.7 | 4.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 623.0 | 140.2 | 4.44× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,569.0 | 1,027.3 | 4.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 407.7 | 91.5 | 4.46× faster |
| ptp | 1,024 elements | 1,656.3 | 370.0 | 4.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,558.2 | 794.5 | 4.48× faster |
| round | 1,024 elements | 822.6 | 183.4 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,375.0 | 306.3 | 4.49× faster |
| Array method: any | 1,024 elements | 1,253.2 | 279.0 | 4.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,085.0 | 9,777.5 | 4.51× faster |
| take | 3 elements | 625.7 | 138.5 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,337.5 | 295.3 | 4.53× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 11,036.6 | 2,436.4 | 4.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 549.9 | 4.55× faster |
| moveaxis | 1 × 3 | 1,733.2 | 380.0 | 4.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 706.6 | 154.7 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,308.5 | 284.8 | 4.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 460.0 | 4.63× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,410.0 | 6,750.0 | 4.65× faster |
| inner | 3 elements | 517.7 | 111.2 | 4.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,799.9 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,700.8 | 364.3 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,396.7 | 727.3 | 4.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,349.2 | 714.8 | 4.69× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,831.8 | 390.7 | 4.69× faster |
| Array method: sum | 3 elements | 381.0 | 81.2 | 4.69× faster |
| Arguments: fromiter count | 512 Python integers | 6,760.0 | 1,440.0 | 4.69× faster |
| argsort | 3 elements, non-monotonic | 756.2 | 161.0 | 4.70× faster |
| around | 3 elements | 652.5 | 138.7 | 4.70× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,240.2 | 263.3 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,674.5 | 779.7 | 4.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,627.3 | 557.4 | 4.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,299.9 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 309.4 | 65.6 | 4.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,842.6 | 601.6 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,338.7 | 494.5 | 4.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,630.0 | 1,190.0 | 4.73× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,700.0 | 6,900.0 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 831.2 | 175.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,899.9 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 311.7 | 65.6 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 306.2 | 64.1 | 4.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 14,128.5 | 2,945.3 | 4.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 749.9 | 4.80× faster |
| argmax | 3 elements | 685.0 | 142.5 | 4.81× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,654.8 | 344.0 | 4.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,725.0 | 1,190.0 | 4.81× faster |
| moveaxis | 16 × 64 | 1,729.8 | 359.5 | 4.81× faster |
| indices | 32 × 32 | 2,478.0 | 513.5 | 4.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 460.0 | 4.83× faster |
| argmin | 3 elements | 691.0 | 142.5 | 4.85× faster |
| hstack | 1,024 elements | 1,590.4 | 327.6 | 4.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,012.9 | 208.6 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,359.0 | 279.7 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,006.3 | 207.0 | 4.86× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,819.7 | 374.2 | 4.86× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,291.7 | 1,291.0 | 4.87× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,000.0 | 6,140.0 | 4.89× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.0 | 760.0 | 4.89× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,812.5 | 574.5 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,301.2 | 264.8 | 4.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,393.5 | 690.3 | 4.92× faster |
| broadcast to | 3 elements | 1,483.5 | 301.3 | 4.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 871.1 | 176.6 | 4.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 450.0 | 4.93× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 150.0 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,546.5 | 515.0 | 4.94× faster |
| fromiter | 1,024 elements | 13,752.5 | 2,779.8 | 4.95× faster |
| broadcast to | 1,024 elements | 1,492.8 | 301.0 | 4.96× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.2 | 514.0 | 4.96× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,875.0 | 5,215.0 | 4.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 393.5 | 79.0 | 4.98× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,253.9 | 251.6 | 4.98× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,315.2 | 263.3 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,499.9 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,499.9 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 310.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,355.0 | 5,860.0 | 5.01× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,570.0 | 5,300.0 | 5.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,419.9 | 681.2 | 5.02× faster |
| argwhere | 1,024 elements | 4,177.4 | 832.0 | 5.02× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,040.0 | 600.0 | 5.07× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,640.0 | 5,250.0 | 5.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,435.8 | 282.8 | 5.08× faster |
| sum | 1,024 elements | 1,092.2 | 215.0 | 5.08× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,436.5 | 281.5 | 5.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,702.7 | 2,682.0 | 5.11× faster |
| array | 1,024 elements | 22,940.0 | 4,473.2 | 5.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,965.0 | 5,250.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| stack | 3 elements | 1,416.8 | 275.3 | 5.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 435.0 | 5.15× faster |
| amax | 1,024 elements | 976.6 | 189.3 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,609.8 | 311.5 | 5.17× faster |
| zeros like | 1,024 elements | 876.7 | 169.4 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,865.0 | 4,960.0 | 5.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,339.1 | 1,021.5 | 5.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 878.1 | 168.0 | 5.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,555.0 | 1,060.0 | 5.24× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,819.9 | 2,634.8 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| nonzero | 1,024 elements | 2,967.8 | 564.8 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 884.0 | 168.0 | 5.26× faster |
| zeros like: dtype=float | 512 elements | 895.0 | 170.0 | 5.26× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,595.0 | 302.2 | 5.28× faster |
| round | 3 elements | 595.4 | 112.6 | 5.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,341.4 | 631.6 | 5.29× faster |
| zeros like: dtype=int | 512 elements | 900.0 | 170.0 | 5.29× faster |
| amin | 1,024 elements | 994.6 | 187.7 | 5.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,560.0 | 5,000.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,599.9 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| flatnonzero | 1,024 elements | 3,324.5 | 621.0 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,790.0 | 5,000.0 | 5.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,351.3 | 251.5 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,150.0 | 400.0 | 5.38× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,845.0 | 343.2 | 5.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,320.0 | 430.0 | 5.40× faster |
| dot | 3 elements | 407.6 | 75.4 | 5.41× faster |
| 3D vector dot product | pre-existing rows | 385.9 | 71.3 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,799.6 | 2,547.3 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 350.0 | 5.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,837.5 | 2,539.8 | 5.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,085.0 | 4,970.0 | 5.45× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,859.2 | 1,256.3 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,881.6 | 2,542.2 | 5.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,012.5 | 551.2 | 5.47× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,750.0 | 320.0 | 5.47× faster |
| Array method: mean | 3 elements | 1,331.2 | 243.0 | 5.48× faster |
| expand dims | 3 elements | 1,045.5 | 190.2 | 5.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,618.4 | 1,021.9 | 5.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,365.0 | 430.0 | 5.50× faster |
| Output reuse: var | 512 × 3, float64 | 13,058.2 | 2,373.5 | 5.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,140.6 | 568.8 | 5.52× faster |
| take | 1,024 elements | 2,574.5 | 465.5 | 5.53× faster |
| interp | 1,024 elements | 4,832.0 | 872.0 | 5.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,177.3 | 573.0 | 5.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,550.0 | 1,000.0 | 5.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 854.7 | 153.9 | 5.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| Output reuse: std | 512 × 3, float64 | 13,661.0 | 2,458.5 | 5.56× faster |
| expand dims | 1,024 elements | 1,063.0 | 191.3 | 5.56× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 140.0 | 5.57× faster |
| Output reuse: stack | 8 × 3, float64 | 1,573.0 | 282.3 | 5.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,995.5 | 1,791.3 | 5.58× faster |
| unique: return index | 512 elements | 12,975.0 | 2,325.0 | 5.58× faster |
| 2D vector dot product | pre-existing rows | 391.8 | 70.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| fabs | 1,024 elements | 1,633.5 | 291.0 | 5.61× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,855.0 | 330.0 | 5.62× faster |
| meshgrid | two 3-element vectors | 6,767.3 | 1,203.3 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,306.2 | 2,542.2 | 5.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,745.0 | 310.0 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 15,112.5 | 2,684.0 | 5.63× faster |
| split | 1,024 elements | 4,334.0 | 768.5 | 5.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,409.4 | 2,552.3 | 5.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 865.2 | 153.1 | 5.65× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 468.7 | 82.8 | 5.66× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,174.2 | 2,503.9 | 5.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,099.9 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,099.9 | 900.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 460.9 | 81.3 | 5.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 465.6 | 82.0 | 5.68× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,477.7 | 788.0 | 5.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 463.3 | 81.3 | 5.70× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 464.1 | 81.3 | 5.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 464.1 | 81.3 | 5.71× faster |
| Output reuse: amax | 8 × 3, float64 | 1,256.7 | 219.7 | 5.72× faster |
| array split | 1,024 elements | 3,881.0 | 677.7 | 5.73× faster |
| Output reuse: stack | 512 × 3, float64 | 4,413.5 | 770.5 | 5.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,921.5 | 1,030.1 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 400.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 849.9 | 5.77× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,820.0 | 488.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| Output reuse: amin | 8 × 3, float64 | 1,248.2 | 215.0 | 5.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,490.0 | 600.0 | 5.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,575.8 | 2,504.7 | 5.82× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 508,102.0 | 87,233.5 | 5.82× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 100,697.3 | 17,272.5 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 300.0 | 5.83× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,613.3 | 2,502.3 | 5.84× faster |
| zeros like: dtype=int | 8 elements | 760.0 | 130.0 | 5.85× faster |
| Arguments: var correction | 512 × 3, float64 | 13,230.0 | 2,260.0 | 5.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 15,090.6 | 2,572.7 | 5.87× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,330.0 | 2,270.0 | 5.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,468.0 | 758.3 | 5.89× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,180.0 | 2,230.0 | 5.91× faster |
| split | 3 elements | 3,901.2 | 659.0 | 5.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,255.0 | 380.0 | 5.93× faster |
| array split | 3 elements | 3,371.2 | 566.7 | 5.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,785.0 | 300.0 | 5.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,014.8 | 170.3 | 5.96× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,299.6 | 218.0 | 5.96× faster |
| argmin | 1,024 elements | 1,206.5 | 202.0 | 5.97× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,920.0 | 2,330.0 | 5.97× faster |
| searchsorted | 1,024 elements | 9,514.7 | 1,590.8 | 5.98× faster |
| Arguments: std correction | 512 × 3, float64 | 13,830.0 | 2,310.0 | 5.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| radians | 1,024 elements | 1,206.2 | 200.4 | 6.02× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,870.8 | 1,639.0 | 6.02× faster |
| ones like | 3 elements | 826.8 | 137.2 | 6.03× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,713.5 | 284.2 | 6.03× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,721.5 | 284.3 | 6.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,240.0 | 535.0 | 6.06× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,711.0 | 2,427.0 | 6.06× faster |
| Arguments: interp period | 8 elements | 5,822.8 | 960.2 | 6.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 420.0 | 6.07× faster |
| bincount | 1,024 elements | 1,561.5 | 257.0 | 6.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,643.5 | 597.0 | 6.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 180.0 | 6.11× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,427.8 | 3,015.0 | 6.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,529.7 | 413.0 | 6.13× faster |
| isneginf | 1,024 elements | 1,367.7 | 222.8 | 6.14× faster |
| cumsum | 3 elements | 916.5 | 148.0 | 6.19× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 452.2 | 73.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 380.0 | 6.21× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 480.5 | 77.0 | 6.24× faster |
| random.randint | 1,024 elements | 8,024.0 | 1,285.8 | 6.24× faster |
| deg2rad | 1,024 elements | 1,265.1 | 202.7 | 6.24× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.5 | 176.0 | 6.25× faster |
| diagflat | 32 elements | 2,548.8 | 407.2 | 6.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,478.5 | 554.7 | 6.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,169.1 | 505.1 | 6.27× faster |
| ones | 3 elements | 535.7 | 84.9 | 6.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,515.0 | 2,300.0 | 6.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.5 | 176.5 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 381.3 | 60.2 | 6.33× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 46,239.2 | 7,271.5 | 6.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 390.6 | 60.9 | 6.41× faster |
| random.uniform | 3 elements | 1,156.0 | 178.5 | 6.48× faster |
| outer | 3 elements | 1,161.0 | 179.2 | 6.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 172,072.5 | 26,427.0 | 6.51× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 400.0 | 60.9 | 6.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 700.0 | 6.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 700.0 | 6.57× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 941.0 | 143.0 | 6.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 560.0 | 6.61× faster |
| mean | 1,024 elements | 1,829.3 | 276.0 | 6.63× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,534.5 | 230.5 | 6.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,050.0 | 600.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| any | 3 elements | 1,161.3 | 172.0 | 6.75× faster |
| 3D vector squared length | pre-existing rows | 437.0 | 64.5 | 6.78× faster |
| isneginf | 3 elements | 912.5 | 134.5 | 6.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,548.8 | 522.7 | 6.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,193.4 | 470.3 | 6.79× faster |
| squared length | 3 elements | 425.7 | 62.3 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,665.0 | 2,430.0 | 6.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 880.2 | 127.8 | 6.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,699.3 | 1,986.7 | 6.90× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,262.0 | 182.7 | 6.91× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 549.0 | 79.0 | 6.95× faster |
| unique: return index | 8 elements | 2,850.0 | 410.0 | 6.95× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: round | 8 × 3, float64 | 582.0 | 83.0 | 7.01× faster |
| interp.periodic | 3 elements | 5,825.8 | 830.2 | 7.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,612.7 | 229.5 | 7.03× faster |
| prod | 3 elements | 911.5 | 129.5 | 7.04× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,590.0 | 1,220.0 | 7.04× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,199.3 | 170.0 | 7.05× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,818.2 | 255.3 | 7.12× faster |
| Output reuse: sum | 8 × 3, float64 | 1,151.3 | 161.5 | 7.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 700.0 | 7.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 700.0 | 7.14× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,740.0 | 1,220.0 | 7.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,010.0 | 140.0 | 7.21× faster |
| Arguments: index memoryview | 8 × 3, float64 | 891.8 | 123.5 | 7.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,711.7 | 375.0 | 7.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,784.7 | 6,853.3 | 7.26× faster |
| ptp | 3 elements | 1,444.2 | 198.8 | 7.26× faster |
| diagflat | 3 elements | 2,378.7 | 327.0 | 7.27× faster |
| 2D vector squared length | pre-existing rows | 446.7 | 61.4 | 7.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,545.7 | 486.7 | 7.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 390.0 | 7.33× faster |
| sort | 64 × 64, bool, strided axis 0 | 31,501.5 | 4,290.5 | 7.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,176.5 | 160.2 | 7.34× faster |
| hstack | 3 elements | 1,073.9 | 145.7 | 7.37× faster |
| Output reuse: logical or | 8 × 3, float64 | 866.5 | 117.3 | 7.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| indices | 2 × 2 | 1,627.7 | 219.7 | 7.41× faster |
| clip | 3 elements | 1,240.7 | 167.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| tile | 1,024 elements | 2,311.0 | 310.7 | 7.44× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,257.5 | 168.7 | 7.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,071.3 | 143.2 | 7.48× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,534.7 | 1,540.5 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,250.0 | 300.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| var | 1,024 elements | 5,568.0 | 739.8 | 7.53× faster |
| linspace: dtype=int64 | 8 samples | 3,410.0 | 450.0 | 7.58× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,097.5 | 144.8 | 7.58× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 340.0 | 7.59× faster |
| unique: return index, return counts, return inverse | 512 elements | 22,390.0 | 2,950.0 | 7.59× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 370.0 | 7.59× faster |
| zeros like | 3 elements | 728.5 | 95.7 | 7.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,800.0 | 1,550.0 | 7.61× faster |
| isposinf | 1,024 elements | 1,725.0 | 226.2 | 7.63× faster |
| Output reuse: logical xor | 8 × 3, float64 | 862.8 | 113.0 | 7.64× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,050.8 | 137.5 | 7.64× faster |
| std | 1,024 elements | 5,967.5 | 774.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,223.5 | 158.5 | 7.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| cumprod | 3 elements | 854.8 | 110.0 | 7.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 370.0 | 7.81× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,274.5 | 290.5 | 7.83× faster |
| Arguments: unique options | 512 elements | 20,270.0 | 2,575.0 | 7.87× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 324,838.0 | 41,159.0 | 7.89× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,610.0 | 330.0 | 7.91× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,069.0 | 135.0 | 7.92× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,190.0 | 150.0 | 7.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,999.9 | 500.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 160.0 | 8.12× faster |
| sum | 128 values, packed bool | 1,242.7 | 151.7 | 8.19× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,365.0 | 165.5 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| amin | 3 elements | 857.9 | 103.7 | 8.27× faster |
| Array method: all | 3 elements | 661.4 | 79.8 | 8.29× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,264.2 | 273.0 | 8.29× faster |
| isposinf | 3 elements | 1,174.0 | 141.5 | 8.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,154.3 | 138.7 | 8.32× faster |
| Output reuse: all | 8 × 3, float64 | 1,153.3 | 137.7 | 8.38× faster |
| sum | 3 elements | 884.7 | 103.9 | 8.51× faster |
| Output reuse: take | 8 × 3, float64 | 989.7 | 115.5 | 8.57× faster |
| amax | 3 elements | 898.0 | 104.2 | 8.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 550.0 | 8.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| linspace: endpoint=False | 8 samples | 2,520.0 | 290.0 | 8.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.1 | 800.0 | 8.75× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,560.0 | 178.2 | 8.75× faster |
| linspace: dtype=bool | 8 samples | 3,160.0 | 360.0 | 8.78× faster |
| squared length | 16,384 values, stepped bool | 5,133.2 | 583.0 | 8.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,015.0 | 1,590.0 | 8.81× faster |
| linspace: retstep=True | 8 samples | 2,740.0 | 310.0 | 8.84× faster |
| 3D vector squared distance | pre-existing rows | 666.6 | 75.2 | 8.86× faster |
| 2D vector distance | pre-existing rows | 1,078.4 | 120.8 | 8.93× faster |
| linspace | 1,024 elements | 3,171.4 | 354.7 | 8.94× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,240.0 | 250.0 | 8.96× faster |
| distance | 3 elements | 1,089.9 | 121.1 | 9.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,056.0 | 117.3 | 9.00× faster |
| squared distance | 3 elements | 677.2 | 75.2 | 9.01× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,764.5 | 195.3 | 9.03× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,945.7 | 1,319.7 | 9.05× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,260.0 | 245.0 | 9.22× faster |
| any | 1,024 elements | 1,628.3 | 176.5 | 9.23× faster |
| Output reuse: take | 512 × 3, float64 | 3,423.0 | 370.8 | 9.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 683.7 | 73.4 | 9.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 3D vector distance | pre-existing rows | 1,089.0 | 116.1 | 9.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| roll | 1,024 elements | 4,058.0 | 428.0 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| Output reuse: clip | 8 × 3, float64 | 1,227.8 | 129.0 | 9.52× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,736.7 | 181.5 | 9.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,766.4 | 184.4 | 9.58× faster |
| 3D vector length (norm) | pre-existing rows | 781.4 | 81.3 | 9.61× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,498.7 | 155.8 | 9.62× faster |
| all | 3 elements | 1,085.4 | 112.2 | 9.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,360.0 | 860.0 | 9.72× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.3 | 440.5 | 9.79× faster |
| random.randint | 3 elements | 2,402.2 | 244.3 | 9.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.1 | 700.0 | 9.86× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,756.2 | 178.0 | 9.87× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,265.0 | 330.0 | 9.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,714.7 | 173.0 | 9.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 500.0 | 10.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,058.0 | 205.8 | 10.00× faster |
| mean | 3 elements | 1,653.8 | 165.0 | 10.02× faster |
| linalg.norm | 3 elements | 776.5 | 77.1 | 10.07× faster |
| linalg.det | 3 × 3 | 1,457.2 | 143.4 | 10.16× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,667.2 | 163.3 | 10.21× faster |
| 2D vector length (norm) | pre-existing rows | 774.3 | 75.7 | 10.23× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,694.0 | 165.0 | 10.27× faster |
| Output reuse: all | 512 × 3, float64 | 4,602.8 | 446.0 | 10.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.1 | 700.0 | 10.43× faster |
| determinant | 3 × 3 | 1,420.1 | 135.9 | 10.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,696.3 | 159.5 | 10.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,199.9 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 819.5 | 76.0 | 10.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,370.0 | 1,220.0 | 10.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,375.0 | 1,120.0 | 11.05× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 140.0 | 11.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,440.0 | 1,120.0 | 11.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 249.9 | 11.20× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,335.2 | 1,100.5 | 11.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,275.4 | 199.2 | 11.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 300.0 | 11.50× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,977.3 | 432.5 | 11.51× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,422.3 | 989.2 | 11.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,298.8 | 198.4 | 11.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 12,960.0 | 1,100.0 | 11.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 550.0 | 11.82× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,740.0 | 985.0 | 11.92× faster |
| tile | 3 elements | 1,742.0 | 145.7 | 11.96× faster |
| argwhere | 3 elements | 1,346.9 | 112.5 | 11.97× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,930.5 | 242.8 | 12.07× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,469.7 | 121.2 | 12.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,299.9 | 600.0 | 12.17× faster |
| nanmax | 3 elements, finite/NaN | 1,628.0 | 133.5 | 12.19× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,020.8 | 165.3 | 12.23× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 500.0 | 12.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,918.8 | 155.9 | 12.31× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 160.0 | 12.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,161.3 | 171.1 | 12.63× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,635.0 | 2,095.0 | 12.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,680.0 | 2,090.0 | 12.77× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 109,128.5 | 8,507.2 | 12.83× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,815.3 | 140.8 | 12.89× faster |
| nanmin | 3 elements, finite/NaN | 1,645.0 | 127.3 | 12.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,026.2 | 155.5 | 13.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| Output reuse: mean | 8 × 3, float64 | 2,151.0 | 163.3 | 13.17× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,030.0 | 2,050.0 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,299.9 | 400.0 | 13.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,080.0 | 2,040.0 | 13.27× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,330.0 | 550.0 | 13.33× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,285.4 | 170.2 | 13.43× faster |
| unique: return counts | 8 elements | 4,845.0 | 360.0 | 13.46× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,020.0 | 75.7 | 13.47× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 212,091.5 | 15,693.7 | 13.51× faster |
| linspace | 3 elements | 2,445.1 | 179.2 | 13.64× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,355.0 | 600.0 | 13.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,999.9 | 500.0 | 14.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,134.0 | 365.0 | 14.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| normalize | 3 elements | 1,290.3 | 90.5 | 14.26× faster |
| roll | 3 elements | 3,643.0 | 251.3 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| 3D vector normalization | pre-existing rows | 1,323.0 | 90.9 | 14.55× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,458.3 | 3,987.0 | 14.66× faster |
| Array protocol: contains | 3 int64 elements | 900.6 | 61.1 | 14.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,950.0 | 400.0 | 14.88× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,326.5 | 490.5 | 14.94× faster |
| 2D vector normalization | pre-existing rows | 1,332.5 | 89.2 | 14.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,220.0 | 2,060.0 | 15.16× faster |
| Output reuse: std | 8 × 3, float64 | 5,463.7 | 359.5 | 15.20× faster |
| random.seed | seed value | 1,494.0 | 95.8 | 15.59× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,210.0 | 1,680.0 | 15.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,065.0 | 1,580.0 | 15.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,275.0 | 1,905.0 | 15.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,552.0 | 155.5 | 16.41× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,880.0 | 1,620.0 | 16.59× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,882.5 | 171.7 | 16.79× faster |
| nansum | 3 elements, finite/NaN | 2,311.2 | 137.0 | 16.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,240.0 | 1,960.0 | 16.96× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,050.0 | 1,550.0 | 17.45× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,735.0 | 1,910.0 | 17.66× faster |
| Arguments: unique equal nan | 8 elements | 4,626.0 | 260.0 | 17.79× faster |
| Arguments: unique options | 8 elements | 8,504.5 | 476.5 | 17.85× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,470.0 | 130.5 | 18.93× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,902.8 | 205.5 | 18.99× faster |
| Arguments: var correction | 8 × 3, float64 | 5,222.2 | 273.5 | 19.09× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,957.7 | 198.0 | 19.99× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,613.0 | 280.5 | 20.01× faster |
| sum | 16,384 values, packed bool | 5,965.0 | 288.0 | 20.71× faster |
| Arguments: std correction | 8 × 3, float64 | 5,544.3 | 261.0 | 21.24× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,195.7 | 243.8 | 21.31× faster |
| unique: return counts | 512 elements | 7,175.0 | 330.0 | 21.74× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,035.7 | 818.7 | 22.03× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,605.2 | 254.0 | 22.07× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,507.0 | 247.0 | 22.30× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 25,274.5 | 952.5 | 26.53× faster |
| unique | 1,024 elements | 12,466.0 | 420.1 | 29.67× faster |
| std | 3 elements | 5,086.3 | 168.8 | 30.13× faster |
| unique | 3 elements | 5,000.0 | 163.0 | 30.67× faster |
| isclose | 3 elements | 8,069.8 | 260.8 | 30.94× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,222.5 | 524.0 | 32.87× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,010.0 | 5,330.0 | 35.09× faster |
| var | 3 elements | 4,830.0 | 134.7 | 35.86× faster |
| unique: axis=0, return index | 8 × 2 | 15,000.0 | 410.0 | 36.59× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,395.0 | 520.0 | 37.30× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 161,805.0 | 4,210.0 | 38.43× faster |
| unique: axis=0, return counts | 512 × 2 | 143,590.0 | 3,640.0 | 39.45× faster |
| unique: axis=0, return counts | 8 × 2 | 16,860.0 | 420.0 | 40.14× faster |
| unique: axis=0, return index | 512 × 2 | 152,835.0 | 3,780.0 | 40.43× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 73,805.2 | 1,664.3 | 44.35× faster |
| allclose | 3 elements | 9,452.0 | 189.5 | 49.88× faster |
| 3D vector cross product | pre-existing rows | 9,808.0 | 99.7 | 98.38× faster |
| cross | 3 elements | 10,365.0 | 100.3 | 103.34× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 24,496.7 | 203.2 | 120.55× faster |
| Array protocol: repr | 3 int64 elements | 11,795.0 | 86.4 | 136.52× faster |
| coplanar | 4 points | 12,269.5 | 66.8 | 183.68× faster |
| coplanar | 1,024 points | 780,766.5 | 1,039.5 | 751.10× faster |
| get vector math | Python setting | — | 57.9 | — |
| set vector math | Python setting | — | 53.7 | — |
| vector math | Python setting | — | 857.6 | — |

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
