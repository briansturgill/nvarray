# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-17 20:45 MST on **george2**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2273/2291**
Output reuse at or above 2.0× NumPy: **191/272**
Median nvarray vs NumPy: **3.33× faster** · Average nvarray vs NumPy: **5.54× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,126.8 | 23,557.2 | 1.67× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,041.4 | 23,405.3 | 1.67× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,890.9 | 12,399.2 | 1.57× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,657.8 | 160,010.9 | 1.50× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,753.5 | 159,825.7 | 1.50× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,004.1 | 9,961.6 | 1.42× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,788.4 | 15,718.0 | 1.33× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 8,320.7 | 10,697.5 | 1.29× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 10,102.5 | 11,740.2 | 1.16× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,650.6 | 26,085.9 | 1.15× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,233.0 | 18,216.5 | 1.06× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,767.8 | 9,244.3 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 87.1 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.7 | 86.7 | 1.05× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 9,468.3 | 9,827.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 86.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 86.3 | 1.03× slower |
| log **NumPy wins** | 1,024 elements | 6,128.9 | 6,285.6 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 47.2 | 47.1 | 1.00× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,021.1 | 20,887.6 | 1.01× faster |
| power | 1,024 elements | 16,766.6 | 16,659.7 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,977.7 | 24,795.5 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,433.1 | 26,201.6 | 1.01× faster |
| pow | 1,024 elements | 16,768.7 | 16,621.2 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,846.5 | 40,463.0 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,397.7 | 11,276.9 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,585.7 | 13,433.1 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,744.1 | 12,579.7 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,811.0 | 27,419.0 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,625.0 | 19,340.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.4 | 46.7 | 1.01× faster |
| sinh | 1,024 elements | 13,942.5 | 13,699.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,291.5 | 40,563.5 | 1.02× faster |
| arcsinh | 1,024 elements | 17,060.2 | 16,746.4 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,380.0 | 10,180.4 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,110.5 | 49,094.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,076.3 | 67,623.7 | 1.02× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,894.4 | 8,698.1 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,174.8 | 8,951.4 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,925.0 | 24,305.5 | 1.03× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 883.0 | 859.5 | 1.03× faster |
| log10 | 1,024 elements | 9,410.2 | 9,147.9 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,447.0 | 20,837.0 | 1.03× faster |
| expm1 | 1,024 elements | 7,512.1 | 7,297.2 | 1.03× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,822.0 | 1,769.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,738.5 | 21,084.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,351.5 | 24,559.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,904.0 | 18,312.0 | 1.03× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,597.5 | 1,547.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,577.5 | 48,965.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,455.7 | 9,153.1 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,597.0 | 17,997.5 | 1.03× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 957.0 | 926.0 | 1.03× faster |
| log1p | 1,024 elements | 8,404.0 | 8,123.1 | 1.03× faster |
| arcsin | 1,024 elements | 6,223.1 | 6,014.4 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,907.5 | 16,333.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,729.0 | 20,972.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,002.0 | 18,250.0 | 1.04× faster |
| arccos | 1,024 elements | 6,347.2 | 6,088.7 | 1.04× faster |
| sin | 1,024 elements | 6,790.7 | 6,512.1 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,103.0 | 21,195.5 | 1.04× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,615.6 | 8,245.8 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,921.5 | 17,126.5 | 1.05× faster |
| arctan | 1,024 elements | 6,272.8 | 5,992.6 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,098.5 | 20,154.5 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,005.0 | 19,097.0 | 1.05× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,233.0 | 1,176.5 | 1.05× faster |
| arctan2 | 1,024 elements | 16,752.8 | 15,972.9 | 1.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 910.0 | 867.0 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,570.9 | 21,488.7 | 1.05× faster |
| tan | 1,024 elements | 8,109.5 | 7,719.3 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,225.6 | 10,618.0 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,415.3 | 2,281.7 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,715.5 | 59,173.9 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,113.5 | 1,050.0 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,806.8 | 10,189.6 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,177.0 | 18,070.5 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,087.5 | 17,037.5 | 1.06× faster |
| Array method: transpose | 3 elements | 245.2 | 230.1 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,473.5 | 16,393.5 | 1.07× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 724.7 | 679.4 | 1.07× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 940.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 220.1 | 205.4 | 1.07× faster |
| log2 | 1,024 elements | 7,458.0 | 6,944.3 | 1.07× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,351.1 | 36,531.5 | 1.08× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 926.5 | 857.5 | 1.08× faster |
| exp | 1,024 elements | 6,104.0 | 5,640.2 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,947.4 | 12,871.9 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 647.1 | 596.4 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,023.5 | 19,224.0 | 1.09× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 884.5 | 807.0 | 1.10× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,173.3 | 5,619.4 | 1.10× faster |
| sin out | 512 elements | 4,057.0 | 3,686.8 | 1.10× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,625.6 | 9,605.3 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 123.2 | 1.11× faster |
| cos | 1,024 elements | 7,572.5 | 6,830.4 | 1.11× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,691.0 | 19,540.3 | 1.11× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,194.7 | 2,875.8 | 1.11× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.1 | 455.9 | 1.11× faster |
| Array method: tolist | 3 elements | 125.8 | 112.7 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.3 | 111.3 | 1.12× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 492.7 | 440.2 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,599.5 | 19,280.5 | 1.12× faster |
| divmod | 1,024 elements | 10,089.3 | 8,987.5 | 1.12× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.7 | 396.9 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.7 | 124.1 | 1.13× faster |
| Array method: transpose | 1,024 elements | 236.2 | 209.8 | 1.13× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 535.3 | 475.1 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 286.2 | 252.8 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.8 | 122.9 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,714.6 | 2,385.0 | 1.14× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,564.9 | 15,401.8 | 1.14× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 452.5 | 395.9 | 1.14× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 464.4 | 404.6 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.5 | 152.1 | 1.16× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 477.3 | 410.8 | 1.16× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 944.0 | 812.0 | 1.16× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,383.9 | 8,060.9 | 1.16× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 443.1 | 380.5 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 127.8 | 109.4 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.6 | 178.5 | 1.17× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,016.4 | 8,531.8 | 1.17× faster |
| Array method: tobytes | 3 elements | 107.2 | 89.2 | 1.20× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 977.0 | 791.5 | 1.23× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,036.5 | 838.0 | 1.24× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,276.0 | 1,824.0 | 1.25× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,268.5 | 1,806.8 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,108.8 | 2,473.2 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 936.0 | 739.0 | 1.27× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,541.8 | 1,212.5 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,535.0 | 45,841.8 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,128.8 | 50,457.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,053.5 | 1,586.5 | 1.29× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 698.8 | 539.5 | 1.30× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 694.9 | 533.7 | 1.30× faster |
| subtract | 1,024 elements | 704.7 | 534.5 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.9 | 119.6 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,696.9 | 9,613.0 | 1.32× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,382.0 | 5,547.3 | 1.33× faster |
| Array method: reshape | 3 elements | 209.4 | 157.3 | 1.33× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 580.0 | 433.1 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,719.7 | 9,496.2 | 1.34× faster |
| square | 3 elements | 385.0 | 287.1 | 1.34× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 585.9 | 433.4 | 1.35× faster |
| sqrt | 1,024 elements | 1,160.9 | 856.3 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,146.9 | 1,581.5 | 1.36× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,354.6 | 990.6 | 1.37× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.7 | 107.1 | 1.37× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,648.8 | 337,497.8 | 1.37× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,479.7 | 3,258.8 | 1.37× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 671.9 | 488.5 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,683.5 | 1,223.5 | 1.38× faster |
| Array method: all | 1,024 elements | 1,381.8 | 1,002.7 | 1.38× faster |
| Column-major output: add | 16 × 8, float64, transposed | 527.0 | 378.5 | 1.39× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.7 | 237.2 | 1.39× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.7 | 234.4 | 1.40× faster |
| Array method: ravel | 1,024 elements | 141.8 | 100.6 | 1.41× faster |
| Array method: ravel | 3 elements | 141.2 | 100.0 | 1.41× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,956.3 | 15,377.1 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,576.5 | 1,104.0 | 1.43× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 927.2 | 648.0 | 1.43× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 499,810.7 | 348,097.8 | 1.44× faster |
| float64 | scalar 1,024 | 132.0 | 91.4 | 1.44× faster |
| float64 | scalar 3 | 132.3 | 91.5 | 1.45× faster |
| integer operator.subtract | 1,024 elements, int64 | 706.0 | 486.6 | 1.45× faster |
| floor | 1,024 elements | 625.8 | 429.4 | 1.46× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,443.6 | 2,358.4 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,327.0 | 906.5 | 1.46× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,915.6 | 8,791.2 | 1.47× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 18,689.8 | 12,566.6 | 1.49× faster |
| sqrt out | 512 elements | 783.1 | 525.3 | 1.49× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,629.7 | 5,777.3 | 1.49× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 713.6 | 477.5 | 1.49× faster |
| isfinite | 1,024 elements | 619.4 | 413.7 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,485.5 | 989.0 | 1.50× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,694.5 | 5,781.2 | 1.50× faster |
| ceil | 1,024 elements | 631.4 | 419.7 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,467.0 | 974.0 | 1.51× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,798.1 | 5,837.8 | 1.51× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,807.6 | 5,843.4 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,357.7 | 1,559.4 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,358.7 | 1,559.9 | 1.51× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 742.1 | 490.2 | 1.51× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,807.7 | 5,789.8 | 1.52× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,263.4 | 830.4 | 1.52× faster |
| true divide | 1,024 elements | 948.0 | 621.1 | 1.53× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,654.6 | 5,669.1 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,821.3 | 3,151.9 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,403.0 | 910.5 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,916.5 | 3,187.0 | 1.54× faster |
| divide | 1,024 elements | 955.1 | 618.9 | 1.54× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,047.4 | 5,846.9 | 1.55× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,045.8 | 5,840.7 | 1.55× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,910.4 | 5,749.5 | 1.55× faster |
| nvarray | 3 elements | 171.7 | 110.7 | 1.55× faster |
| iterable | 1,024 elements | 129.6 | 83.4 | 1.55× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,413.5 | 909.5 | 1.55× faster |
| iterable | 3 elements | 130.8 | 84.0 | 1.56× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,576.6 | 6,764.8 | 1.56× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,982.3 | 3,819.5 | 1.57× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,972.6 | 5,724.1 | 1.57× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,145.4 | 5,793.4 | 1.58× faster |
| normalize | 1,024 elements | 2,719.7 | 1,721.4 | 1.58× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,424.1 | 4,696.5 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,426.6 | 1,532.2 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 625.5 | 393.6 | 1.59× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,741.5 | 8,615.8 | 1.59× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 616.2 | 386.0 | 1.60× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,157.3 | 3,224.5 | 1.60× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,076.9 | 5,667.0 | 1.60× faster |
| absolute | 1,024 elements | 613.5 | 382.0 | 1.61× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,348.5 | 839.5 | 1.61× faster |
| abs | 1,024 elements | 616.4 | 382.4 | 1.61× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 667.7 | 413.7 | 1.61× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 628.6 | 388.0 | 1.62× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,040.0 | 4,338.7 | 1.62× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,355.9 | 1,449.6 | 1.63× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,771.6 | 6,607.8 | 1.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,045.1 | 1,865.2 | 1.63× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 62,249.5 | 38,129.0 | 1.63× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,232.1 | 12,963.1 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,435.1 | 870.0 | 1.65× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 488.9 | 295.1 | 1.66× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,812.3 | 13,131.1 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,444.6 | 867.8 | 1.66× faster |
| isclose | 128 × 128, strided int64, broadcast column | 72,068.1 | 43,072.1 | 1.67× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,673.4 | 2,191.2 | 1.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,093.4 | 651.7 | 1.68× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 725.9 | 430.0 | 1.69× faster |
| Array method: astype | 1,024 elements | 796.8 | 468.2 | 1.70× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 484.2 | 284.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,510.5 | 885.5 | 1.71× faster |
| Array method: min | 1,024 elements | 741.4 | 434.4 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,142.9 | 1,250.4 | 1.71× faster |
| empty | 3 elements | 167.6 | 97.4 | 1.72× faster |
| random.rand | 1,024 elements | 6,273.6 | 3,640.9 | 1.72× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 155,752.1 | 90,302.5 | 1.72× faster |
| zeros | 1,024 elements | 318.1 | 184.3 | 1.73× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.5 | 269.4 | 1.73× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,193.4 | 5,874.7 | 1.74× faster |
| zeros | 3 elements | 169.5 | 97.6 | 1.74× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,371.9 | 11,715.7 | 1.74× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.3 | 268.7 | 1.74× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,395.0 | 19,165.6 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,521.6 | 872.8 | 1.74× faster |
| add | 3 elements | 378.8 | 217.1 | 1.74× faster |
| greater equal | 1,024 elements | 546.5 | 313.2 | 1.74× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,779.4 | 7,877.4 | 1.75× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,009.4 | 5,719.6 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,520.6 | 868.5 | 1.75× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,867.6 | 5,056.5 | 1.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 856.7 | 487.7 | 1.76× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,715.9 | 5,521.3 | 1.76× faster |
| integer negative | 1,024 elements, int64 | 580.1 | 329.5 | 1.76× faster |
| arcsinh | 3 elements | 411.4 | 233.6 | 1.76× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,792.0 | 7,829.1 | 1.76× faster |
| sinh | 3 elements | 404.0 | 229.1 | 1.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 158,090.5 | 89,593.4 | 1.76× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,759.3 | 7,788.0 | 1.77× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,679.8 | 11,627.2 | 1.78× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 918.5 | 516.1 | 1.78× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,894.1 | 7,784.9 | 1.78× faster |
| size | 1,024 elements | 220.8 | 123.4 | 1.79× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,815.3 | 12,725.2 | 1.79× faster |
| in-place floor divide | 1,024 elements | 2,083.0 | 1,161.5 | 1.79× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 89,954.6 | 50,114.8 | 1.79× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 920.5 | 508.9 | 1.81× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 919.2 | 508.1 | 1.81× faster |
| greater | 1,024 elements | 568.2 | 313.3 | 1.81× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,313.7 | 724.2 | 1.81× faster |
| size | 3 elements | 222.5 | 122.5 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.5 | 696.1 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,270.7 | 696.3 | 1.82× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 568.2 | 311.2 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,576.0 | 1,958.2 | 1.83× faster |
| subtract | 3 elements | 377.6 | 206.4 | 1.83× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,154.6 | 631.1 | 1.83× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,249.3 | 7,237.1 | 1.83× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 700.4 | 382.4 | 1.83× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,196.1 | 20,306.0 | 1.83× faster |
| sin out | 8 elements | 433.6 | 236.6 | 1.83× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,241.9 | 7,225.4 | 1.83× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,304.6 | 7,258.1 | 1.83× faster |
| frombuffer.writable | 3 elements | 243.8 | 132.8 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,347.2 | 733.7 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,595.9 | 1,958.2 | 1.84× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 550.9 | 300.0 | 1.84× faster |
| log1p | 3 elements | 388.2 | 211.2 | 1.84× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,849.7 | 5,357.1 | 1.84× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 594.3 | 322.6 | 1.84× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,876.5 | 55,272.1 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,346.4 | 728.8 | 1.85× faster |
| Column-major output: add | 16 × 8, int64, transposed | 524.2 | 283.7 | 1.85× faster |
| expm1 | 3 elements | 383.6 | 207.5 | 1.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 921.4 | 498.2 | 1.85× faster |
| Arguments: empty like shape | 8 × 3, float64 | 382.3 | 206.6 | 1.85× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 542.6 | 293.0 | 1.85× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,608.5 | 6,265.0 | 1.85× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,498.0 | 808.0 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,454.2 | 7,245.4 | 1.86× faster |
| log10 | 3 elements | 391.5 | 210.8 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,463.0 | 787.0 | 1.86× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,296.9 | 11,455.7 | 1.86× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 76,206.5 | 40,985.7 | 1.86× faster |
| multiply | 3 elements | 378.4 | 203.5 | 1.86× faster |
| empty | 1,024 elements | 217.8 | 117.0 | 1.86× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,272.3 | 1,757.2 | 1.86× faster |
| Array method: max | 1,024 elements | 734.5 | 394.0 | 1.86× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,477.5 | 792.5 | 1.86× faster |
| column stack | 1,024 elements | 2,663.3 | 1,427.8 | 1.87× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 9,965.6 | 5,341.5 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,245.2 | 1,739.3 | 1.87× faster |
| negative | 1,024 elements | 568.5 | 304.0 | 1.87× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 691.4 | 369.0 | 1.87× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,052.7 | 3,761.3 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 249.3 | 132.8 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.9 | 698.1 | 1.88× faster |
| integer operator.negative | 1,024 elements, int64 | 599.2 | 318.2 | 1.88× faster |
| isinf | 1,024 elements | 610.1 | 323.7 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,868.7 | 1,517.6 | 1.89× faster |
| less | 1,024 elements | 592.7 | 313.4 | 1.89× faster |
| log | 3 elements | 380.9 | 201.2 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,321.0 | 696.5 | 1.90× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,282.6 | 676.1 | 1.90× faster |
| arcsin | 3 elements | 382.4 | 201.3 | 1.90× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 434,423.4 | 228,355.2 | 1.90× faster |
| arctan | 3 elements | 383.4 | 201.3 | 1.90× faster |
| log2 | 3 elements | 384.8 | 201.9 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.6 | 741.8 | 1.91× faster |
| nvarray | 1,024 elements | 328.5 | 172.0 | 1.91× faster |
| not equal | 1,024 elements | 548.8 | 287.3 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,393.1 | 729.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,328.8 | 694.7 | 1.91× faster |
| arctan2 | 3 elements | 412.6 | 215.6 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.0 | 694.8 | 1.92× faster |
| where | 1,024 elements | 1,715.6 | 891.1 | 1.93× faster |
| concatenate | 1,024 elements | 1,040.9 | 540.5 | 1.93× faster |
| exp | 3 elements | 382.1 | 198.4 | 1.93× faster |
| signbit | 1,024 elements | 558.4 | 289.9 | 1.93× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,264.5 | 13,109.9 | 1.93× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,005.4 | 12,956.2 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,308.0 | 1,193.5 | 1.93× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 913.1 | 472.1 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,294.5 | 1,703.2 | 1.93× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 515.6 | 265.4 | 1.94× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,065.8 | 5,168.8 | 1.95× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 486.1 | 249.4 | 1.95× faster |
| equal | 1,024 elements | 556.5 | 285.3 | 1.95× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,317.9 | 3,731.8 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,361.2 | 693.6 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,905.3 | 1,988.8 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,916.7 | 1,991.3 | 1.97× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 703.2 | 356.9 | 1.97× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,735.4 | 8,477.7 | 1.97× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 716.6 | 362.7 | 1.98× faster |
| less equal | 1,024 elements | 557.8 | 282.3 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,172.3 | 591.8 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,424.9 | 718.5 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 501.4 | 252.5 | 1.99× faster |
| cumprod | 1,024 elements | 5,176.4 | 2,604.7 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 693.8 | 2.00× faster |
| empty like | 3 elements | 283.9 | 142.2 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,235.9 | 618.2 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 297.4 | 148.7 | 2.00× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 444.5 | 222.1 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,408.1 | 701.7 | 2.01× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 470,389.9 | 233,689.6 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,017.8 | 1,496.2 | 2.02× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 536.2 | 265.4 | 2.02× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,225.6 | 5,060.4 | 2.02× faster |
| Column-major output: square | 16 × 8, float64, transposed | 536.8 | 265.6 | 2.02× faster |
| 3D vector addition | pre-existing rows | 414.1 | 204.8 | 2.02× faster |
| Arguments: empty like shape | 512 × 3, float64 | 434.0 | 214.6 | 2.02× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,948.7 | 37,497.4 | 2.03× faster |
| 2D vector addition | pre-existing rows | 413.4 | 203.7 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.8 | 1,503.0 | 2.03× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,358.5 | 669.2 | 2.03× faster |
| Column-major output: less | 16 × 8, float64, transposed | 575.4 | 282.8 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,853.2 | 1,891.0 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,037.5 | 1,486.6 | 2.04× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 551.6 | 269.6 | 2.05× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 573.7 | 280.4 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,053.9 | 1,492.6 | 2.05× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 628.4 | 306.9 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 445.2 | 217.0 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,065.0 | 1,493.7 | 2.05× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 513.3 | 250.0 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,193.4 | 580.9 | 2.05× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,351.0 | 1,144.0 | 2.06× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 497.8 | 242.2 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,077.8 | 1,492.3 | 2.06× faster |
| interp.periodic | 1,024 elements | 38,127.8 | 18,484.2 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,388.1 | 672.7 | 2.06× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,923.9 | 14,978.3 | 2.06× faster |
| ndim | 1,024 elements | 179.5 | 86.5 | 2.08× faster |
| trunc | 1,024 elements | 693.5 | 334.1 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,384.4 | 666.4 | 2.08× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,047.7 | 17,830.0 | 2.08× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,330.2 | 639.7 | 2.08× faster |
| fmax | 1,024 elements | 790.0 | 379.8 | 2.08× faster |
| frombuffer | 3 elements | 256.9 | 123.3 | 2.08× faster |
| frombuffer | 1,024 elements | 255.7 | 122.7 | 2.08× faster |
| integer mod | 3 elements, int64 | 392.1 | 188.0 | 2.09× faster |
| Output reuse: greater equal | 512 × 3, float64 | 735.4 | 352.6 | 2.09× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,170.9 | 17,820.7 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,180.3 | 565.8 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 425.8 | 204.0 | 2.09× faster |
| integer remainder | 3 elements, int64 | 392.1 | 187.8 | 2.09× faster |
| fmin | 1,024 elements | 770.8 | 368.3 | 2.09× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,440.5 | 14,989.4 | 2.10× faster |
| random.uniform | 1,024 elements | 7,892.0 | 3,757.9 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,248.2 | 594.1 | 2.10× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 569.3 | 270.9 | 2.10× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,366.5 | 7,304.7 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,105.9 | 525.7 | 2.10× faster |
| 3D vector subtraction | pre-existing rows | 409.8 | 194.7 | 2.10× faster |
| ndim | 3 elements | 180.2 | 85.6 | 2.11× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,008.0 | 10,446.9 | 2.11× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,596.6 | 14,975.7 | 2.11× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 641.6 | 303.7 | 2.11× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.2 | 220.7 | 2.12× faster |
| all | 1,024 elements | 2,159.7 | 1,019.7 | 2.12× faster |
| 2D vector subtraction | pre-existing rows | 409.9 | 193.3 | 2.12× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,123.5 | 4,770.4 | 2.12× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,261.1 | 594.1 | 2.12× faster |
| floor divide | 1,024 elements | 9,023.3 | 4,246.1 | 2.13× faster |
| pow | 3 elements | 422.6 | 198.3 | 2.13× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,516.6 | 1,648.4 | 2.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 464.7 | 217.8 | 2.13× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 684.3 | 320.4 | 2.14× faster |
| integer maximum | 1,024 elements, int64 | 753.4 | 352.7 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,146.0 | 1,938.4 | 2.14× faster |
| Output reuse: greater | 512 × 3, float64 | 751.2 | 351.0 | 2.14× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,953.1 | 1,846.7 | 2.14× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 526.2 | 245.8 | 2.14× faster |
| Array method: copy | 3 elements | 248.6 | 116.1 | 2.14× faster |
| 3D vector component-wise multiplication | pre-existing rows | 416.0 | 194.2 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,406.1 | 1,589.3 | 2.14× faster |
| power | 3 elements | 423.3 | 197.4 | 2.14× faster |
| cos | 3 elements | 350.3 | 163.3 | 2.15× faster |
| tan | 3 elements | 349.9 | 163.1 | 2.15× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 19,988.0 | 9,312.3 | 2.15× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 527.3 | 245.6 | 2.15× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 521.9 | 242.9 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,601.6 | 745.0 | 2.15× faster |
| 2D vector component-wise multiplication | pre-existing rows | 415.5 | 193.2 | 2.15× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,848.4 | 35,689.9 | 2.15× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 579.5 | 268.5 | 2.16× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 584.4 | 270.5 | 2.16× faster |
| Arguments: interp period | 512 elements | 16,780.0 | 7,764.4 | 2.16× faster |
| sin | 3 elements | 350.4 | 162.1 | 2.16× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 470.7 | 217.7 | 2.16× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,245.7 | 1,038.1 | 2.16× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 598.1 | 276.3 | 2.16× faster |
| Array method: flatten | 3 elements | 255.2 | 117.8 | 2.17× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,103.2 | 9,276.6 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,068.7 | 492.2 | 2.17× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,115.7 | 5,117.9 | 2.17× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 512.5 | 235.6 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,091.6 | 501.5 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,071.7 | 1,870.1 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,055.3 | 1,402.6 | 2.18× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 602.6 | 276.6 | 2.18× faster |
| rint | 1,024 elements | 672.0 | 308.3 | 2.18× faster |
| Arguments: transpose axes | 8 × 3, float64 | 456.5 | 209.4 | 2.18× faster |
| argmax | 1,024 elements | 1,103.9 | 506.2 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,124.6 | 973.5 | 2.18× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,913.8 | 3,167.4 | 2.18× faster |
| arccos | 3 elements | 344.9 | 158.0 | 2.18× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 480.5 | 219.5 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 393.1 | 179.3 | 2.19× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 808.9 | 368.9 | 2.19× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 944.1 | 430.5 | 2.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,132.0 | 515.9 | 2.19× faster |
| integer less | 1,024 elements, int64 | 659.8 | 300.6 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,258.0 | 1,937.4 | 2.20× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 513.1 | 233.0 | 2.20× faster |
| integer greater | 1,024 elements, int64 | 659.7 | 299.2 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,083.7 | 491.5 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,148.0 | 1,877.2 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 548.1 | 247.9 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,101.6 | 496.1 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,971.8 | 1,338.2 | 2.22× faster |
| searchsorted | 1,024 elements | 13,634.1 | 6,139.3 | 2.22× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 621.9 | 280.0 | 2.22× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 500.4 | 225.0 | 2.22× faster |
| concatenate | 3 elements | 582.4 | 261.0 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,232.0 | 552.1 | 2.23× faster |
| integer less equal | 1,024 elements, int64 | 668.6 | 299.3 | 2.23× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,819.7 | 813.8 | 2.24× faster |
| where(condition): 1d | 8 elements | 376.7 | 168.3 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,121.4 | 500.8 | 2.24× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,792.8 | 3,923.7 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,606.2 | 716.4 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,577.1 | 1,149.1 | 2.24× faster |
| integer add | 1,024 elements, int64 | 699.1 | 311.5 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,893.7 | 1,733.5 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,075.7 | 478.4 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,624.4 | 1,166.3 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,138.3 | 505.7 | 2.25× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 564.6 | 250.8 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,085.6 | 481.9 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,116.8 | 495.7 | 2.25× faster |
| fmin.different | 1,024 elements | 735.7 | 326.2 | 2.26× faster |
| Array method: astype | 3 elements | 319.2 | 141.4 | 2.26× faster |
| squared distance | 1,024 elements | 1,605.4 | 711.1 | 2.26× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,035.4 | 9,314.8 | 2.26× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,081.1 | 478.2 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 594.3 | 262.8 | 2.26× faster |
| integer multiply | 1,024 elements, int64 | 745.9 | 328.2 | 2.27× faster |
| integer greater equal | 1,024 elements, int64 | 680.9 | 299.5 | 2.27× faster |
| operator.divmod | 3 elements | 1,001.7 | 439.7 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,937.2 | 1,728.0 | 2.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 388.1 | 170.3 | 2.28× faster |
| fromiter | 3 elements | 549.5 | 240.7 | 2.28× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 606.6 | 265.4 | 2.29× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,709.6 | 2,052.7 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,305.6 | 2,305.0 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,124.4 | 487.3 | 2.31× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 584.1 | 253.1 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,117.7 | 484.2 | 2.31× faster |
| signbit | 3 elements | 369.5 | 160.0 | 2.31× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 532.7 | 230.6 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,122.0 | 485.6 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,071.0 | 7,813.0 | 2.31× faster |
| nanmax | 1,024 elements, finite/NaN | 2,822.2 | 1,219.1 | 2.31× faster |
| Output reuse: add | 1,024 elements, packed float64 | 760.9 | 328.3 | 2.32× faster |
| reshape | 1,024 elements | 647.0 | 279.0 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 558.1 | 240.6 | 2.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,853.5 | 1,661.0 | 2.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 343.6 | 147.8 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,132.3 | 486.9 | 2.33× faster |
| rint | 3 elements | 366.6 | 157.6 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,156.8 | 496.4 | 2.33× faster |
| integer divmod | 3 elements, int64 | 975.3 | 418.1 | 2.33× faster |
| floor | 3 elements | 346.8 | 148.5 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.9 | 1,959.5 | 2.34× faster |
| atleast 1d | 3 elements | 243.1 | 104.0 | 2.34× faster |
| atleast 1d | 1,024 elements | 243.4 | 104.1 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.8 | 1,963.9 | 2.34× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,931.5 | 1,678.0 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,957.1 | 1,688.7 | 2.34× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,647.8 | 1,129.1 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 980.0 | 417.9 | 2.35× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 446.5 | 190.4 | 2.35× faster |
| sqrt out | 8 elements | 377.2 | 160.7 | 2.35× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 615.1 | 262.0 | 2.35× faster |
| Array method: flatten | 1,024 elements | 431.6 | 183.8 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,138.8 | 484.2 | 2.35× faster |
| Arguments: fromiter count | 8 Python integers | 691.5 | 294.0 | 2.35× faster |
| Arguments: bincount weights | 8 elements | 497.5 | 211.3 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,303.0 | 7,767.0 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,158.8 | 491.3 | 2.36× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 546.8 | 231.8 | 2.36× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 550.8 | 233.4 | 2.36× faster |
| radians | 3 elements | 335.1 | 141.9 | 2.36× faster |
| transpose | 16 × 64 | 370.3 | 156.8 | 2.36× faster |
| Output reuse: subtract | 8 × 3, float64 | 560.5 | 237.2 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.0 | 480.8 | 2.36× faster |
| integer minimum | 1,024 elements, int64 | 787.3 | 332.9 | 2.36× faster |
| isclose | 128 × 128, strided float64, broadcast column | 67,098.5 | 28,370.1 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,199.8 | 1,351.5 | 2.37× faster |
| integer operator.add | 1,024 elements, int64 | 710.3 | 299.9 | 2.37× faster |
| add | 1,024 elements | 744.3 | 314.1 | 2.37× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 568.8 | 239.9 | 2.37× faster |
| transpose | 1 × 3 | 371.3 | 156.3 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,158.0 | 487.4 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 695.7 | 292.8 | 2.38× faster |
| Output reuse: equal | 512 × 3, float64 | 733.7 | 308.6 | 2.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 558.3 | 234.8 | 2.38× faster |
| hypot | 3 elements | 385.1 | 161.9 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,649.6 | 1,952.6 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,102.7 | 462.5 | 2.38× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,393.8 | 1,003.4 | 2.39× faster |
| integer operator.less | 1,024 elements, int64 | 698.1 | 292.4 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.4 | 480.8 | 2.39× faster |
| deg2rad | 3 elements | 334.3 | 139.8 | 2.39× faster |
| integer abs | 1,024 elements, int64 | 620.8 | 259.6 | 2.39× faster |
| empty like | 1,024 elements | 340.8 | 142.5 | 2.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 696.8 | 291.3 | 2.39× faster |
| Output reuse: not equal | 512 × 3, float64 | 734.7 | 306.9 | 2.39× faster |
| Output reuse: less | 512 × 3, float64 | 730.2 | 305.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,006.0 | 7,938.5 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 621.3 | 259.4 | 2.40× faster |
| Output reuse: less equal | 512 × 3, float64 | 728.3 | 303.4 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,104.3 | 459.8 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,471.0 | 7,273.0 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,992.5 | 1,660.5 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,207.6 | 502.0 | 2.41× faster |
| Column-major output: add | 128 × 256, float64, transposed | 18,980.2 | 7,882.6 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,155.9 | 479.9 | 2.41× faster |
| rad2deg | 3 elements | 335.2 | 139.1 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,715.6 | 1,955.6 | 2.41× faster |
| allclose | 128 × 128, strided float64, broadcast column | 69,442.6 | 28,738.7 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,186.5 | 490.8 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,038.0 | 7,873.5 | 2.42× faster |
| degrees | 3 elements | 336.7 | 139.2 | 2.42× faster |
| ceil | 3 elements | 348.9 | 144.2 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 981.7 | 405.6 | 2.42× faster |
| Arguments: astype dtype | 8 × 3, float64 | 346.0 | 142.8 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,140.6 | 470.2 | 2.43× faster |
| isfinite | 3 elements | 383.8 | 157.7 | 2.43× faster |
| isscalar | 1,024 elements | 687.1 | 282.3 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 562.0 | 230.9 | 2.43× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 18,746.6 | 7,701.0 | 2.43× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 810.2 | 332.6 | 2.44× faster |
| isnan | 3 elements | 384.8 | 157.6 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,496.5 | 1,430.6 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,971.0 | 1,624.0 | 2.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 917.7 | 375.3 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,186.8 | 485.0 | 2.45× faster |
| multiply | 1,024 elements | 721.7 | 294.9 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 421.2 | 172.1 | 2.45× faster |
| integer operator.less equal | 1,024 elements, int64 | 716.2 | 292.6 | 2.45× faster |
| isscalar | 3 elements | 686.1 | 280.2 | 2.45× faster |
| isinf | 3 elements | 388.5 | 158.5 | 2.45× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 692.5 | 282.3 | 2.45× faster |
| interp.unordered | 3 elements | 805.9 | 328.4 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,282.0 | 522.1 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,521.9 | 1,434.0 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 418.9 | 170.5 | 2.46× faster |
| Array method: copy | 1,024 elements | 432.0 | 175.7 | 2.46× faster |
| atleast 2d | 1,024 elements | 470.8 | 191.4 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,127.7 | 458.3 | 2.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 523.3 | 212.5 | 2.46× faster |
| integer equal | 1,024 elements, int64 | 592.6 | 240.2 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,807.0 | 7,215.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,910.5 | 7,247.0 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,162.4 | 469.2 | 2.48× faster |
| isnan | 1,024 elements | 586.6 | 236.4 | 2.48× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 18,737.4 | 7,549.7 | 2.48× faster |
| atleast 2d | 3 elements | 472.3 | 190.2 | 2.48× faster |
| result type | 3 elements | 183.2 | 73.7 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,069.2 | 429.4 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.3 | 457.9 | 2.49× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 516.1 | 207.2 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,511.5 | 7,424.0 | 2.49× faster |
| logical and | 3 elements | 382.3 | 153.3 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,153.5 | 7,273.0 | 2.50× faster |
| logical and | 1,024 elements | 1,605.3 | 642.8 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,168.8 | 468.0 | 2.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,085.1 | 434.3 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,168.0 | 3,669.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.1 | 459.0 | 2.50× faster |
| result type | 1,024 elements | 183.3 | 73.2 | 2.50× faster |
| reshape | 3 elements | 649.9 | 259.4 | 2.51× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,809.6 | 6,707.9 | 2.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,433.0 | 571.7 | 2.51× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,590.5 | 634.5 | 2.51× faster |
| diagonal | 1 × 3 | 599.8 | 239.1 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,220.5 | 1,681.5 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 627.5 | 250.0 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,817.0 | 6,699.4 | 2.51× faster |
| trunc | 3 elements | 385.7 | 153.6 | 2.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,152.8 | 458.6 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,081.8 | 429.6 | 2.52× faster |
| minimum | 1,024 elements | 670.5 | 265.9 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,565.0 | 1,409.4 | 2.53× faster |
| Output reuse: add | 32,768 elements, packed float64 | 17,205.9 | 6,801.0 | 2.53× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,859.5 | 735.0 | 2.53× faster |
| shape | 1,024 elements | 211.3 | 83.5 | 2.53× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 750.9 | 296.2 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,236.4 | 487.3 | 2.54× faster |
| frombuffer.offset | 3 elements | 481.6 | 189.8 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 896.0 | 353.1 | 2.54× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 402.6 | 158.6 | 2.54× faster |
| nanmin | 1,024 elements, finite/NaN | 2,765.9 | 1,089.5 | 2.54× faster |
| 3D vector component-wise division | pre-existing rows | 399.6 | 157.4 | 2.54× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,837.9 | 10,963.6 | 2.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,922.6 | 1,543.7 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,079.6 | 1,211.5 | 2.54× faster |
| frombuffer.offset | 1,024 elements | 481.5 | 189.4 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,198.5 | 471.3 | 2.54× faster |
| copysign | 3 elements | 413.1 | 162.4 | 2.54× faster |
| shape | 3 elements | 211.5 | 83.1 | 2.55× faster |
| bitwise not | 3 elements | 337.7 | 132.6 | 2.55× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,008.6 | 395.9 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,517.2 | 2,165.6 | 2.55× faster |
| invert | 3 elements | 337.6 | 132.5 | 2.55× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,588.6 | 8,862.8 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,354.0 | 2,099.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.2 | 352.8 | 2.55× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 879.9 | 344.7 | 2.55× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,464.5 | 8,797.9 | 2.55× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,297.2 | 898.9 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,594.5 | 7,273.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,535.8 | 2,164.1 | 2.56× faster |
| bitwise invert | 3 elements | 338.3 | 132.2 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.9 | 430.1 | 2.56× faster |
| Output reuse: isnan | 512 × 3, float64 | 578.1 | 225.8 | 2.56× faster |
| interp | 3 elements | 820.0 | 319.9 | 2.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,126.5 | 1,999.8 | 2.56× faster |
| diagonal | 32 × 32 | 613.5 | 239.3 | 2.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,535.7 | 6,448.6 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,616.5 | 3,745.5 | 2.57× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 13,956.8 | 5,429.2 | 2.57× faster |
| maximum | 1,024 elements | 669.3 | 260.1 | 2.57× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 892.4 | 346.8 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,603.7 | 1,399.4 | 2.58× faster |
| count nonzero | 16,384 values, packed bool | 1,027.4 | 398.1 | 2.58× faster |
| unravel index | 3 elements | 796.9 | 308.6 | 2.58× faster |
| 2D vector component-wise division | pre-existing rows | 399.8 | 154.8 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,145.5 | 443.5 | 2.58× faster |
| array | 3 elements | 347.4 | 134.5 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,464.3 | 566.9 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,771.8 | 685.1 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,899.0 | 1,507.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,139.0 | 1,212.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,378.5 | 2,076.0 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,072.2 | 1,185.5 | 2.59× faster |
| copysign | 1,024 elements | 1,295.8 | 499.6 | 2.59× faster |
| bitwise xor | 1,024 elements | 631.7 | 243.2 | 2.60× faster |
| where(condition): 2d | 8 × 2 | 675.6 | 260.1 | 2.60× faster |
| integer operator.multiply | 1,024 elements, int64 | 779.9 | 300.2 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,129.5 | 1,204.5 | 2.60× faster |
| operator.floordiv | 3 elements | 428.5 | 164.9 | 2.60× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,880.3 | 29,549.3 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,769.5 | 7,590.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,697.0 | 7,561.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,174.5 | 1,985.7 | 2.61× faster |
| integer not equal | 1,024 elements, int64 | 618.7 | 237.4 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,119.8 | 429.5 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,191.4 | 1,989.7 | 2.61× faster |
| square | 1,024 elements | 678.8 | 260.1 | 2.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,862.8 | 1,479.4 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,042.0 | 1,548.0 | 2.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 706.3 | 270.3 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,124.8 | 1,195.6 | 2.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,689.9 | 6,383.9 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,537.2 | 1,352.9 | 2.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,609.1 | 1,379.6 | 2.62× faster |
| squared length | 16,384 values, packed bool | 1,033.3 | 394.9 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 803.3 | 307.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,368.5 | 2,048.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,431.5 | 1,690.1 | 2.62× faster |
| matmul | 1,024 elements | 864.4 | 329.3 | 2.62× faster |
| bincount | 3 elements | 376.7 | 143.5 | 2.63× faster |
| round.decimals | 3 elements | 2,289.3 | 871.8 | 2.63× faster |
| Output reuse: radians | 8 × 3, float64 | 341.8 | 130.0 | 2.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 961.1 | 365.0 | 2.63× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 622.8 | 236.2 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,774.0 | 671.7 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,143.6 | 433.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,226.8 | 464.4 | 2.64× faster |
| squeeze | 1 × 3 | 288.7 | 109.1 | 2.65× faster |
| right shift | 1,024 elements | 808.3 | 305.4 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 598.9 | 226.1 | 2.65× faster |
| fabs | 3 elements | 373.3 | 140.9 | 2.65× faster |
| around.decimals | 3 elements | 2,296.9 | 866.9 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,610.0 | 10,041.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,496.5 | 9,997.0 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 599.3 | 226.1 | 2.65× faster |
| integer negative | 3 elements, int64 | 357.8 | 134.8 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 814.8 | 306.9 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,259.0 | 1,227.5 | 2.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,486.4 | 1,687.5 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 794.4 | 298.8 | 2.66× faster |
| Output reuse: square | 512 × 3, float64 | 689.7 | 259.2 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,460.5 | 2,050.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,236.0 | 1,214.5 | 2.66× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 877.0 | 329.1 | 2.66× faster |
| argmin | 1,024 elements | 1,079.9 | 404.8 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,028.5 | 7,127.5 | 2.67× faster |
| nonzero | 3 elements | 519.4 | 194.5 | 2.67× faster |
| Array protocol: unpickle | 3 int64 elements | 3,130.0 | 1,171.9 | 2.67× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,918.0 | 2,964.5 | 2.67× faster |
| integer absolute | 3 elements, int64 | 338.9 | 126.8 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 821.6 | 307.4 | 2.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,172.3 | 438.6 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,192.7 | 446.2 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,908.5 | 7,062.0 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 406.2 | 151.5 | 2.68× faster |
| integer operator.equal | 1,024 elements, int64 | 635.3 | 236.7 | 2.68× faster |
| integer abs | 3 elements, int64 | 338.9 | 126.1 | 2.69× faster |
| random.randint | 1,024 elements | 11,457.6 | 4,260.2 | 2.69× faster |
| flip | 3 elements | 414.6 | 154.0 | 2.69× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 879.4 | 326.6 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,530.5 | 1,680.5 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,816.5 | 6,604.0 | 2.70× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,725.0 | 639.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,044.4 | 1,497.4 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,775.5 | 9,541.5 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 876.3 | 324.2 | 2.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 342.1 | 126.5 | 2.70× faster |
| bitwise or | 1,024 elements | 660.3 | 244.0 | 2.71× faster |
| fmin | 3 elements | 444.3 | 164.1 | 2.71× faster |
| Output reuse: sign | 512 × 3, float64 | 1,573.3 | 580.7 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,313.5 | 1,223.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,231.1 | 453.8 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,333.0 | 2,334.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,619.0 | 9,062.5 | 2.72× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,091.1 | 401.5 | 2.72× faster |
| in-place right shift | 1,024 elements | 1,366.0 | 502.5 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,216.5 | 6,700.0 | 2.72× faster |
| flip | 1,024 elements | 413.8 | 152.1 | 2.72× faster |
| Arguments: tobytes order | 8 × 3, float64 | 390.2 | 143.1 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,187.0 | 435.1 | 2.73× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,308.0 | 479.4 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,720.5 | 9,413.0 | 2.73× faster |
| count nonzero | 3 elements | 268.7 | 98.2 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,554.5 | 1,299.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 869.8 | 317.8 | 2.74× faster |
| outer | 1,024 elements | 12,192.3 | 4,454.0 | 2.74× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 869.6 | 317.4 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,949.0 | 9,099.0 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,276.2 | 465.4 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,122.2 | 1,502.8 | 2.74× faster |
| minimum | 3 elements | 389.6 | 142.0 | 2.74× faster |
| maximum | 3 elements | 390.0 | 142.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,731.0 | 1,358.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 892.1 | 324.3 | 2.75× faster |
| fliplr | 1,024 elements | 352.1 | 127.8 | 2.76× faster |
| bitwise and | 1,024 elements | 659.8 | 239.4 | 2.76× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,057.3 | 13,442.4 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 652.8 | 236.8 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,139.8 | 1,500.1 | 2.76× faster |
| integer divide | 3 elements, int64 | 827.0 | 299.6 | 2.76× faster |
| fmax | 3 elements | 454.5 | 164.6 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,290.5 | 467.1 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 654.0 | 236.7 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,330.5 | 1,566.2 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.4 | 1,567.3 | 2.77× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 949.6 | 343.3 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,252.9 | 452.7 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 956.1 | 345.4 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,151.9 | 1,499.6 | 2.77× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 819.1 | 295.3 | 2.77× faster |
| sign | 3 elements | 350.3 | 126.1 | 2.78× faster |
| operator.right shift | 1,024 elements | 838.5 | 301.7 | 2.78× faster |
| Output reuse: vecdot | 8 × 3, float64 | 815.0 | 293.1 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.9 | 428.5 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 942.2 | 338.6 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,192.0 | 1,506.4 | 2.78× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,722.0 | 16,407.1 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,210.6 | 434.1 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,322.0 | 8,359.5 | 2.79× faster |
| invert | 1,024 elements | 568.2 | 203.4 | 2.79× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 944.5 | 338.0 | 2.79× faster |
| divide | 3 elements | 366.4 | 131.1 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,573.0 | 1,277.7 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 955.9 | 341.8 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,924.5 | 1,403.2 | 2.80× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 901.7 | 322.4 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 940.1 | 336.1 | 2.80× faster |
| true divide | 3 elements | 365.9 | 130.8 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,179.5 | 1,493.5 | 2.80× faster |
| Output reuse: invert | 512 × 3, int64 | 653.5 | 233.4 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,199.1 | 1,499.4 | 2.80× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 828.4 | 295.7 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,768.0 | 1,343.5 | 2.80× faster |
| integer operator.not equal | 1,024 elements, int64 | 657.5 | 234.3 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,412.7 | 1,571.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,276.5 | 1,522.5 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,219.4 | 1,502.0 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 957.6 | 340.8 | 2.81× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,192.7 | 424.3 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,454.0 | 2,295.5 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 658.3 | 234.1 | 2.81× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,226.5 | 436.1 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 816.0 | 289.7 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 954.9 | 338.9 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 823.9 | 292.4 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,309.3 | 1,884.2 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,346.5 | 1,542.5 | 2.82× faster |
| bitwise not | 1,024 elements | 569.7 | 202.1 | 2.82× faster |
| dot | 1,024 elements | 654.6 | 232.2 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,174.2 | 416.2 | 2.82× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,990.5 | 704.5 | 2.83× faster |
| integer true divide | 3 elements, int64 | 846.9 | 299.7 | 2.83× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,114.0 | 2,516.7 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,217.1 | 1,491.6 | 2.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 898.3 | 317.7 | 2.83× faster |
| bitwise invert | 1,024 elements | 571.2 | 201.9 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,122.0 | 9,231.5 | 2.83× faster |
| fliplr | 3 elements | 351.6 | 124.2 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,230.2 | 434.5 | 2.83× faster |
| diff | 1,024 elements | 2,425.3 | 855.9 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,807.2 | 990.4 | 2.83× faster |
| around.decimals | 1,024 elements | 3,561.5 | 1,255.9 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 958.9 | 337.8 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 970.8 | 341.9 | 2.84× faster |
| integer positive | 3 elements, int64 | 336.5 | 118.5 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,402.5 | 9,297.0 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,210.0 | 4,651.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,426.0 | 2,262.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,635.5 | 1,279.5 | 2.84× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.9 | 425.5 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,267.1 | 444.6 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,785.4 | 977.2 | 2.85× faster |
| operator.xor | 1,024 elements | 701.8 | 246.2 | 2.85× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 839.8 | 294.2 | 2.85× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,210.1 | 7,076.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,954.0 | 8,386.0 | 2.86× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 21,827.6 | 7,639.2 | 2.86× faster |
| positive | 3 elements | 343.2 | 120.0 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 990.5 | 346.2 | 2.86× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,222.2 | 21,733.2 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,484.0 | 1,215.5 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,825.5 | 8,661.0 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,198.6 | 418.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,923.0 | 1,716.5 | 2.87× faster |
| sort | 3 elements, non-monotonic | 794.6 | 276.8 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 966.2 | 336.5 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,299.0 | 8,431.5 | 2.88× faster |
| operator.matmul | 1,024 elements | 858.3 | 297.8 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,200.0 | 8,734.5 | 2.89× faster |
| integer minimum | 3 elements, int64 | 380.1 | 131.7 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,518.0 | 2,258.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,034.4 | 358.1 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,174.5 | 406.4 | 2.89× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,095.0 | 12,814.1 | 2.89× faster |
| squared length | 1,024 elements | 662.1 | 228.6 | 2.90× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,248.1 | 5,264.3 | 2.90× faster |
| integer maximum | 3 elements, int64 | 381.3 | 131.6 | 2.90× faster |
| logical xor | 1,024 elements | 1,600.5 | 552.3 | 2.90× faster |
| Array protocol: pickle | 3 int64 elements | 4,243.4 | 1,463.6 | 2.90× faster |
| column stack | 3 elements | 1,655.8 | 571.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,086.0 | 8,299.5 | 2.90× faster |
| floor divide | 3 elements | 406.9 | 140.1 | 2.90× faster |
| Arguments: bincount weights | 512 elements | 1,036.6 | 355.9 | 2.91× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,300.5 | 12,802.5 | 2.91× faster |
| diag | 3 elements | 1,006.4 | 345.4 | 2.91× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 779.0 | 267.3 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,212.0 | 4,531.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,538.0 | 1,213.0 | 2.92× faster |
| arange | 1,024 elements | 706.1 | 241.9 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 963.5 | 329.8 | 2.92× faster |
| integer operator.invert | 3 elements, int64 | 357.7 | 122.2 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,447.0 | 1,177.5 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 959.7 | 327.7 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,186.8 | 405.2 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 945.3 | 322.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,828.8 | 964.8 | 2.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,661.6 | 6,017.5 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,209.1 | 411.8 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,610.0 | 7,698.5 | 2.94× faster |
| Output reuse: sign | 8 × 3, float64 | 349.6 | 119.0 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,177.2 | 1,421.3 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,791.1 | 948.0 | 2.94× faster |
| hypot | 1,024 elements | 9,218.1 | 3,130.7 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 690.8 | 234.4 | 2.95× faster |
| sqrt | 3 elements | 335.5 | 113.8 | 2.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,648.8 | 5,979.2 | 2.95× faster |
| ptp | 1,024 elements | 2,436.0 | 824.9 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,090.0 | 369.0 | 2.95× faster |
| round.decimals | 1,024 elements | 3,697.1 | 1,250.7 | 2.96× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 692.3 | 234.1 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 351.8 | 118.8 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.8 | 405.5 | 2.96× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,840.5 | 1,295.5 | 2.96× faster |
| 2D vector absolute value | pre-existing rows | 351.3 | 118.5 | 2.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,965.5 | 1,335.0 | 2.97× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 884.9 | 297.6 | 2.97× faster |
| inner | 1,024 elements | 871.4 | 293.0 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,195.0 | 1,407.9 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 948.1 | 318.0 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 947.7 | 317.7 | 2.98× faster |
| Output reuse: floor | 8 × 3, float64 | 329.8 | 110.4 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,126.1 | 376.8 | 2.99× faster |
| abs | 3 elements | 351.5 | 117.6 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,183.0 | 7,754.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 701.7 | 234.5 | 2.99× faster |
| arange | 3 elements | 376.2 | 125.6 | 3.00× faster |
| ones | 1,024 elements | 1,128.9 | 376.9 | 3.00× faster |
| broadcast arrays | 1,024 elements | 1,061.4 | 354.2 | 3.00× faster |
| sign | 1,024 elements | 1,199.6 | 400.1 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,180.0 | 1,726.0 | 3.00× faster |
| Arguments: take clip | 512 × 3, float64 | 2,542.2 | 846.4 | 3.00× faster |
| absolute | 3 elements | 351.9 | 117.1 | 3.01× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,710.7 | 1,566.9 | 3.01× faster |
| broadcast arrays | 3 elements | 1,058.9 | 352.2 | 3.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,456.8 | 1,149.1 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,399.5 | 465.0 | 3.01× faster |
| logical xor | 3 elements | 379.3 | 125.9 | 3.01× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,803.2 | 598.4 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 963.0 | 319.0 | 3.02× faster |
| negative | 3 elements | 353.3 | 117.0 | 3.02× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,336.5 | 1,435.4 | 3.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,266.5 | 419.0 | 3.02× faster |
| Output reuse: hypot | 8 × 3, float64 | 755.5 | 249.9 | 3.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,504.9 | 497.5 | 3.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,105.4 | 1,024.9 | 3.03× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,500.8 | 825.3 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,228.3 | 1,725.0 | 3.03× faster |
| logical not | 1,024 elements | 1,075.5 | 354.7 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.9 | 1,154.5 | 3.03× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,091.5 | 9,235.4 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,084.7 | 356.6 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,519.6 | 1,157.0 | 3.04× faster |
| logical not | 3 elements | 344.4 | 113.2 | 3.04× faster |
| random.rand | 3 elements | 545.3 | 179.0 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,145.5 | 375.7 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,227.3 | 402.1 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 978.6 | 320.6 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,690.5 | 1,536.5 | 3.05× faster |
| Output reuse: sqrt | 8 × 3, float64 | 316.9 | 103.8 | 3.05× faster |
| in-place floor divide | 3 elements | 956.0 | 313.0 | 3.05× faster |
| bool | scalar 1,024 | 259.0 | 84.7 | 3.06× faster |
| bool | scalar 3 | 259.1 | 84.7 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,098.5 | 359.1 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.3 | 362.7 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,091.1 | 356.3 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,181.8 | 1,691.4 | 3.06× faster |
| integer operator.negative | 3 elements, int64 | 378.1 | 123.3 | 3.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,117.5 | 1,341.5 | 3.07× faster |
| operator.left shift | 1,024 elements | 732.8 | 238.7 | 3.07× faster |
| where(condition): 2d | 512 × 2 | 5,469.1 | 1,780.6 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,553.6 | 1,156.1 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,539.5 | 4,402.9 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,128.5 | 366.9 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.9 | 1,151.5 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,763.5 | 1,548.0 | 3.08× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,513.5 | 7,639.5 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,610.6 | 1,172.8 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,235.9 | 1,375.6 | 3.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,157.1 | 1,350.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,122.3 | 364.1 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,248.0 | 404.8 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,102.5 | 1,653.0 | 3.09× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 923.0 | 298.8 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,832.6 | 4,800.7 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,117.2 | 361.3 | 3.09× faster |
| Output reuse: rint | 8 × 3, float64 | 317.1 | 102.4 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,993.5 | 1,610.5 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,246.5 | 2,659.5 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,729.2 | 1,201.8 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,596.0 | 2,125.0 | 3.10× faster |
| integer operator.absolute | 3 elements, int64 | 358.7 | 115.5 | 3.11× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.8 | 103.6 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,151.1 | 370.5 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,257.0 | 1,691.7 | 3.11× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,475.2 | 795.4 | 3.11× faster |
| integer power | 3 elements, int64 | 372.7 | 119.7 | 3.11× faster |
| integer pow | 3 elements, int64 | 372.9 | 119.7 | 3.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,784.5 | 1,214.5 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 647.1 | 207.4 | 3.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,684.5 | 1,180.0 | 3.12× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 39,226.3 | 12,556.0 | 3.12× faster |
| ix  | 1,024 elements | 1,905.6 | 609.1 | 3.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,155.4 | 369.3 | 3.13× faster |
| vecdot | 1,024 elements | 851.6 | 272.1 | 3.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,117.4 | 995.6 | 3.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,211.0 | 386.5 | 3.13× faster |
| array equal | 1,024 elements | 1,641.2 | 523.7 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,330.0 | 424.3 | 3.13× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,369.4 | 8,409.1 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,885.5 | 1,239.0 | 3.14× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,441.2 | 3,009.0 | 3.14× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,448.0 | 1,736.1 | 3.14× faster |
| copy | 3 elements | 435.3 | 138.7 | 3.14× faster |
| vstack | 1,024 elements | 2,464.8 | 784.7 | 3.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,994.5 | 1,268.5 | 3.15× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.3 | 104.5 | 3.15× faster |
| logical or | 3 elements | 382.7 | 121.4 | 3.15× faster |
| integer positive | 1,024 elements, int64 | 595.0 | 188.6 | 3.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 372.6 | 118.1 | 3.15× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,141.9 | 361.5 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,159.6 | 366.8 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,168.0 | 1,634.0 | 3.16× faster |
| integer operator.positive | 3 elements, int64 | 356.8 | 112.7 | 3.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,235.5 | 390.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,279.1 | 1,350.7 | 3.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,012.5 | 635.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,247.5 | 393.6 | 3.17× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,724.0 | 4,640.5 | 3.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,648.0 | 1,148.0 | 3.18× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.9 | 105.7 | 3.18× faster |
| squared length | 128 values, packed bool | 246.3 | 77.5 | 3.18× faster |
| Output reuse: abs | 8 × 3, float64 | 332.1 | 104.4 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,078.6 | 5,677.3 | 3.18× faster |
| diag | 32 elements | 1,409.9 | 442.5 | 3.19× faster |
| left shift | 1,024 elements | 687.3 | 215.6 | 3.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,137.4 | 5,687.1 | 3.19× faster |
| isneginf | 1,024 elements | 1,794.4 | 562.6 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.6 | 376.1 | 3.19× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,161.8 | 364.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,804.5 | 2,758.5 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,215.0 | 379.8 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,154.0 | 1,296.5 | 3.20× faster |
| distance | 1,024 elements | 2,439.0 | 761.2 | 3.20× faster |
| Array protocol: contains | 1,024 int64 elements | 1,758.4 | 548.5 | 3.21× faster |
| 3D vector unary plus | pre-existing rows | 363.7 | 113.3 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,102.5 | 966.1 | 3.21× faster |
| bitwise and | 3 elements | 371.9 | 115.8 | 3.21× faster |
| 2D vector unary plus | pre-existing rows | 363.0 | 113.0 | 3.21× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 643.3 | 200.2 | 3.21× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,568.5 | 4,838.5 | 3.22× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,865.0 | 4,619.0 | 3.22× faster |
| integer less | 3 elements, int64 | 374.3 | 116.2 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,260.9 | 391.3 | 3.22× faster |
| eye | 2 × 2 | 1,074.6 | 333.1 | 3.23× faster |
| ix  | 3 elements | 1,898.5 | 588.4 | 3.23× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,236.0 | 1,311.5 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,815.5 | 1,181.1 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,243.0 | 384.7 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,361.3 | 1,038.3 | 3.24× faster |
| integer equal | 3 elements, int64 | 372.3 | 115.0 | 3.24× faster |
| integer greater | 3 elements, int64 | 376.1 | 116.1 | 3.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.6 | 362.5 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,827.0 | 1,180.5 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,312.6 | 1,329.9 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,896.5 | 2,125.5 | 3.24× faster |
| bitwise or | 3 elements | 374.8 | 115.5 | 3.25× faster |
| integer operator.true divide | 3 elements, int64 | 876.9 | 270.1 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,154.6 | 355.4 | 3.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 309.5 | 95.1 | 3.25× faster |
| bitwise xor | 3 elements | 376.0 | 115.4 | 3.26× faster |
| fmin.different | 3 elements | 413.3 | 126.6 | 3.26× faster |
| Arguments: unique equal nan | 512 elements | 10,798.9 | 3,304.9 | 3.27× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,228.0 | 375.5 | 3.27× faster |
| integer not equal | 3 elements, int64 | 374.6 | 114.5 | 3.27× faster |
| integer greater equal | 3 elements, int64 | 374.7 | 114.5 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,633.9 | 1,415.6 | 3.27× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,080.3 | 940.9 | 3.27× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,176.2 | 359.2 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,259.3 | 1,300.1 | 3.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.2 | 351.0 | 3.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,271.8 | 5,573.6 | 3.28× faster |
| remainder | 3 elements | 398.1 | 121.3 | 3.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.6 | 371.9 | 3.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,152.9 | 350.6 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,115.0 | 1,251.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,264.4 | 1,294.9 | 3.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 312.6 | 94.9 | 3.29× faster |
| not equal | 3 elements | 385.8 | 117.1 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,310.1 | 1,307.9 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,604.9 | 1,396.7 | 3.30× faster |
| integer less equal | 3 elements, int64 | 373.4 | 113.2 | 3.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,097.9 | 939.0 | 3.30× faster |
| cumsum | 1,024 elements | 3,930.7 | 1,190.7 | 3.30× faster |
| integer operator.invert | 1,024 elements, int64 | 609.0 | 184.4 | 3.30× faster |
| Output reuse: negative | 8 × 3, float64 | 332.7 | 100.6 | 3.31× faster |
| in-place power | 3 elements | 483.5 | 146.0 | 3.31× faster |
| Array method: prod | 3 elements | 646.7 | 195.2 | 3.31× faster |
| less | 3 elements | 387.3 | 116.9 | 3.31× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,544.5 | 4,691.5 | 3.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,498.0 | 1,357.5 | 3.31× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.1 | 367.3 | 3.31× faster |
| Output reuse: invert | 8 × 3, int64 | 319.2 | 96.2 | 3.32× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.6 | 101.4 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,533.6 | 1,064.4 | 3.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,475.8 | 1,649.3 | 3.32× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,196.5 | 360.0 | 3.32× faster |
| integer subtract | 3 elements, int64 | 371.6 | 111.7 | 3.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,061.0 | 1,521.0 | 3.33× faster |
| mod | 3 elements | 398.4 | 119.7 | 3.33× faster |
| equal | 3 elements | 388.1 | 116.6 | 3.33× faster |
| greater equal | 3 elements | 387.4 | 116.1 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,565.0 | 1,068.3 | 3.34× faster |
| flatnonzero | 3 elements | 926.9 | 277.6 | 3.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,733.3 | 517.9 | 3.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,731.0 | 1,411.0 | 3.35× faster |
| integer operator.positive | 1,024 elements, int64 | 605.1 | 180.3 | 3.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,526.5 | 1,347.0 | 3.36× faster |
| less equal | 3 elements | 386.9 | 115.0 | 3.36× faster |
| copy | 1,024 elements | 721.6 | 214.4 | 3.37× faster |
| linspace: dtype=bool | 512 samples | 6,694.1 | 1,986.2 | 3.37× faster |
| greater | 3 elements | 400.7 | 118.7 | 3.38× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.4 | 99.8 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,893.0 | 1,150.5 | 3.38× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,198.2 | 648.9 | 3.39× faster |
| Output reuse: positive | 8 × 3, float64 | 329.8 | 97.2 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,181.9 | 348.2 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,589.3 | 468.1 | 3.40× faster |
| integer add | 3 elements, int64 | 372.8 | 109.7 | 3.40× faster |
| right shift | 3 elements | 374.9 | 110.3 | 3.40× faster |
| diff | 3 elements | 1,750.1 | 514.9 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,135.0 | 1,216.5 | 3.40× faster |
| trace | 32 × 32 | 1,012.1 | 297.5 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,561.0 | 1,340.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.7 | 358.6 | 3.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,548.9 | 453.4 | 3.42× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,546.4 | 452.6 | 3.42× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 305.5 | 89.4 | 3.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,621.6 | 1,350.6 | 3.42× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,861.2 | 543.7 | 3.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,679.9 | 1,074.3 | 3.43× faster |
| full | 1,024 elements | 1,048.4 | 305.5 | 3.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,913.6 | 557.6 | 3.43× faster |
| 3D vector negation | pre-existing rows | 372.4 | 108.3 | 3.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,500.9 | 7,706.6 | 3.44× faster |
| integer multiply | 3 elements, int64 | 373.5 | 108.6 | 3.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,542.1 | 7,694.2 | 3.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,045.1 | 7,836.5 | 3.45× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 713.9 | 206.8 | 3.45× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 61,621.6 | 17,837.9 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,743.4 | 504.5 | 3.46× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 308.7 | 89.2 | 3.46× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,291.0 | 373.0 | 3.46× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,569.4 | 452.0 | 3.47× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 721.1 | 207.4 | 3.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,716.1 | 1,068.8 | 3.48× faster |
| 2D vector negation | pre-existing rows | 372.3 | 106.8 | 3.49× faster |
| Output reuse: round | 512 × 3, float64 | 1,304.5 | 373.9 | 3.49× faster |
| Output reuse: fabs | 8 × 3, float64 | 342.8 | 98.2 | 3.49× faster |
| in-place power | 1,024 elements | 835.0 | 239.0 | 3.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,671.0 | 1,336.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 1,039.0 | 297.1 | 3.50× faster |
| full like | 1,024 elements | 1,217.5 | 348.1 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,674.0 | 1,335.5 | 3.50× faster |
| eye | 32 × 32 | 1,525.3 | 435.5 | 3.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,975.8 | 5,417.8 | 3.50× faster |
| ones like | 1,024 elements | 1,456.2 | 415.7 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,810.0 | 1,373.0 | 3.50× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,577.1 | 12,722.1 | 3.50× faster |
| rollaxis | 16 × 64 | 614.4 | 175.2 | 3.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,580.5 | 1,302.5 | 3.52× faster |
| rollaxis | 1 × 3 | 615.3 | 174.7 | 3.52× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,133.3 | 321.2 | 3.53× faster |
| Array protocol: iter | 1,024 int64 elements | 29,284.0 | 8,295.8 | 3.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 739.5 | 209.3 | 3.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,364.7 | 5,475.8 | 3.54× faster |
| array equiv | 1,024 elements | 2,071.7 | 585.2 | 3.54× faster |
| left shift | 3 elements | 380.9 | 107.5 | 3.54× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,576.4 | 2,136.1 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,106.0 | 3,689.0 | 3.55× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 313.4 | 88.2 | 3.55× faster |
| intp | scalar 3 | 293.4 | 82.4 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,114.0 | 3,392.0 | 3.57× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 317.0 | 88.7 | 3.57× faster |
| vstack | 3 elements | 1,798.0 | 502.6 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,908.0 | 3,327.5 | 3.58× faster |
| int64 | scalar 1,024 | 297.8 | 83.1 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,205.0 | 3,682.0 | 3.59× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,112.8 | 8,371.9 | 3.60× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,855.3 | 514.7 | 3.60× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,869.1 | 8,829.3 | 3.61× faster |
| isposinf | 1,024 elements | 2,244.8 | 621.8 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,110.5 | 3,624.0 | 3.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,273.8 | 351.8 | 3.62× faster |
| linspace: dtype=float64 | 512 samples | 5,878.4 | 1,621.8 | 3.62× faster |
| linspace: dtype=int64 | 512 samples | 7,548.1 | 2,082.1 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,710.0 | 1,299.0 | 3.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,452.4 | 1,502.9 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,578.5 | 1,262.0 | 3.63× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,097.4 | 302.3 | 3.63× faster |
| in-place left shift | 1,024 elements | 1,262.5 | 347.5 | 3.63× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,438.6 | 395.8 | 3.63× faster |
| cross | 1,024 × 3 | 23,220.9 | 6,386.3 | 3.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,573.1 | 707.5 | 3.64× faster |
| Output reuse: fmin | 8 × 3, float64 | 574.7 | 158.0 | 3.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,365.7 | 375.0 | 3.64× faster |
| intp | scalar 1,024 | 302.4 | 83.0 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,459.3 | 1,498.1 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,458.4 | 1,497.2 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,293.5 | 3,645.5 | 3.65× faster |
| trace | 1 × 3 | 1,013.9 | 277.6 | 3.65× faster |
| Array method: sum | 1,024 elements | 779.9 | 213.3 | 3.66× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,210.8 | 877.9 | 3.66× faster |
| array equal | 3 elements | 1,248.4 | 341.3 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,953.0 | 3,266.5 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,809.0 | 3,223.0 | 3.66× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,292.5 | 352.4 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,498.5 | 1,225.0 | 3.67× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,063.6 | 289.6 | 3.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,522.8 | 1,501.3 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,074.5 | 3,277.0 | 3.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,282.6 | 347.4 | 3.69× faster |
| Array method: any | 3 elements | 1,127.6 | 305.4 | 3.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 499.7 | 135.3 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,587.0 | 1,240.0 | 3.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,282.7 | 345.3 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,227.0 | 1,405.5 | 3.72× faster |
| Array method: max | 3 elements | 564.9 | 151.6 | 3.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,359.0 | 900.6 | 3.73× faster |
| integer operator.less | 3 elements, int64 | 409.2 | 109.7 | 3.73× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 482.9 | 129.4 | 3.73× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,273.2 | 341.0 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,604.0 | 1,233.0 | 3.73× faster |
| Array method: min | 3 elements | 559.6 | 149.8 | 3.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,934.0 | 1,320.5 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,283.0 | 3,286.5 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,371.5 | 1,704.5 | 3.74× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,542.0 | 412.5 | 3.74× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,943.0 | 518.9 | 3.74× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 482.2 | 128.7 | 3.75× faster |
| integer operator.less equal | 3 elements, int64 | 409.8 | 109.3 | 3.75× faster |
| Arguments: take clip | 8 × 3, float64 | 1,052.8 | 280.5 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.3 | 1,172.2 | 3.75× faster |
| integer operator.greater | 3 elements, int64 | 410.5 | 109.1 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,817.0 | 1,280.0 | 3.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,367.2 | 1,158.9 | 3.77× faster |
| integer operator.not equal | 3 elements, int64 | 410.9 | 109.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,120.0 | 1,357.5 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,376.4 | 1,160.0 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,411.7 | 1,432.8 | 3.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,372.2 | 1,156.9 | 3.78× faster |
| integer operator.equal | 3 elements, int64 | 412.4 | 109.1 | 3.78× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,056.8 | 279.3 | 3.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,912.7 | 504.1 | 3.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,962.0 | 1,306.5 | 3.80× faster |
| integer operator.greater equal | 3 elements, int64 | 412.2 | 108.5 | 3.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,395.0 | 1,156.7 | 3.80× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 962.6 | 253.2 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,458.5 | 383.5 | 3.80× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,598.2 | 1,471.5 | 3.80× faster |
| clip | 1,024 elements | 2,254.6 | 592.5 | 3.81× faster |
| linspace: endpoint=False | 512 samples | 4,787.2 | 1,257.0 | 3.81× faster |
| amin | 1,024 elements | 1,446.1 | 379.3 | 3.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,421.5 | 1,158.0 | 3.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,656.0 | 5,147.9 | 3.82× faster |
| int64 | scalar 3 | 314.7 | 82.4 | 3.82× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,902.2 | 5,202.9 | 3.83× faster |
| array equiv | 3 elements | 1,556.8 | 406.6 | 3.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,264.9 | 852.2 | 3.83× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,272.8 | 332.2 | 3.83× faster |
| hstack | 1,024 elements | 1,994.2 | 520.1 | 3.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,957.1 | 507.3 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,619.0 | 3,009.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,199.0 | 3,677.0 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,772.0 | 1,752.5 | 3.86× faster |
| argwhere | 1,024 elements | 5,319.4 | 1,376.5 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,191.5 | 3,671.0 | 3.87× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 41,990.1 | 10,847.2 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 804.7 | 207.8 | 3.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,377.7 | 354.8 | 3.88× faster |
| stack | 1,024 elements | 2,729.1 | 702.7 | 3.88× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 47,855.6 | 12,298.7 | 3.89× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,900.4 | 8,967.6 | 3.89× faster |
| ravel multi index | 3 elements | 1,013.1 | 259.8 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,080.5 | 3,601.0 | 3.91× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,217.0 | 1,585.5 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 813.2 | 207.1 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 808.2 | 205.8 | 3.93× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 997.8 | 253.6 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 829.5 | 210.8 | 3.94× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,203.0 | 1,576.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,161.0 | 3,596.0 | 3.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,509.9 | 1,394.6 | 3.95× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,266.8 | 320.0 | 3.96× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,005.1 | 253.4 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,648.0 | 3,188.5 | 3.97× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 633,500.9 | 159,628.7 | 3.97× faster |
| operator.right shift | 3 elements | 412.1 | 103.6 | 3.98× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,836.1 | 962.8 | 3.98× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,623.0 | 407.2 | 3.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,293.2 | 575.3 | 3.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,796.0 | 3,208.5 | 3.99× faster |
| integer operator.bitwise and | 3 elements, int64 | 410.2 | 102.8 | 3.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,480.5 | 2,871.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,450.0 | 3,112.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,361.5 | 2,837.5 | 4.00× faster |
| operator.xor | 3 elements | 415.8 | 103.8 | 4.01× faster |
| Output reuse: argmax | 8 × 3, float64 | 859.7 | 214.5 | 4.01× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,670.5 | 1,414.7 | 4.01× faster |
| identity | 2 × 2 | 1,467.7 | 365.4 | 4.02× faster |
| integer operator.bitwise or | 3 elements, int64 | 409.7 | 101.9 | 4.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,581.5 | 3,128.5 | 4.02× faster |
| linalg.norm | 1,024 elements | 1,257.4 | 312.6 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,532.0 | 2,865.5 | 4.02× faster |
| Arguments: index range | 512 × 3, float64 | 27,031.9 | 6,706.3 | 4.03× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,542.0 | 382.5 | 4.03× faster |
| 2D vector addition | indexed row, tuple as right operand | 857.6 | 212.6 | 4.03× faster |
| Output reuse: sum | 512 × 3, float64 | 8,878.9 | 2,200.7 | 4.03× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,602.5 | 397.0 | 4.04× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,673.6 | 414.4 | 4.04× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,313.6 | 820.3 | 4.04× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,331.1 | 1,566.8 | 4.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 850.4 | 210.4 | 4.04× faster |
| operator.left shift | 3 elements | 418.0 | 103.3 | 4.05× faster |
| Output reuse: fmax | 8 × 3, float64 | 615.4 | 152.0 | 4.05× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,246.2 | 307.6 | 4.05× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,011.3 | 496.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 863.0 | 212.8 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,421.0 | 2,813.0 | 4.06× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,464.3 | 606.9 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,582.9 | 1,621.1 | 4.06× faster |
| integer operator.add | 3 elements, int64 | 409.5 | 100.8 | 4.06× faster |
| Arguments: fromiter count | 512 Python integers | 10,269.7 | 2,522.8 | 4.07× faster |
| 2D vector addition | indexed row, tuple as left operand | 852.2 | 208.6 | 4.09× faster |
| linspace: retstep=True | 512 samples | 5,570.2 | 1,362.9 | 4.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,051.5 | 1,235.5 | 4.09× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,404.0 | 1,321.5 | 4.09× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 822.1 | 201.0 | 4.09× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,539.1 | 1,842.7 | 4.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,695.5 | 3,103.0 | 4.09× faster |
| Output reuse: copysign | 8 × 3, float64 | 549.4 | 134.1 | 4.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,812.5 | 5,320.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,120.0 | 1,248.5 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 846.0 | 205.9 | 4.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,329.5 | 2,752.0 | 4.12× faster |
| integer operator.subtract | 3 elements, int64 | 403.9 | 98.0 | 4.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 880.9 | 213.7 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 858.1 | 208.0 | 4.13× faster |
| Output reuse: minimum | 8 × 3, float64 | 561.7 | 136.1 | 4.13× faster |
| count nonzero | 128 values, packed bool | 274.3 | 66.4 | 4.13× faster |
| integer operator.multiply | 3 elements, int64 | 409.4 | 99.1 | 4.13× faster |
| rad2deg | 1,024 elements | 1,731.1 | 419.0 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,354.5 | 5,163.5 | 4.14× faster |
| full like | 3 elements | 872.6 | 210.6 | 4.14× faster |
| degrees | 1,024 elements | 1,737.3 | 419.0 | 4.15× faster |
| Output reuse: maximum | 8 × 3, float64 | 563.2 | 135.7 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,340.5 | 1,285.0 | 4.16× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,900.7 | 1,659.3 | 4.16× faster |
| Output reuse: argmin | 8 × 3, float64 | 864.1 | 207.7 | 4.16× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,993.9 | 719.6 | 4.16× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,941.2 | 1,187.1 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,422.0 | 581.0 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 877.6 | 210.5 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,283.5 | 787.5 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,394.0 | 573.5 | 4.17× faster |
| logical or | 1,024 elements | 1,602.7 | 383.8 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,479.0 | 592.5 | 4.18× faster |
| identity | 32 × 32 | 1,995.0 | 476.5 | 4.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,529.0 | 604.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,822.0 | 1,623.5 | 4.20× faster |
| fromiter | 1,024 elements | 19,844.7 | 4,721.5 | 4.20× faster |
| around | 1,024 elements | 1,365.9 | 324.9 | 4.20× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 852.1 | 202.6 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 970.5 | 230.6 | 4.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,256.0 | 770.8 | 4.22× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,849.2 | 437.6 | 4.23× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,263.8 | 535.6 | 4.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,326.1 | 549.8 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,563.0 | 605.5 | 4.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,883.0 | 915.0 | 4.24× faster |
| Array protocol: iter | 3 int64 elements | 603.9 | 142.3 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,982.6 | 938.1 | 4.25× faster |
| full | 3 elements | 706.4 | 166.0 | 4.26× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,222.6 | 1,227.1 | 4.26× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,083.7 | 724.4 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,917.0 | 5,146.0 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 885.0 | 207.6 | 4.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,245.8 | 1,228.8 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,663.5 | 1,559.5 | 4.27× faster |
| amax | 1,024 elements | 1,452.1 | 339.4 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 891.7 | 208.3 | 4.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,670.0 | 1,791.0 | 4.28× faster |
| positive | 1,024 elements | 812.4 | 189.7 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,181.5 | 1,208.5 | 4.29× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,775.0 | 413.9 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,832.5 | 893.6 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,981.0 | 5,124.5 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,086.5 | 5,380.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,415.5 | 1,262.0 | 4.29× faster |
| divmod | 3 elements | 943.3 | 219.3 | 4.30× faster |
| take | 1,024 elements | 2,314.6 | 538.1 | 4.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,138.1 | 495.8 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 949.7 | 220.1 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,468.5 | 572.0 | 4.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,547.0 | 3,137.0 | 4.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 956.1 | 221.3 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,526.0 | 584.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,450.0 | 566.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,360.0 | 1,700.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,217.9 | 511.4 | 4.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 999.9 | 230.5 | 4.34× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 863.3 | 199.0 | 4.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,381.5 | 1,239.0 | 4.34× faster |
| Arguments: searchsorted right | 8 elements | 991.4 | 228.0 | 4.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,233.7 | 513.7 | 4.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,602.5 | 3,123.5 | 4.35× faster |
| interp | 1,024 elements | 7,381.1 | 1,693.1 | 4.36× faster |
| repeat | 3 elements | 835.4 | 191.5 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,762.0 | 5,216.5 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,486.0 | 569.5 | 4.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,914.5 | 896.0 | 4.37× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 785.7 | 179.8 | 4.37× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,835.3 | 1,104.5 | 4.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,797.7 | 1,095.7 | 4.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,694.5 | 843.6 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,216.4 | 277.7 | 4.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,723.0 | 4,959.0 | 4.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,403.8 | 548.1 | 4.39× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,140.5 | 1,855.9 | 4.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,591.0 | 3,098.5 | 4.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 964.0 | 219.5 | 4.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,836.5 | 3,148.0 | 4.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,214.8 | 276.3 | 4.40× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,209.1 | 273.9 | 4.41× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,581.0 | 584.5 | 4.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,920.5 | 887.6 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,046.0 | 4,982.5 | 4.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.0 | 283.2 | 4.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,640.5 | 822.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,538.0 | 573.0 | 4.43× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,351.1 | 756.2 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,605.5 | 587.0 | 4.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.0 | 278.1 | 4.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,025.0 | 681.1 | 4.44× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,355.3 | 755.4 | 4.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,275.3 | 286.7 | 4.45× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 539.2 | 121.2 | 4.45× faster |
| integer operator.power | 1,024 elements, int64 | 2,409.9 | 539.7 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,550.5 | 570.5 | 4.47× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,989.7 | 665.4 | 4.49× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,545.0 | 566.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,232.9 | 274.0 | 4.50× faster |
| Output reuse: greater | 8 × 3, float64 | 568.9 | 126.3 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,488.0 | 552.0 | 4.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 954.3 | 211.6 | 4.51× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,275.8 | 724.9 | 4.52× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,637.0 | 583.5 | 4.52× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,624.1 | 1,243.3 | 4.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,229.8 | 271.8 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,825.5 | 1,286.0 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.4 | 291.6 | 4.53× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 978.4 | 215.9 | 4.53× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,206.8 | 266.1 | 4.54× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 531.6 | 117.1 | 4.54× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 533.0 | 117.1 | 4.55× faster |
| broadcast shapes | 3 elements | 1,120.3 | 245.8 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,991.5 | 436.7 | 4.56× faster |
| Output reuse: less | 8 × 3, float64 | 548.7 | 120.2 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,665.5 | 582.5 | 4.58× faster |
| Output reuse: positive | 512 × 3, float64 | 957.3 | 209.2 | 4.58× faster |
| Output reuse: mean | 512 × 3, float64 | 11,191.6 | 2,444.6 | 4.58× faster |
| squared length | 128 values, stepped bool | 308.7 | 67.4 | 4.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 555.5 | 121.2 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,214.2 | 264.9 | 4.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,867.5 | 843.0 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,779.5 | 1,259.5 | 4.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.1 | 286.0 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,110.5 | 894.5 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,969.5 | 863.5 | 4.60× faster |
| Output reuse: less equal | 8 × 3, float64 | 550.4 | 119.7 | 4.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 970.7 | 210.9 | 4.60× faster |
| broadcast shapes | 1,024 elements | 1,132.8 | 245.9 | 4.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.5 | 272.9 | 4.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,263.3 | 274.1 | 4.61× faster |
| vecdot | 3 elements | 737.5 | 160.0 | 4.61× faster |
| Array method: any | 1,024 elements | 1,449.6 | 314.3 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,245.1 | 1,350.2 | 4.63× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,342.8 | 722.0 | 4.63× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,998.6 | 2,589.3 | 4.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,274.9 | 275.1 | 4.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,032.5 | 869.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,424.0 | 522.0 | 4.64× faster |
| Output reuse: equal | 8 × 3, float64 | 550.5 | 118.2 | 4.66× faster |
| moveaxis | 16 × 64 | 2,125.2 | 456.1 | 4.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,280.5 | 274.7 | 4.66× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,305.0 | 279.9 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,662.9 | 5,502.1 | 4.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,590.0 | 555.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,492.0 | 1,818.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 992.7 | 212.4 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,470.5 | 528.5 | 4.67× faster |
| Output reuse: stack | 8 × 3, float64 | 2,105.4 | 450.3 | 4.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,590.0 | 4,608.0 | 4.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.3 | 266.0 | 4.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,271.9 | 271.4 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,368.0 | 4,557.0 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,595.4 | 340.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,762.0 | 588.5 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,697.5 | 4,623.0 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,369.0 | 4,548.5 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,940.1 | 5,497.9 | 4.72× faster |
| determinant | 32 × 32 | 9,534.1 | 2,019.4 | 4.72× faster |
| moveaxis | 1 × 3 | 2,114.4 | 447.7 | 4.72× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,756.1 | 2,276.8 | 4.72× faster |
| count nonzero | 1,024 elements | 785.8 | 165.7 | 4.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,305.6 | 275.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,166.7 | 245.6 | 4.75× faster |
| interp.unordered | 1,024 elements | 61,222.7 | 12,873.9 | 4.76× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,328.9 | 279.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,480.5 | 520.5 | 4.77× faster |
| meshgrid | two 32-element vectors | 11,370.3 | 2,383.8 | 4.77× faster |
| Output reuse: greater equal | 8 × 3, float64 | 551.8 | 115.6 | 4.77× faster |
| in-place bitwise or | 1,024 elements | 1,200.5 | 251.5 | 4.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,232.0 | 1,723.5 | 4.78× faster |
| bincount | 1,024 elements | 1,301.8 | 272.2 | 4.78× faster |
| where | 3 elements | 792.7 | 165.7 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,097.9 | 229.4 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,106.4 | 231.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,479.0 | 517.0 | 4.79× faster |
| linalg.det | 32 × 32 | 9,593.7 | 1,997.7 | 4.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,352.0 | 4,445.5 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,446.5 | 509.0 | 4.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,298.0 | 2,763.7 | 4.81× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,517.0 | 523.0 | 4.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,287.4 | 890.0 | 4.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,026.0 | 835.5 | 4.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,713.9 | 770.4 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,731.0 | 4,504.5 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,654.5 | 4,487.5 | 4.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,217.9 | 873.5 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,088.5 | 225.4 | 4.83× faster |
| 2D vector addition | existing row, tuple as right operand | 685.2 | 141.7 | 4.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,079.5 | 843.2 | 4.84× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 42,385.4 | 8,754.0 | 4.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,160.4 | 858.2 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,112.1 | 229.4 | 4.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,682.5 | 4,471.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,543.0 | 523.5 | 4.86× faster |
| matmul | 3 elements | 791.0 | 162.8 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,817.0 | 579.0 | 4.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,406.9 | 904.2 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,124.1 | 230.6 | 4.87× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,583.8 | 5,647.6 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,418.0 | 495.0 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,106.8 | 226.5 | 4.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,613.5 | 534.0 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,839.5 | 580.0 | 4.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,216.0 | 861.0 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 667.0 | 136.2 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 996.2 | 203.3 | 4.90× faster |
| in-place bitwise xor | 1,024 elements | 1,236.0 | 252.0 | 4.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,975.0 | 1,218.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,472.5 | 502.0 | 4.93× faster |
| round | 1,024 elements | 1,348.7 | 273.8 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,461.5 | 499.5 | 4.93× faster |
| indices | 32 × 32 | 3,179.6 | 644.9 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,447.5 | 495.0 | 4.94× faster |
| in-place bitwise and | 1,024 elements | 1,246.5 | 252.0 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,447.5 | 493.0 | 4.96× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 523.0 | 4.97× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,496.0 | 502.0 | 4.97× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,562.5 | 514.5 | 4.98× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,135.5 | 13,041.7 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,558.0 | 512.0 | 5.00× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,261.3 | 4,254.8 | 5.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,869.4 | 5,376.0 | 5.00× faster |
| repeat | 1,024 elements | 2,814.5 | 562.6 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,694.0 | 538.5 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,109.7 | 221.8 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,063.5 | 1,211.7 | 5.00× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 58,159.7 | 11,600.8 | 5.01× faster |
| integer pow | 1,024 elements, int64 | 2,359.3 | 470.3 | 5.02× faster |
| array | 1,024 elements | 30,007.5 | 5,979.2 | 5.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,764.5 | 1,147.3 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,480.0 | 493.5 | 5.03× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,380.0 | 473.5 | 5.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,467.4 | 1,087.6 | 5.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 681.6 | 135.4 | 5.03× faster |
| 3D vector addition | existing row, tuple as right operand | 719.6 | 142.9 | 5.04× faster |
| 2D vector addition | existing row, tuple as left operand | 693.6 | 137.7 | 5.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,888.6 | 771.6 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,226.1 | 441.4 | 5.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,769.5 | 1,143.6 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,860.0 | 566.5 | 5.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,719.0 | 934.5 | 5.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,499.0 | 494.5 | 5.05× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,542.7 | 3,667.4 | 5.06× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,611.5 | 516.5 | 5.06× faster |
| integer power | 1,024 elements, int64 | 2,359.4 | 466.6 | 5.06× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,255.1 | 5,389.6 | 5.06× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,047.6 | 998.1 | 5.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 695.9 | 137.5 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,585.5 | 510.5 | 5.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,763.2 | 1,927.5 | 5.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 685.1 | 135.2 | 5.07× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,117.5 | 220.5 | 5.07× faster |
| take | 3 elements | 879.5 | 173.3 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,045.5 | 1,191.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 700.7 | 137.9 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,558.5 | 503.5 | 5.08× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,125.9 | 221.2 | 5.09× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,508.0 | 492.0 | 5.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,525.9 | 691.5 | 5.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 702.5 | 137.7 | 5.10× faster |
| fabs | 1,024 elements | 1,820.4 | 356.6 | 5.10× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,572.5 | 1,090.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,697.5 | 527.5 | 5.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,187.1 | 232.1 | 5.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,672.5 | 913.0 | 5.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,764.2 | 1,906.3 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,813.5 | 1,133.5 | 5.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,847.5 | 945.0 | 5.13× faster |
| flatnonzero | 1,024 elements | 3,445.9 | 671.1 | 5.13× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,565.0 | 499.5 | 5.14× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,023.8 | 1,561.2 | 5.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 670.8 | 130.5 | 5.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 521.8 | 101.4 | 5.15× faster |
| nonzero | 1,024 elements | 2,952.7 | 572.9 | 5.15× faster |
| 3D vector addition | existing row, tuple as left operand | 720.8 | 139.8 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,775.0 | 1,116.5 | 5.17× faster |
| searchsorted | 3 elements | 849.2 | 164.0 | 5.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 717.1 | 138.4 | 5.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 720.5 | 138.9 | 5.19× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,866.5 | 937.4 | 5.19× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,570.5 | 2,228.5 | 5.19× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,204.7 | 231.9 | 5.19× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,597.3 | 12,238.6 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,663.5 | 512.5 | 5.20× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,160.2 | 14,246.4 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,772.0 | 532.5 | 5.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,481.0 | 474.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,753.0 | 525.5 | 5.24× faster |
| 3D vector subtraction | existing row, tuple as right operand | 715.0 | 136.4 | 5.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,587.5 | 1,065.5 | 5.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,762.5 | 1,094.5 | 5.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,822.0 | 1,105.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,410.5 | 457.5 | 5.27× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,650.5 | 503.0 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,842.5 | 918.5 | 5.27× faster |
| broadcast to | 3 elements | 2,134.3 | 404.8 | 5.27× faster |
| broadcast to | 1,024 elements | 2,141.8 | 406.1 | 5.27× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,440.0 | 462.0 | 5.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,980.6 | 375.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,552.0 | 1,808.0 | 5.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 720.0 | 136.2 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,590.0 | 1,055.5 | 5.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,660.5 | 502.0 | 5.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,646.0 | 874.5 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,606.5 | 1,053.5 | 5.32× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,416.5 | 266.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,044.5 | 759.5 | 5.33× faster |
| prod | 1,024 elements | 2,403.8 | 451.2 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,875.0 | 1,100.5 | 5.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,013.0 | 751.5 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,749.5 | 514.5 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,643.5 | 494.5 | 5.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,651.0 | 1,057.0 | 5.35× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 789.0 | 147.5 | 5.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,252.0 | 1,725.0 | 5.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,622.5 | 1,605.7 | 5.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,856.5 | 531.5 | 5.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,478.0 | 460.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,942.0 | 1,104.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,955.0 | 1,104.0 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,844.0 | 1,082.5 | 5.40× faster |
| Arguments: index range | 8 × 3, float64 | 2,163.0 | 399.9 | 5.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,797.0 | 886.5 | 5.41× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,521.0 | 465.5 | 5.42× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,597.7 | 1,399.9 | 5.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,872.5 | 896.4 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,377.0 | 436.5 | 5.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,800.9 | 514.3 | 5.45× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 653.1 | 119.9 | 5.45× faster |
| Array protocol: repr | 1,024 int64 elements | 31,027.2 | 5,691.0 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,013.5 | 1,102.0 | 5.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,551.5 | 467.5 | 5.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,477.9 | 2,285.9 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,578.5 | 1,021.5 | 5.46× faster |
| integer operator.matmul | 3 elements, int64 | 773.7 | 141.6 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,772.0 | 1,055.0 | 5.47× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 652.1 | 119.0 | 5.48× faster |
| around | 3 elements | 970.1 | 177.0 | 5.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,240.6 | 408.8 | 5.48× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,710.5 | 493.5 | 5.49× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,818.6 | 876.8 | 5.50× faster |
| Array method: mean | 1,024 elements | 2,333.8 | 423.4 | 5.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,901.5 | 1,069.5 | 5.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,915.0 | 890.5 | 5.52× faster |
| unique: return index | 512 elements | 14,719.4 | 2,665.9 | 5.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 729.9 | 131.6 | 5.55× faster |
| expand dims | 3 elements | 1,274.6 | 229.8 | 5.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 432.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,619.0 | 470.5 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,780.5 | 1,037.0 | 5.57× faster |
| outer | 3 elements | 1,883.5 | 337.8 | 5.58× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 653.0 | 117.0 | 5.58× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 642.0 | 114.9 | 5.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,723.6 | 845.0 | 5.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,674.0 | 835.3 | 5.60× faster |
| stack | 3 elements | 2,034.8 | 363.0 | 5.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,463.0 | 439.0 | 5.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,038.7 | 896.4 | 5.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,411.5 | 429.0 | 5.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,954.5 | 347.6 | 5.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,452.5 | 436.0 | 5.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,403.5 | 960.0 | 5.63× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 645.2 | 114.6 | 5.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,443.5 | 434.0 | 5.63× faster |
| expand dims | 1,024 elements | 1,279.7 | 227.1 | 5.63× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,970.9 | 2,300.7 | 5.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,844.0 | 1,212.1 | 5.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,302.8 | 230.7 | 5.65× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,314.5 | 232.7 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,728.5 | 483.0 | 5.65× faster |
| Arguments: interp period | 8 elements | 9,344.2 | 1,653.3 | 5.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,433.5 | 430.0 | 5.66× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,672.5 | 471.5 | 5.67× faster |
| deg2rad | 1,024 elements | 1,735.9 | 305.5 | 5.68× faster |
| argsort | 3 elements, non-monotonic | 1,158.0 | 203.4 | 5.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,423.0 | 425.5 | 5.69× faster |
| radians | 1,024 elements | 1,738.1 | 304.5 | 5.71× faster |
| Output reuse: right shift | 8 × 3, int64 | 655.4 | 114.8 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,308.8 | 228.9 | 5.72× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,319.9 | 230.7 | 5.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,575.5 | 448.0 | 5.75× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,583.3 | 28,094.5 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,319.5 | 403.0 | 5.76× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,356.5 | 409.0 | 5.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,480.0 | 430.0 | 5.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,555.0 | 440.5 | 5.80× faster |
| Output reuse: radians | 512 × 3, float64 | 2,380.3 | 410.0 | 5.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,324.3 | 228.1 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,518.0 | 433.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,411.5 | 414.0 | 5.82× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,444.5 | 417.0 | 5.86× faster |
| isclose | 1,024 elements | 16,955.7 | 2,886.4 | 5.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.5 | 432.5 | 5.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,315.5 | 733.4 | 5.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,554.0 | 434.0 | 5.88× faster |
| interp.periodic | 3 elements | 8,761.8 | 1,487.3 | 5.89× faster |
| zeros like: dtype=bool | 512 elements | 1,180.3 | 200.3 | 5.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,259.4 | 722.6 | 5.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,570.0 | 435.5 | 5.90× faster |
| zeros like: dtype=bool | 8 elements | 1,153.3 | 195.0 | 5.91× faster |
| Output reuse: stack | 512 × 3, float64 | 6,929.9 | 1,171.7 | 5.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,761.9 | 466.4 | 5.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,195.5 | 876.0 | 5.93× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,010.0 | 843.5 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,317.6 | 725.9 | 5.95× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,157.3 | 866.3 | 5.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,716.0 | 456.0 | 5.96× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,635.5 | 441.0 | 5.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,654.0 | 443.5 | 5.98× faster |
| zeros like: dtype=int | 8 elements | 1,116.1 | 186.5 | 5.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,474.0 | 413.0 | 5.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,518.0 | 420.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,249.0 | 874.5 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,614.5 | 435.5 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,657.0 | 442.5 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,471.0 | 911.0 | 6.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,873.0 | 478.2 | 6.01× faster |
| Output reuse: left shift | 8 × 3, int64 | 656.9 | 109.3 | 6.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,695.4 | 1,114.0 | 6.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.5 | 449.0 | 6.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,377.5 | 1,060.0 | 6.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,656.5 | 773.8 | 6.02× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,447.0 | 406.5 | 6.02× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 834.0 | 138.5 | 6.02× faster |
| meshgrid | two 3-element vectors | 10,116.5 | 1,679.3 | 6.02× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,722.7 | 1,115.0 | 6.03× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 386.5 | 6.04× faster |
| inner | 3 elements | 756.6 | 125.3 | 6.04× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,627.0 | 435.0 | 6.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,556.0 | 1,085.5 | 6.04× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,327.0 | 385.0 | 6.04× faster |
| split | 1,024 elements | 6,255.0 | 1,032.8 | 6.06× faster |
| operator.matmul | 3 elements | 783.5 | 129.3 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,040.0 | 831.5 | 6.06× faster |
| zeros like: dtype=float | 8 elements | 1,129.5 | 186.2 | 6.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,531.0 | 417.0 | 6.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,548.0 | 419.0 | 6.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,682.8 | 605.0 | 6.09× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,110.7 | 1,493.6 | 6.10× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,511.5 | 1,547.5 | 6.15× faster |
| zeros like: dtype=int | 512 elements | 1,367.3 | 220.7 | 6.20× faster |
| zeros like: dtype=float | 512 elements | 1,373.9 | 221.7 | 6.20× faster |
| array split | 1,024 elements | 5,805.2 | 936.6 | 6.20× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 822.5 | 132.5 | 6.21× faster |
| Array method: sum | 3 elements | 562.2 | 90.5 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,050.0 | 812.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,159.0 | 829.5 | 6.22× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,569.6 | 573.8 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,883.5 | 783.5 | 6.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,434.5 | 390.0 | 6.24× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,136.5 | 342.1 | 6.25× faster |
| argmin | 3 elements | 897.5 | 143.4 | 6.26× faster |
| in-place right shift | 3 elements | 908.0 | 145.0 | 6.26× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,712.2 | 911.5 | 6.27× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,671.1 | 424.2 | 6.30× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,358.4 | 215.3 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,678.5 | 1,375.0 | 6.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,932.5 | 622.0 | 6.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,623.6 | 572.3 | 6.33× faster |
| 2D vector cross product | pre-existing rows | 444.8 | 70.1 | 6.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,003.0 | 630.5 | 6.35× faster |
| in-place bitwise or | 3 elements | 935.5 | 147.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,597.0 | 1,350.5 | 6.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,682.3 | 421.3 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,531.0 | 1,338.5 | 6.37× faster |
| argmax | 3 elements | 915.5 | 143.5 | 6.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,488.5 | 546.7 | 6.38× faster |
| in-place bitwise xor | 3 elements | 913.5 | 143.0 | 6.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,655.0 | 415.5 | 6.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,713.0 | 424.5 | 6.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,005.0 | 1,089.0 | 6.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,610.5 | 405.0 | 6.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,926.1 | 1,073.0 | 6.45× faster |
| in-place mod | 3 elements | 919.5 | 142.0 | 6.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,318.6 | 203.3 | 6.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,981.4 | 304.5 | 6.51× faster |
| split | 3 elements | 5,699.3 | 873.4 | 6.53× faster |
| in-place bitwise and | 3 elements | 929.0 | 142.0 | 6.54× faster |
| array split | 3 elements | 5,120.9 | 782.5 | 6.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,968.5 | 1,063.0 | 6.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,694.6 | 715.4 | 6.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,912.5 | 1,815.0 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,698.5 | 1,320.5 | 6.59× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,734.0 | 414.0 | 6.60× faster |
| in-place left shift | 3 elements | 944.5 | 143.0 | 6.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,516.6 | 530.3 | 6.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,493.5 | 1,280.0 | 6.64× faster |
| ones like | 3 elements | 1,047.5 | 157.7 | 6.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,577.5 | 388.0 | 6.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,906.5 | 1,335.5 | 6.67× faster |
| Array method: mean | 3 elements | 1,938.3 | 290.6 | 6.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,341.2 | 200.6 | 6.69× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,791.0 | 10,120.9 | 6.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,977.5 | 1,339.5 | 6.70× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,703.8 | 253.8 | 6.71× faster |
| tile | 1,024 elements | 2,811.4 | 417.9 | 6.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,478.5 | 1,260.0 | 6.73× faster |
| Output reuse: take | 512 × 3, float64 | 3,351.8 | 497.6 | 6.74× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,669.5 | 395.5 | 6.75× faster |
| ptp | 3 elements | 2,045.5 | 302.3 | 6.77× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 696.9 | 102.8 | 6.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,083.5 | 601.5 | 6.79× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,910.4 | 427.5 | 6.81× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,519.5 | 10,049.8 | 6.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,735.5 | 400.5 | 6.83× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,826.5 | 266.7 | 6.85× faster |
| mod | 1,024 elements | 8,060.4 | 1,176.0 | 6.85× faster |
| sum | 1,024 elements | 1,530.8 | 223.1 | 6.86× faster |
| remainder | 1,024 elements | 8,071.9 | 1,175.2 | 6.87× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,567.3 | 664.5 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,122.5 | 598.5 | 6.89× faster |
| Output reuse: std | 512 × 3, float64 | 29,281.6 | 4,241.5 | 6.90× faster |
| indices | 2 × 2 | 2,197.9 | 316.8 | 6.94× faster |
| hstack | 3 elements | 1,277.3 | 184.1 | 6.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,248.0 | 754.5 | 6.96× faster |
| Output reuse: all | 512 × 3, float64 | 8,226.0 | 1,181.7 | 6.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,952.3 | 423.3 | 6.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,841.0 | 406.5 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,509.0 | 358.0 | 7.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,061.6 | 433.1 | 7.07× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,123.3 | 724.7 | 7.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,968.2 | 418.5 | 7.09× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,996.3 | 2,816.4 | 7.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,392.2 | 477.6 | 7.10× faster |
| ravel multi index | 1,024 elements | 5,770.2 | 808.3 | 7.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,461.5 | 344.5 | 7.15× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,346.5 | 328.0 | 7.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,079.0 | 569.0 | 7.17× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,520.3 | 490.9 | 7.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,943.5 | 549.5 | 7.18× faster |
| zeros like | 1,024 elements | 1,262.3 | 175.1 | 7.21× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,715.8 | 8,548.5 | 7.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,066.5 | 424.5 | 7.22× faster |
| allclose | 1,024 elements | 18,976.7 | 2,621.4 | 7.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,176.0 | 715.0 | 7.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,853.5 | 2,462.5 | 7.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,783.9 | 4,076.8 | 7.31× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,993.3 | 272.4 | 7.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,366.5 | 323.0 | 7.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,784.5 | 379.5 | 7.34× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,386.2 | 866.3 | 7.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,933.0 | 533.0 | 7.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,128.8 | 4,078.4 | 7.39× faster |
| round | 3 elements | 947.5 | 128.2 | 7.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,696.1 | 1,041.1 | 7.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,631.0 | 355.5 | 7.40× faster |
| Arguments: std correction | 512 × 3, float64 | 30,020.1 | 4,046.9 | 7.42× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,863.0 | 385.8 | 7.42× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,463.0 | 39,521.2 | 7.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,340.6 | 584.5 | 7.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,699.3 | 1,036.5 | 7.43× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,387.6 | 3,685.5 | 7.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,442.0 | 327.5 | 7.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,650.5 | 623.5 | 7.46× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,052.3 | 8,446.4 | 7.46× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,753.7 | 234.9 | 7.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,885.0 | 386.0 | 7.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,552.0 | 341.0 | 7.48× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,533.4 | 204.7 | 7.49× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,715.5 | 495.4 | 7.50× faster |
| linspace | 1,024 elements | 5,642.9 | 749.0 | 7.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,347.5 | 311.5 | 7.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,387.5 | 316.5 | 7.54× faster |
| cumsum | 3 elements | 1,401.4 | 185.6 | 7.55× faster |
| random.uniform | 3 elements | 1,703.3 | 225.2 | 7.56× faster |
| Output reuse: var | 512 × 3, float64 | 28,417.8 | 3,740.0 | 7.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,831.5 | 633.5 | 7.63× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,418.3 | 185.8 | 7.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,278.5 | 689.5 | 7.66× faster |
| clip | 3 elements | 1,702.3 | 222.3 | 7.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,638.5 | 344.0 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,072.5 | 660.5 | 7.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,380.5 | 309.5 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,631.5 | 342.0 | 7.69× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,483.0 | 322.5 | 7.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,237.0 | 420.0 | 7.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 727.3 | 94.3 | 7.71× faster |
| Output reuse: amin | 512 × 3, float64 | 18,763.0 | 2,432.3 | 7.71× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,680.6 | 3,318.8 | 7.74× faster |
| squared length | 16,384 values, stepped bool | 5,859.4 | 756.7 | 7.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,991.0 | 383.0 | 7.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,322.5 | 296.5 | 7.83× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,276.1 | 418.1 | 7.84× faster |
| Output reuse: round | 8 × 3, float64 | 853.7 | 108.8 | 7.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,403.2 | 1,957.6 | 7.87× faster |
| dot | 3 elements | 541.7 | 68.8 | 7.87× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 730.4 | 92.7 | 7.88× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 737.1 | 93.5 | 7.88× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,677.7 | 212.5 | 7.90× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,698.5 | 3,508.0 | 7.90× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,720.5 | 2,747.0 | 7.91× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 729.5 | 92.2 | 7.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,740.0 | 345.5 | 7.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,485.0 | 313.0 | 7.94× faster |
| std | 1,024 elements | 10,955.6 | 1,378.7 | 7.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,969.5 | 1,002.5 | 7.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,922.5 | 367.5 | 7.95× faster |
| var | 1,024 elements | 10,591.8 | 1,330.0 | 7.96× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 747.6 | 93.7 | 7.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,337.5 | 292.5 | 7.99× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 744.6 | 93.0 | 8.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,186.0 | 273.0 | 8.01× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,133.7 | 1,515.3 | 8.01× faster |
| Arguments: var correction | 512 × 3, float64 | 28,786.8 | 3,570.9 | 8.06× faster |
| 3D vector dot product | pre-existing rows | 542.3 | 67.2 | 8.07× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,192.0 | 3,598.3 | 8.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,369.5 | 292.0 | 8.11× faster |
| Output reuse: sum | 8 × 3, float64 | 1,785.5 | 219.9 | 8.12× faster |
| 2D vector dot product | pre-existing rows | 543.6 | 66.9 | 8.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,255.5 | 277.5 | 8.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 853.9 | 104.8 | 8.15× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,039.3 | 250.1 | 8.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,909.5 | 356.5 | 8.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,272.0 | 278.0 | 8.17× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,400.6 | 1,514.9 | 8.19× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,321.0 | 283.5 | 8.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,910.2 | 3,529.3 | 8.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,984.5 | 363.0 | 8.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,505.9 | 547.5 | 8.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,987.6 | 1,814.6 | 8.26× faster |
| ones | 3 elements | 837.0 | 101.3 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,834.0 | 585.0 | 8.26× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,062.2 | 249.5 | 8.27× faster |
| isneginf | 3 elements | 1,270.1 | 153.6 | 8.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,561.5 | 309.0 | 8.29× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,476.2 | 539.8 | 8.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,134.7 | 2,426.8 | 8.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,646.5 | 560.0 | 8.30× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,414.4 | 170.2 | 8.31× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,922.4 | 231.2 | 8.31× faster |
| operator.divmod | 1,024 elements | 10,165.0 | 1,222.2 | 8.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,888.0 | 347.0 | 8.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,138.0 | 377.0 | 8.32× faster |
| Output reuse: amax | 512 × 3, float64 | 18,817.3 | 2,256.1 | 8.34× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,388.0 | 285.0 | 8.38× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,468.9 | 175.1 | 8.39× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,526.0 | 300.5 | 8.41× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,711.5 | 322.5 | 8.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,218.5 | 381.0 | 8.45× faster |
| diagflat | 32 elements | 4,474.1 | 529.5 | 8.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,958.5 | 350.0 | 8.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,343.0 | 277.0 | 8.46× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,407.6 | 164.5 | 8.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,521.5 | 291.5 | 8.65× faster |
| diagflat | 3 elements | 3,729.7 | 430.7 | 8.66× faster |
| integer divmod | 1,024 elements, int64 | 10,256.4 | 1,182.0 | 8.68× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,561.5 | 294.5 | 8.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,280.5 | 606.0 | 8.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,400.4 | 503.5 | 8.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,556.0 | 292.0 | 8.75× faster |
| zeros like | 3 elements | 973.4 | 110.5 | 8.81× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 52,380.8 | 5,923.9 | 8.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,962.1 | 1,012.4 | 8.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,859.5 | 2,240.0 | 8.87× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,448.3 | 948.9 | 8.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,241.0 | 251.5 | 8.91× faster |
| linspace: dtype=int64 | 8 samples | 6,150.9 | 683.3 | 9.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,908.1 | 543.6 | 9.03× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,701.0 | 298.5 | 9.05× faster |
| cumprod | 3 elements | 1,256.6 | 138.7 | 9.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,131.5 | 566.0 | 9.07× faster |
| squared length | 3 elements | 592.3 | 65.3 | 9.07× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,079.4 | 228.7 | 9.09× faster |
| 2D vector squared length | pre-existing rows | 590.1 | 64.9 | 9.09× faster |
| mean | 1,024 elements | 2,672.2 | 293.4 | 9.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,800.5 | 3,261.0 | 9.14× faster |
| 3D vector squared length | pre-existing rows | 597.2 | 65.3 | 9.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,305.5 | 361.0 | 9.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,397.0 | 261.5 | 9.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,880.0 | 313.5 | 9.19× faster |
| determinant | 3 × 3 | 2,416.4 | 262.4 | 9.21× faster |
| Output reuse: prod | 8 × 3, float64 | 1,742.8 | 188.2 | 9.26× faster |
| linalg.det | 3 × 3 | 2,405.5 | 259.6 | 9.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,639.5 | 607.5 | 9.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,362.2 | 254.1 | 9.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,721.1 | 2,873.2 | 9.30× faster |
| prod | 3 elements | 1,305.7 | 140.3 | 9.31× faster |
| Output reuse: all | 8 × 3, float64 | 1,778.2 | 190.2 | 9.35× faster |
| Output reuse: amin | 8 × 3, float64 | 1,991.2 | 212.8 | 9.36× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,798.9 | 192.1 | 9.36× faster |
| unique: return index | 8 elements | 4,978.6 | 531.0 | 9.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,384.2 | 254.1 | 9.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,285.5 | 242.5 | 9.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,363.0 | 2,995.0 | 9.47× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,773.6 | 292.1 | 9.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,265.5 | 238.0 | 9.52× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,390.1 | 145.7 | 9.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,044.5 | 319.0 | 9.54× faster |
| Output reuse: amax | 8 × 3, float64 | 1,995.7 | 208.7 | 9.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,668.0 | 592.5 | 9.57× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 650.1 | 67.2 | 9.67× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 651.2 | 67.0 | 9.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,392.1 | 245.3 | 9.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,480.0 | 254.0 | 9.76× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,664.3 | 169.7 | 9.81× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,809.2 | 184.4 | 9.81× faster |
| any | 3 elements | 1,841.1 | 186.7 | 9.86× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,465.5 | 249.9 | 9.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,809.6 | 182.9 | 9.89× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,327.5 | 235.0 | 9.90× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,123.5 | 3,235.9 | 9.93× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,757.8 | 176.6 | 9.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,451.7 | 145.6 | 9.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,778.1 | 278.4 | 9.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,452.0 | 245.0 | 10.01× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,791.6 | 278.8 | 10.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,433.5 | 242.5 | 10.04× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,037.4 | 493.6 | 10.21× faster |
| Output reuse: clip | 8 × 3, float64 | 1,760.2 | 172.2 | 10.22× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,149.0 | 502.9 | 10.24× faster |
| isposinf | 3 elements | 1,585.7 | 153.5 | 10.33× faster |
| linspace: dtype=float64 | 8 samples | 5,351.5 | 512.0 | 10.45× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,255.4 | 214.0 | 10.54× faster |
| Output reuse: prod | 512 × 3, float64 | 8,613.1 | 815.3 | 10.56× faster |
| Arguments: unique options | 512 elements | 32,216.5 | 3,048.0 | 10.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,887.6 | 555.1 | 10.61× faster |
| linspace: dtype=bool | 8 samples | 5,788.3 | 542.9 | 10.66× faster |
| linspace: endpoint=False | 8 samples | 4,149.8 | 388.1 | 10.69× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,955.3 | 456.9 | 10.85× faster |
| Output reuse: any | 512 × 3, float64 | 7,417.0 | 681.5 | 10.88× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,297.6 | 852.7 | 10.90× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,502.8 | 227.0 | 11.03× faster |
| linspace: retstep=True | 8 samples | 4,904.7 | 443.0 | 11.07× faster |
| unravel index | 1,024 elements | 15,455.9 | 1,395.7 | 11.07× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,836.5 | 255.8 | 11.09× faster |
| any | 1,024 elements | 2,125.6 | 191.5 | 11.10× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,157.7 | 102.9 | 11.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,771.5 | 1,134.0 | 11.26× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,146.2 | 1,337.7 | 11.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,970.1 | 350.5 | 11.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,113.8 | 1,333.3 | 11.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,197.9 | 193.2 | 11.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,986.3 | 345.3 | 11.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,167.5 | 1,139.5 | 11.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,891.0 | 1,114.0 | 11.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,010.0 | 1,097.0 | 11.86× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,711.7 | 228.6 | 11.86× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,090.1 | 1,518.2 | 11.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,660.0 | 389.0 | 11.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,547.5 | 379.5 | 11.98× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,613.5 | 133.9 | 12.05× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,397.5 | 2,264.5 | 12.10× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,780.1 | 641.2 | 12.13× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,445.5 | 2,419.0 | 12.17× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,731.0 | 221.8 | 12.31× faster |
| Array method: all | 3 elements | 1,105.2 | 89.6 | 12.33× faster |
| tile | 3 elements | 2,282.0 | 185.0 | 12.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,835.0 | 390.5 | 12.38× faster |
| random.seed | seed value | 1,387.4 | 112.0 | 12.39× faster |
| integer remainder | 1,024 elements, int64 | 8,353.3 | 674.2 | 12.39× faster |
| integer mod | 1,024 elements, int64 | 8,364.6 | 672.9 | 12.43× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,071.4 | 244.8 | 12.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,145.0 | 1,113.0 | 12.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,199.5 | 1,116.5 | 12.72× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,508.9 | 510.4 | 12.75× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,779.1 | 217.6 | 12.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,076.0 | 1,099.5 | 12.80× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,691.5 | 210.2 | 12.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.5 | 361.0 | 12.81× faster |
| sum | 3 elements | 1,272.6 | 99.3 | 12.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,497.3 | 654.7 | 12.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,067.5 | 1,076.5 | 13.07× faster |
| amax | 3 elements | 1,268.3 | 96.9 | 13.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,722.3 | 4,596.0 | 13.21× faster |
| nansum | 1,024 elements, finite/NaN | 7,308.6 | 552.6 | 13.23× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,767.8 | 4,563.4 | 13.32× faster |
| integer floor divide | 1,024 elements, int64 | 8,380.4 | 628.0 | 13.34× faster |
| amin | 3 elements | 1,276.7 | 95.6 | 13.35× faster |
| 2D vector squared distance | pre-existing rows | 1,003.9 | 73.8 | 13.60× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,954.6 | 217.0 | 13.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,370.4 | 20,076.0 | 13.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,841.8 | 4,537.7 | 13.63× faster |
| mean | 3 elements | 2,272.8 | 166.6 | 13.64× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,660.7 | 2,685.2 | 13.65× faster |
| operator.floordiv | 1,024 elements | 8,302.1 | 607.1 | 13.68× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,557.7 | 1,574.7 | 13.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,469.8 | 4,626.1 | 13.72× faster |
| argwhere | 3 elements | 2,015.4 | 146.8 | 13.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,999.8 | 4,514.0 | 13.74× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 178,421.6 | 12,923.0 | 13.81× faster |
| unique: axis=0, return counts | 512 × 2 | 196,824.4 | 14,254.8 | 13.81× faster |
| squared distance | 3 elements | 1,004.1 | 72.7 | 13.81× faster |
| 3D vector squared distance | pre-existing rows | 1,021.1 | 73.9 | 13.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,790.9 | 4,597.0 | 13.88× faster |
| 3D vector length (norm) | pre-existing rows | 1,112.3 | 80.0 | 13.90× faster |
| linalg.norm | 3 elements | 1,116.6 | 80.0 | 13.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,010.5 | 930.7 | 13.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,135.7 | 4,579.3 | 14.01× faster |
| distance | 3 elements | 1,635.6 | 116.2 | 14.08× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,064.8 | 4,544.8 | 14.10× faster |
| roll | 1,024 elements | 6,312.3 | 444.9 | 14.19× faster |
| 3D vector distance | pre-existing rows | 1,650.3 | 115.9 | 14.24× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,871.3 | 1,182.0 | 14.27× faster |
| 2D vector distance | pre-existing rows | 1,644.7 | 115.1 | 14.29× faster |
| 2D vector length (norm) | pre-existing rows | 1,129.1 | 78.7 | 14.35× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,614.9 | 4,406.0 | 14.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,132.0 | 352.0 | 14.58× faster |
| unique: axis=0, return index | 512 × 2 | 207,691.9 | 14,205.7 | 14.62× faster |
| random.randint | 3 elements | 4,128.8 | 279.3 | 14.78× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,515.1 | 102.4 | 14.80× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,318.1 | 1,568.1 | 14.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,878.7 | 1,403.8 | 14.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,084.4 | 1,409.5 | 14.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,894.5 | 323.0 | 15.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,700.5 | 819.0 | 15.51× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,769.0 | 1,850.5 | 15.55× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,508.2 | 4,395.6 | 15.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,389.0 | 793.5 | 15.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,705.0 | 1,836.0 | 15.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,277.5 | 783.5 | 15.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,397.3 | 14,563.7 | 15.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,788.8 | 920.6 | 16.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,498.8 | 4,316.1 | 16.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,728.0 | 914.1 | 16.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,446.5 | 768.5 | 16.20× faster |
| sum | 128 values, packed bool | 2,022.1 | 124.7 | 16.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,933.0 | 362.0 | 16.39× faster |
| Output reuse: mean | 8 × 3, float64 | 3,688.4 | 224.2 | 16.45× faster |
| roll | 3 elements | 5,614.2 | 337.8 | 16.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,790.7 | 167.5 | 16.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,357.0 | 795.5 | 16.79× faster |
| normalize | 3 elements | 1,878.9 | 111.9 | 16.79× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,992.4 | 296.4 | 16.84× faster |
| all | 3 elements | 1,814.4 | 107.7 | 16.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,830.0 | 345.0 | 16.90× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,983.9 | 291.7 | 17.09× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,276.5 | 191.6 | 17.10× faster |
| 3D vector normalization | pre-existing rows | 1,922.7 | 111.1 | 17.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,481.0 | 777.5 | 17.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.1 | 199.1 | 17.58× faster |
| nanmin | 3 elements, finite/NaN | 2,357.8 | 134.1 | 17.58× faster |
| nanmax | 3 elements, finite/NaN | 2,421.4 | 137.7 | 17.58× faster |
| 2D vector normalization | pre-existing rows | 1,912.1 | 108.4 | 17.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,309.0 | 752.5 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,463.0 | 742.0 | 18.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,735.4 | 150.7 | 18.15× faster |
| Output reuse: var | 8 × 3, float64 | 9,537.4 | 525.0 | 18.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,707.0 | 312.5 | 18.26× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 79,097.0 | 4,322.0 | 18.30× faster |
| linspace | 3 elements | 4,487.1 | 242.6 | 18.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,708.2 | 197.6 | 18.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,834.5 | 310.5 | 18.79× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 4,949.7 | 263.0 | 18.82× faster |
| unique: return counts | 8 elements | 8,832.4 | 466.4 | 18.94× faster |
| unique | 1,024 elements | 10,410.1 | 544.6 | 19.12× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,235.0 | 1,110.1 | 19.13× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,273.8 | 1,005.0 | 19.18× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,280.2 | 785.0 | 19.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,216.0 | 575.0 | 19.51× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,609.4 | 3,045.5 | 19.57× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,514.5 | 1,042.0 | 19.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,942.1 | 197.7 | 19.94× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,453.8 | 212.9 | 20.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,309.0 | 1,159.5 | 20.97× faster |
| Output reuse: std | 8 × 3, float64 | 9,925.7 | 473.3 | 20.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,350.0 | 540.0 | 21.02× faster |
| Arguments: unique equal nan | 8 elements | 8,426.7 | 400.9 | 21.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,841.0 | 561.0 | 21.11× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,053.0 | 1,184.5 | 21.15× faster |
| Array protocol: contains | 3 int64 elements | 1,425.0 | 66.2 | 21.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,851.5 | 2,868.5 | 21.56× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,658.4 | 2,859.5 | 21.56× faster |
| sum | 16,384 values, packed bool | 9,627.1 | 442.2 | 21.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,715.0 | 529.0 | 22.15× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,601.0 | 2,819.5 | 22.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,160.9 | 2,797.1 | 22.22× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,183.2 | 434.9 | 23.42× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 32,989.4 | 1,372.4 | 24.04× faster |
| nansum | 3 elements, finite/NaN | 3,399.2 | 140.8 | 24.14× faster |
| Arguments: var correction | 8 × 3, float64 | 9,879.5 | 404.0 | 24.45× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,034.9 | 766.8 | 24.82× faster |
| Arguments: unique options | 8 elements | 17,975.2 | 699.0 | 25.72× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,575.5 | 510.0 | 26.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,766.0 | 403.0 | 26.71× faster |
| in-place mod | 1,024 elements | 9,119.0 | 340.0 | 26.82× faster |
| isclose | 3 elements | 13,287.5 | 486.8 | 27.30× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,275.2 | 2,130.1 | 27.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,851.3 | 358.3 | 27.49× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,178.8 | 2,104.1 | 27.65× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,873.0 | 531.5 | 27.98× faster |
| Arguments: std correction | 8 × 3, float64 | 10,418.6 | 372.2 | 27.99× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,604.5 | 483.5 | 28.14× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,135.0 | 527.0 | 28.72× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,514.2 | 2,063.5 | 28.84× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,476.8 | 362.4 | 28.91× faster |
| unique: return counts | 512 elements | 12,381.5 | 403.0 | 30.72× faster |
| unique | 3 elements | 7,380.0 | 222.3 | 33.20× faster |
| allclose | 3 elements | 14,904.6 | 348.5 | 42.77× faster |
| std | 3 elements | 9,339.2 | 203.2 | 45.96× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 119,140.6 | 2,459.8 | 48.44× faster |
| var | 3 elements | 8,582.5 | 157.1 | 54.63× faster |
| unique: axis=0, return index | 8 × 2 | 34,271.1 | 625.8 | 54.76× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,451.2 | 750.3 | 57.91× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,108.4 | 856.2 | 63.20× faster |
| unique: axis=0, return counts | 8 × 2 | 40,669.8 | 641.6 | 63.39× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,526.9 | 258.7 | 118.00× faster |
| cross | 3 elements | 15,412.2 | 116.2 | 132.64× faster |
| 3D vector cross product | pre-existing rows | 15,451.6 | 114.4 | 135.07× faster |
| Array protocol: repr | 3 int64 elements | 19,802.6 | 102.3 | 193.57× faster |
| coplanar | 4 points | 20,452.4 | 72.3 | 282.88× faster |
| coplanar | 1,024 points | 1,107,914.3 | 1,701.1 | 651.29× faster |
| get vector math | Python setting | — | 57.2 | — |
| set vector math | Python setting | — | 55.5 | — |
| vector math | Python setting | — | 1,062.6 | — |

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
