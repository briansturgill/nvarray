# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-17 17:17 MST on **fluffy**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2270/2291**
Output reuse at or above 2.0× NumPy: **145/272**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.20× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 6,015.8 | 8,197.8 | 1.36× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,717.5 | 4,870.0 | 1.31× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,606.3 | 11,240.8 | 1.31× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,433.0 | 10,983.6 | 1.30× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,653.0 | 11,255.0 | 1.30× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,466.6 | 15,135.8 | 1.21× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,236.5 | 17,257.6 | 1.13× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 324.3 | 362.2 | 1.12× slower |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 2,135.0 | 2,377.5 | 1.11× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,711.5 | 11,768.3 | 1.10× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,636.3 | 11,549.0 | 1.09× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,680.5 | 3,911.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.7 | 71.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 71.5 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 419.3 | 429.8 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 68.5 | 70.0 | 1.02× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,020.3 | 5,073.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 68.5 | 69.2 | 1.01× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,779.8 | 8,866.1 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,667.8 | 8,685.3 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 12,200.0 | same speed |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,483.3 | 8,467.8 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.6 | 53.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.7 | 53.5 | 1.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,266.8 | 12,204.7 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,281.3 | 9,232.8 | 1.01× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,143.0 | 5,112.3 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,557.3 | 8,498.3 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,300.0 | 1.01× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,542.3 | 8,471.5 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,603.5 | 8,526.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 213.1 | 210.9 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 20,500.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 18,900.0 | 1.02× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,613.3 | 5,521.3 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 14,500.0 | 1.02× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,387.0 | 6,276.8 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 15,800.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,700.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,751.6 | 87,943.3 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,572.5 | 7,416.3 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.5 | 9,300.0 | 1.02× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,782.0 | 5,656.8 | 1.02× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,662.0 | 5,533.5 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,576.5 | 10,336.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,500.0 | 19,050.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 14,750.0 | 1.02× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,941.3 | 5,803.3 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,894.3 | 8,683.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,807.8 | 9,571.3 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,100.0 | 1.02× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,417.3 | 6,261.3 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,918.4 | 11,625.4 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 11,300.0 | 1.03× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,581.5 | 8,356.8 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,669.5 | 9,402.8 | 1.03× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,680.5 | 8,434.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 13,200.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,204.5 | 6,012.0 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,839.5 | 5,657.3 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,949.0 | 4,790.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,704.5 | 5,520.3 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,332.0 | 6,121.5 | 1.03× faster |
| sinh | 1,024 elements | 6,462.3 | 6,245.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,300.0 | 1.04× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,552.3 | 8,257.3 | 1.04× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 10,888.8 | 10,506.3 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 10,800.0 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,726.0 | 5,521.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,103.1 | 8,777.0 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,074.0 | 10,676.5 | 1.04× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,733.8 | 5,524.8 | 1.04× faster |
| log10 | 1,024 elements | 5,287.3 | 5,090.5 | 1.04× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,276.3 | 6,041.8 | 1.04× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,271.8 | 6,035.8 | 1.04× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,973.5 | 8,631.3 | 1.04× faster |
| arcsinh | 1,024 elements | 6,936.8 | 6,664.8 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,505.3 | 5,287.3 | 1.04× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,741.5 | 5,507.5 | 1.04× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,273.0 | 6,017.3 | 1.04× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,746.5 | 5,511.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,651.8 | 8,283.0 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,356.5 | 6,083.8 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,375.0 | 6,095.8 | 1.05× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,301.3 | 6,023.5 | 1.05× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,310.8 | 6,028.5 | 1.05× faster |
| log1p | 1,024 elements | 5,042.8 | 4,809.0 | 1.05× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,382.3 | 6,082.8 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,450.5 | 10,900.0 | 1.05× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,841.8 | 5,560.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,931.8 | 72,144.8 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 11,300.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,100.0 | 1.05× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,537.3 | 7,144.5 | 1.05× faster |
| arccos | 1,024 elements | 4,571.8 | 4,333.3 | 1.06× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,545.3 | 6,197.0 | 1.06× faster |
| arcsin | 1,024 elements | 4,136.3 | 3,911.5 | 1.06× faster |
| Array method: tolist | 3 elements | 141.1 | 133.4 | 1.06× faster |
| sin | 1,024 elements | 4,097.1 | 3,873.0 | 1.06× faster |
| minimum | 1,024 elements | 480.0 | 453.4 | 1.06× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,721.0 | 8,235.3 | 1.06× faster |
| maximum | 1,024 elements | 479.6 | 452.8 | 1.06× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 9,155.0 | 8,628.8 | 1.06× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,390.3 | 6,023.0 | 1.06× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 9,151.5 | 8,623.8 | 1.06× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,659.5 | 3,439.5 | 1.06× faster |
| expm1 | 1,024 elements | 3,901.8 | 3,663.3 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,245.7 | 1,169.2 | 1.07× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,909.5 | 5,538.0 | 1.07× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,671.5 | 3,430.8 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,400.0 | 1.07× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,863.8 | 5,451.8 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,055.9 | 11,127.0 | 1.08× faster |
| tan | 1,024 elements | 4,477.3 | 4,118.3 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,957.4 | 8,223.8 | 1.09× faster |
| true divide | 1,024 elements | 494.8 | 452.4 | 1.09× faster |
| arctan | 1,024 elements | 3,601.8 | 3,287.3 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,729.6 | 66,976.3 | 1.10× faster |
| cos | 1,024 elements | 4,466.6 | 4,051.9 | 1.10× faster |
| Array method: tolist | 1,024 elements | 17,028.0 | 15,437.0 | 1.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,710.2 | 10,596.9 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,409.8 | 8,481.3 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,433.6 | 8,497.7 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.1 | 1.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,712.3 | 3,339.8 | 1.11× faster |
| sin out | 512 elements | 2,280.0 | 2,050.0 | 1.11× faster |
| Array method: max | 1,024 elements | 532.9 | 475.3 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,118.4 | 8,095.7 | 1.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 920.0 | 810.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,214.1 | 8,107.8 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.5 | 2,500.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,918.8 | 51,634.8 | 1.14× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,999.8 | 14,879.6 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,800.0 | 11,200.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 191.5 | 167.5 | 1.14× faster |
| Output reuse: cumsum **Below 2.0×** | 512 × 32, float64, transposed, axis 0 | 94,207.5 | 82,260.7 | 1.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 920.0 | 800.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 193.3 | 167.5 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,462.5 | 2,977.5 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,277.7 | 7,974.2 | 1.16× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,782.6 | 16,109.8 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| pow | 1,024 elements | 6,867.2 | 5,881.7 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 246.8 | 211.3 | 1.17× faster |
| bincount | 1,024 elements | 1,256.3 | 1,074.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,275.0 | 7,906.7 | 1.17× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,186.0 | 8,655.8 | 1.18× faster |
| power | 1,024 elements | 7,213.7 | 6,126.8 | 1.18× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,229.3 | 16,242.3 | 1.18× faster |
| Array method: min | 1,024 elements | 550.5 | 464.4 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,378.9 | 2,003.9 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,461.8 | 1,226.8 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 737.0 | 614.8 | 1.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,384.0 | 7,819.9 | 1.20× faster |
| divide | 1,024 elements | 522.8 | 435.2 | 1.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,380.1 | 6,140.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.3 | 122.5 | 1.20× faster |
| Array method: ravel | 3 elements | 113.2 | 94.0 | 1.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,878.1 | 8,202.0 | 1.20× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 403.3 | 333.8 | 1.21× faster |
| Array protocol: reversed | 3 int64 elements | 289.0 | 239.1 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 2,600.0 | 1.21× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 14,186.8 | 11,709.0 | 1.21× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,268.8 | 4,345.0 | 1.21× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,574.3 | 11,189.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 4,200.0 | 1.21× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 395.0 | 324.5 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| log2 | 1,024 elements | 3,633.5 | 2,971.5 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,800.0 | 8,800.0 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,600.0 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 2,550.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| logical and | 1,024 elements | 799.5 | 646.6 | 1.24× faster |
| Array method: reshape | 1,024 elements | 187.7 | 151.5 | 1.24× faster |
| Array method: ravel | 1,024 elements | 112.4 | 90.7 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.0 | 3,900.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 47,638.2 | 38,221.9 | 1.25× faster |
| fmin | 1,024 elements | 511.0 | 409.5 | 1.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,222.3 | 6,580.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 1,024 elements | 1,000.0 | 799.9 | 1.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,510.1 | 21,185.1 | 1.25× faster |
| fmax | 1,024 elements | 514.5 | 411.0 | 1.25× faster |
| log | 1,024 elements | 3,637.0 | 2,905.0 | 1.25× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,563.5 | 6,036.5 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,700.0 | 1.26× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,262.8 | 4,176.0 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,144.9 | 1,691.0 | 1.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,200.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,750.1 | 20,180.1 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,760.1 | 20,160.1 | 1.28× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 392.3 | 306.5 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| fmin.different | 1,024 elements | 489.0 | 381.3 | 1.28× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 417.0 | 325.0 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 699.9 | 1.29× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 395.5 | 306.8 | 1.29× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,882.6 | 11,523.6 | 1.29× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 399.7 | 309.3 | 1.29× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 399.5 | 309.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,773.8 | 3,651.5 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,835.2 | 21,215.1 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 2,400.0 | 1.31× faster |
| Arguments: bincount weights | 512 elements | 1,035.0 | 780.0 | 1.33× faster |
| right shift | 1,024 elements | 588.6 | 441.8 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| ptp | 1,024 elements | 1,668.8 | 1,249.3 | 1.34× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,858.8 | 3,614.3 | 1.34× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 340,254.1 | 252,951.5 | 1.35× faster |
| random.rand | 1,024 elements | 4,088.8 | 3,036.3 | 1.35× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 373.2 | 276.8 | 1.35× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,918.5 | 8,830.0 | 1.35× faster |
| zeros | 1,024 elements | 228.0 | 168.8 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,350.0 | 6,900.0 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,345.0 | 990.0 | 1.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,420.1 | 20,170.1 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| sqrt out | 512 elements | 490.0 | 360.0 | 1.36× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,740.3 | 3,475.8 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,050.0 | 1.37× faster |
| isnan | 1,024 elements | 386.5 | 282.2 | 1.37× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,690.1 | 20,190.1 | 1.37× faster |
| trunc | 1,024 elements | 423.7 | 308.8 | 1.37× faster |
| sqrt | 1,024 elements | 623.7 | 454.2 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 799.9 | 1.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,205.2 | 21,235.2 | 1.38× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,912.8 | 3,559.3 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,550.0 | 6,900.1 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 130.0 | 1.38× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,576.5 | 3,304.0 | 1.39× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 350.0 | 252.3 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,550.8 | 1,834.8 | 1.39× faster |
| exp | 1,024 elements | 3,207.8 | 2,302.8 | 1.39× faster |
| Array method: reshape | 3 elements | 195.5 | 140.3 | 1.39× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,878.0 | 3,499.8 | 1.39× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,411.0 | 1,012.2 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,675.4 | 1,918.0 | 1.39× faster |
| count nonzero | 1,024 elements | 507.2 | 363.5 | 1.40× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,176.5 | 842.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,700.0 | 1.41× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 10,790.6 | 7,615.0 | 1.42× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 980.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 319.3 | 223.2 | 1.43× faster |
| unique | 1,024 elements | 8,884.5 | 6,202.9 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 3,700.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,226.1 | 855.8 | 1.43× faster |
| operator.right shift | 1,024 elements | 617.9 | 431.2 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,863.3 | 1,995.3 | 1.44× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 454,181.7 | 316,239.8 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,830.5 | 1,958.6 | 1.45× faster |
| square | 1,024 elements | 423.3 | 292.5 | 1.45× faster |
| random.seed | seed value | 1,394.5 | 962.3 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,350.0 | 8,500.0 | 1.45× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 7,451.8 | 5,126.5 | 1.45× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,952.5 | 3,405.5 | 1.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,335.2 | 20,145.2 | 1.46× faster |
| divmod | 1,024 elements | 5,287.8 | 3,622.4 | 1.46× faster |
| isinf | 1,024 elements | 391.5 | 268.0 | 1.46× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,425.1 | 1,660.0 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 8,000.0 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 415.3 | 283.6 | 1.46× faster |
| operator.divmod | 1,024 elements | 1,981.2 | 1,352.3 | 1.47× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,077.4 | 1,415.6 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 7,700.0 | 1.47× faster |
| hypot | 1,024 elements | 4,552.2 | 3,096.2 | 1.47× faster |
| ceil | 1,024 elements | 408.9 | 277.5 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,350.5 | 7,700.0 | 1.47× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 335.5 | 226.5 | 1.48× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 326.0 | 219.8 | 1.48× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 1,749.3 | 1,176.3 | 1.49× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,044.0 | 1,372.3 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,290.6 | 864.7 | 1.49× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 893.5 | 597.3 | 1.50× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 870.8 | 582.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,562.8 | 5,037.3 | 1.50× faster |
| nvarray | 3 elements | 154.5 | 102.2 | 1.51× faster |
| logical xor | 1,024 elements | 900.4 | 594.3 | 1.52× faster |
| float64 | scalar 1,024 | 123.5 | 81.5 | 1.52× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,700.0 | 1.52× faster |
| float64 | scalar 3 | 124.3 | 81.8 | 1.52× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 337.0 | 221.5 | 1.52× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.0 | 224.0 | 1.52× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 367.5 | 241.3 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,900.0 | 1.53× faster |
| floor | 1,024 elements | 425.0 | 277.4 | 1.53× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,977.8 | 3,239.5 | 1.54× faster |
| negative | 1,024 elements | 420.0 | 273.1 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| rint | 1,024 elements | 442.8 | 287.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 368.8 | 238.5 | 1.55× faster |
| integer mod | 1,024 elements, int64 | 1,660.3 | 1,072.1 | 1.55× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 303.5 | 195.8 | 1.55× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 703.0 | 453.0 | 1.55× faster |
| Output reuse: bitwise and **Below 2.0×** | 512 × 3, int64 | 701.8 | 452.0 | 1.55× faster |
| Output reuse: vecdot **Below 2.0×** | 512 × 3, float64 | 2,598.0 | 1,673.0 | 1.55× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 311.0 | 200.0 | 1.55× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,743.6 | 7,531.5 | 1.56× faster |
| Output reuse: bitwise or **Below 2.0×** | 512 × 3, int64 | 705.0 | 450.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,110.1 | 3,900.1 | 1.57× faster |
| Output reuse: bitwise xor **Below 2.0×** | 512 × 3, int64 | 706.3 | 449.7 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| abs | 1,024 elements | 438.8 | 279.0 | 1.57× faster |
| multiply | 1,024 elements | 506.8 | 321.6 | 1.58× faster |
| nvarray | 1,024 elements | 231.2 | 146.5 | 1.58× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.5 | 217.2 | 1.58× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 386,061.6 | 244,007.0 | 1.58× faster |
| subtract | 1,024 elements | 485.0 | 306.2 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.5 | 2,300.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| integer divmod | 1,024 elements, int64 | 1,988.4 | 1,251.8 | 1.59× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 290.0 | 182.5 | 1.59× faster |
| integer remainder | 1,024 elements, int64 | 1,703.8 | 1,070.2 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,100.0 | 3,830.0 | 1.59× faster |
| add | 1,024 elements | 477.5 | 298.9 | 1.60× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 490,115.5 | 306,484.9 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 293.3 | 183.0 | 1.60× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,630.0 | 3,507.8 | 1.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,935.0 | 1,825.0 | 1.61× faster |
| remainder | 1,024 elements | 4,985.6 | 3,099.1 | 1.61× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,708.9 | 1,061.9 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 8,200.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 7,700.0 | 1.61× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,396.6 | 13,893.3 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 7,500.0 | 1.61× faster |
| random.uniform | 1,024 elements | 5,095.3 | 3,157.3 | 1.61× faster |
| integer operator.negative | 1,024 elements, int64 | 452.9 | 280.6 | 1.61× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 757.3 | 469.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,297.8 | 1,420.5 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,671.1 | 2,884.8 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,671.1 | 2,882.8 | 1.62× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 756.0 | 466.2 | 1.62× faster |
| around.decimals | 1,024 elements | 2,318.8 | 1,428.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 7,450.5 | 1.62× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 502.5 | 309.0 | 1.63× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 767.5 | 471.8 | 1.63× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 754.0 | 462.8 | 1.63× faster |
| absolute | 1,024 elements | 432.9 | 265.5 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,789.8 | 1,096.9 | 1.63× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.0 | 241.5 | 1.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,130.0 | 690.0 | 1.64× faster |
| mod | 1,024 elements | 4,919.9 | 2,996.9 | 1.64× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 850.5 | 517.0 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 452.5 | 275.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,834.4 | 1,114.8 | 1.65× faster |
| logical not | 1,024 elements | 751.7 | 456.5 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| iterable | 1,024 elements | 114.5 | 69.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| empty | 1,024 elements | 183.7 | 111.1 | 1.65× faster |
| iterable | 3 elements | 114.2 | 69.0 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,200.0 | 1.66× faster |
| Column-major output: square | 16 × 8, float64, transposed | 325.5 | 195.8 | 1.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 246.7 | 148.1 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,000.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| integer less | 1,024 elements, int64 | 439.0 | 263.3 | 1.67× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,260.0 | 1.67× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 830.5 | 497.8 | 1.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 635.0 | 380.0 | 1.67× faster |
| integer greater equal | 1,024 elements, int64 | 438.5 | 262.4 | 1.67× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 273.3 | 163.5 | 1.67× faster |
| floor divide | 1,024 elements | 5,112.0 | 3,054.3 | 1.67× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 425.5 | 254.2 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 11,050.0 | 6,600.0 | 1.67× faster |
| integer greater | 1,024 elements, int64 | 461.4 | 275.5 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,100.0 | 7,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 2,200.0 | 1.68× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 367.5 | 218.0 | 1.69× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 351.7 | 208.5 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,750.5 | 1.69× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 357.2 | 211.5 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,801.2 | 1,656.3 | 1.69× faster |
| power | 3 elements | 300.6 | 177.7 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,550.0 | 1.69× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 708.0 | 416.7 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| integer add | 1,024 elements, int64 | 517.7 | 304.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 2,700.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| empty | 3 elements | 155.8 | 91.2 | 1.71× faster |
| pow | 3 elements | 310.2 | 181.5 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.1 | 760.0 | 1.71× faster |
| zeros | 3 elements | 154.6 | 90.2 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 350.0 | 1.71× faster |
| greater | 1,024 elements | 452.9 | 264.0 | 1.72× faster |
| Array method: astype | 1,024 elements | 501.5 | 292.1 | 1.72× faster |
| Output reuse: logical xor **Below 2.0×** | 512 × 3, float64 | 1,123.0 | 654.0 | 1.72× faster |
| isfinite | 1,024 elements | 383.0 | 223.0 | 1.72× faster |
| sign | 1,024 elements | 784.2 | 455.2 | 1.72× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,140.0 | 660.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 459.5 | 265.9 | 1.73× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 572.0 | 331.0 | 1.73× faster |
| Column-major output: add | 16 × 8, float64, transposed | 361.0 | 208.8 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.4 | 1,831.3 | 1.73× faster |
| less equal | 1,024 elements | 456.0 | 263.5 | 1.73× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.5 | 233.0 | 1.73× faster |
| less | 1,024 elements | 454.2 | 262.1 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,250.0 | 1.73× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,400.0 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 464.7 | 267.7 | 1.74× faster |
| greater equal | 1,024 elements | 457.4 | 263.0 | 1.74× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 341.8 | 196.5 | 1.74× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 13,416.8 | 7,706.0 | 1.74× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 704.8 | 404.7 | 1.74× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 312.3 | 179.3 | 1.74× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 304.7 | 174.8 | 1.74× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 731.5 | 419.5 | 1.74× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,233.5 | 1,279.0 | 1.75× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,331.3 | 1,904.0 | 1.75× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 572.2 | 327.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,184.4 | 1,815.2 | 1.75× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 11,073.0 | 6,310.0 | 1.75× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 509,054.6 | 289,372.6 | 1.76× faster |
| fmax | 3 elements | 281.8 | 160.0 | 1.76× faster |
| integer equal | 1,024 elements, int64 | 458.6 | 260.3 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| vecdot | 1,024 elements | 854.2 | 484.2 | 1.76× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 357.3 | 202.5 | 1.76× faster |
| integer operator.less | 1,024 elements, int64 | 460.5 | 260.8 | 1.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 461.1 | 261.0 | 1.77× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 11,571.8 | 6,543.5 | 1.77× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 578.5 | 326.8 | 1.77× faster |
| bitwise invert | 1,024 elements | 506.6 | 286.1 | 1.77× faster |
| integer operator.equal | 1,024 elements, int64 | 486.7 | 274.8 | 1.77× faster |
| equal | 1,024 elements | 460.0 | 259.7 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,985.9 | 1,683.2 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 708.6 | 398.8 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| operator.left shift | 1,024 elements | 585.3 | 329.2 | 1.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,166.0 | 1,217.6 | 1.78× faster |
| invert | 1,024 elements | 484.1 | 271.9 | 1.78× faster |
| Array method: flatten | 1,024 elements | 348.7 | 195.8 | 1.78× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,516.0 | 1,974.0 | 1.78× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.5 | 183.7 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,618.0 | 906.3 | 1.79× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 367.5 | 205.5 | 1.79× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 297.3 | 166.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,586.3 | 1,441.0 | 1.79× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 13,121.8 | 7,310.8 | 1.79× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,760.0 | 980.0 | 1.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,300.2 | 15,745.1 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 501.3 | 278.7 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 443.0 | 246.1 | 1.80× faster |
| left shift | 1,024 elements | 566.0 | 314.4 | 1.80× faster |
| arcsinh | 3 elements | 254.8 | 141.5 | 1.80× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 311.0 | 172.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,800.0 | 1.81× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 316.3 | 175.0 | 1.81× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 294.3 | 162.8 | 1.81× faster |
| integer not equal | 1,024 elements, int64 | 475.7 | 263.0 | 1.81× faster |
| bitwise not | 1,024 elements | 508.4 | 281.0 | 1.81× faster |
| fmin | 3 elements | 286.8 | 158.5 | 1.81× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 2,469.0 | 1,363.5 | 1.81× faster |
| take | 1,024 elements | 1,450.8 | 801.2 | 1.81× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| subtract | 3 elements | 294.1 | 162.1 | 1.81× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 329.5 | 181.5 | 1.82× faster |
| Array method: copy | 1,024 elements | 350.7 | 192.9 | 1.82× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 345.0 | 189.7 | 1.82× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 404.8 | 222.3 | 1.82× faster |
| Column-major output: less | 16 × 8, float64, transposed | 363.3 | 199.5 | 1.82× faster |
| integer operator.add | 1,024 elements, int64 | 535.8 | 294.2 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.5 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,250.0 | 1.82× faster |
| concatenate | 1,024 elements | 723.5 | 396.5 | 1.82× faster |
| sinh | 3 elements | 252.7 | 138.3 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 444.5 | 242.6 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 900.0 | 1.83× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 329.5 | 179.7 | 1.83× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 381.5 | 207.8 | 1.84× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 342.8 | 186.7 | 1.84× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 281.0 | 153.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,314.1 | 2,890.2 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 718.4 | 390.6 | 1.84× faster |
| multiply | 3 elements | 285.4 | 155.1 | 1.84× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 344.5 | 187.0 | 1.84× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 290.5 | 157.5 | 1.84× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 345.0 | 187.0 | 1.84× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 345.0 | 187.0 | 1.84× faster |
| signbit | 1,024 elements | 360.0 | 194.8 | 1.85× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 331.0 | 179.0 | 1.85× faster |
| Output reuse: bitwise and **Below 2.0×** | 8 × 3, int64 | 402.8 | 217.3 | 1.85× faster |
| concatenate | 3 elements | 400.5 | 215.8 | 1.86× faster |
| Output reuse: bitwise or **Below 2.0×** | 8 × 3, int64 | 402.5 | 216.7 | 1.86× faster |
| square | 3 elements | 246.3 | 132.5 | 1.86× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 325.8 | 175.0 | 1.86× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 2,900.0 | 1.86× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,180.3 | 4,390.3 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,115.6 | 1,671.9 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| Array method: copy | 3 elements | 191.3 | 102.6 | 1.86× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 470.0 | 252.0 | 1.87× faster |
| Output reuse: bitwise xor **Below 2.0×** | 8 × 3, int64 | 403.8 | 216.5 | 1.87× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 355.0 | 190.0 | 1.87× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 381.3 | 204.0 | 1.87× faster |
| isclose | 128 × 128, strided float64, broadcast column | 48,775.2 | 26,090.4 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,300.0 | 1.87× faster |
| not equal | 1,024 elements | 519.0 | 277.4 | 1.87× faster |
| Array method: all | 1,024 elements | 912.9 | 487.7 | 1.87× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 281.8 | 150.5 | 1.87× faster |
| log10 | 3 elements | 248.0 | 132.3 | 1.87× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 356.8 | 190.3 | 1.87× faster |
| log1p | 3 elements | 245.5 | 130.8 | 1.88× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 350.8 | 186.8 | 1.88× faster |
| Array method: flatten | 3 elements | 193.2 | 102.7 | 1.88× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 383.8 | 204.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,288.3 | 1,745.7 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,750.0 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 709.4 | 375.8 | 1.89× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 471.5 | 249.7 | 1.89× faster |
| sin out | 8 elements | 340.0 | 180.0 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.0 | 181.0 | 1.89× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.2 | 211.8 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| frombuffer.writable | 3 elements | 202.2 | 106.7 | 1.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,165.6 | 1,142.6 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 500.0 | 1.90× faster |
| arcsin | 3 elements | 249.5 | 131.2 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 363.3 | 191.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 887.1 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,010.0 | 15,250.0 | 1.90× faster |
| log2 | 3 elements | 240.3 | 126.3 | 1.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,750.0 | 6,700.0 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 305.7 | 160.6 | 1.90× faster |
| around.decimals | 3 elements | 1,756.3 | 921.5 | 1.91× faster |
| integer operator.invert | 1,024 elements, int64 | 507.2 | 266.1 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 6,500.0 | 1.91× faster |
| Arguments: take clip | 512 × 3, float64 | 1,930.0 | 1,010.0 | 1.91× faster |
| expm1 | 3 elements | 248.5 | 130.0 | 1.91× faster |
| integer abs | 1,024 elements, int64 | 508.7 | 265.6 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,600.0 | 7,100.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,500.0 | 6,000.0 | 1.92× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,808.1 | 1,462.6 | 1.92× faster |
| argmax | 1,024 elements | 1,132.7 | 588.0 | 1.93× faster |
| integer operator.not equal | 1,024 elements, int64 | 502.0 | 260.3 | 1.93× faster |
| array | 3 elements | 268.2 | 138.8 | 1.93× faster |
| log | 3 elements | 241.0 | 124.7 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 204.5 | 105.8 | 1.93× faster |
| allclose | 128 × 128, strided float64, broadcast column | 50,979.7 | 26,371.4 | 1.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,350.0 | 3,800.0 | 1.93× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 637.0 | 329.0 | 1.94× faster |
| add | 3 elements | 289.5 | 149.4 | 1.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 6,450.0 | 1.94× faster |
| Column-major output: add | 16 × 8, int64, transposed | 364.8 | 188.2 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,694.1 | 873.4 | 1.94× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 498.8 | 257.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 2,700.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,400.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,400.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,500.0 | 5,900.0 | 1.95× faster |
| signbit | 3 elements | 243.0 | 124.5 | 1.95× faster |
| arctan | 3 elements | 247.0 | 126.5 | 1.95× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 394.5 | 202.0 | 1.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,090.1 | 1,070.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 215.0 | 1.95× faster |
| isfinite | 3 elements | 245.2 | 125.5 | 1.95× faster |
| integer operator.absolute | 1,024 elements, int64 | 508.4 | 260.2 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 430.0 | 220.0 | 1.95× faster |
| empty like | 3 elements | 223.5 | 114.2 | 1.96× faster |
| integer maximum | 1,024 elements, int64 | 473.8 | 241.7 | 1.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,650.5 | 3,900.0 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 508.3 | 259.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 342.8 | 174.5 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 482.0 | 245.3 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,035.9 | 1,035.5 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 3,100.0 | 1.97× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.3 | 173.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,804.3 | 914.5 | 1.97× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 272.0 | 137.8 | 1.97× faster |
| isnan | 3 elements | 244.5 | 123.8 | 1.97× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 52,105.3 | 26,362.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 245.2 | 124.0 | 1.98× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.7 | 173.8 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 1,611.7 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,221.9 | 1,628.5 | 1.98× faster |
| floor divide | 3 elements | 288.6 | 145.8 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,698.8 | 857.8 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,019.5 | 1,018.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 657.3 | 331.2 | 1.98× faster |
| isinf | 3 elements | 244.8 | 123.3 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,726.6 | 1,373.1 | 1.99× faster |
| integer operator.multiply | 1,024 elements, int64 | 689.0 | 346.7 | 1.99× faster |
| linalg.norm | 1,024 elements | 1,252.5 | 629.6 | 1.99× faster |
| exp | 3 elements | 245.8 | 123.5 | 1.99× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 344.0 | 172.8 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 980.9 | 492.2 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 714.1 | 358.2 | 1.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,371.5 | 1,189.5 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,525.0 | 1,266.4 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,034.8 | 1,019.5 | 2.00× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 344.3 | 172.5 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,552.4 | 777.5 | 2.00× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.5 | 172.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,876.6 | 1,439.1 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,650.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 210.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,590.1 | 15,290.1 | 2.00× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 345.0 | 172.2 | 2.00× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 522.0 | 259.8 | 2.01× faster |
| bitwise and | 1,024 elements | 545.3 | 271.0 | 2.01× faster |
| fmin.different | 3 elements | 261.2 | 129.5 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 5,800.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,128.1 | 1,054.7 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 735.9 | 364.1 | 2.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,191.4 | 1,081.3 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,350.0 | 5,600.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,350.0 | 5,600.0 | 2.03× faster |
| copy | 1,024 elements | 486.5 | 240.0 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,657.0 | 1,309.4 | 2.03× faster |
| column stack | 1,024 elements | 1,725.8 | 850.3 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 733.2 | 360.9 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 6,150.5 | 2.03× faster |
| Arguments: astype dtype | 8 × 3, float64 | 285.0 | 140.0 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 1,297.8 | 637.5 | 2.04× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,482.3 | 726.3 | 2.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 613.3 | 300.4 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,822.7 | 892.2 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 247.7 | 121.2 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 728.9 | 356.2 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 972.7 | 475.0 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,920.2 | 16,075.1 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,433.6 | 1,187.9 | 2.05× faster |
| integer pow | 1,024 elements, int64 | 1,624.4 | 792.8 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,141.8 | 2,507.4 | 2.05× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,299.5 | 1,121.2 | 2.05× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 195.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 207.3 | 101.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,125.0 | 2,494.9 | 2.05× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,971.3 | 7,772.3 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 925.8 | 450.5 | 2.06× faster |
| divide | 3 elements | 276.6 | 134.4 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| where(condition): 1d | 8 elements | 350.0 | 170.0 | 2.06× faster |
| integer power | 1,024 elements, int64 | 1,550.9 | 752.6 | 2.06× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 241.8 | 117.3 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 324.1 | 157.0 | 2.06× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| sqrt out | 8 elements | 310.0 | 150.0 | 2.07× faster |
| integer minimum | 1,024 elements, int64 | 500.8 | 242.2 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 532.5 | 257.4 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,298.4 | 1,110.9 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,278.1 | 1,584.4 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 550.5 | 266.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,766.4 | 852.3 | 2.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 621.5 | 299.6 | 2.07× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,655.5 | 797.3 | 2.08× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,010.1 | 3,370.0 | 2.08× faster |
| normalize | 1,024 elements | 2,016.5 | 969.3 | 2.08× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 394.0 | 189.2 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,008.2 | 964.1 | 2.08× faster |
| copy | 3 elements | 309.3 | 148.3 | 2.09× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 420.5 | 201.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 948.4 | 453.9 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,754.3 | 838.3 | 2.09× faster |
| Output reuse: power | 8 × 3, float64 | 489.5 | 233.8 | 2.09× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,111.0 | 7,216.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,994.5 | 1,429.7 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.8 | 1,098.4 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 719.9 | 343.4 | 2.10× faster |
| arctan2 | 3 elements | 300.9 | 143.5 | 2.10× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,260.0 | 600.0 | 2.10× faster |
| Arguments: empty like shape | 512 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,840.2 | 875.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 585.0 | 277.5 | 2.11× faster |
| operator.xor | 1,024 elements | 538.2 | 255.3 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 950.5 | 450.5 | 2.11× faster |
| unique: return counts | 512 elements | 7,500.1 | 3,550.0 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 455.0 | 215.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 735.9 | 347.7 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,834.0 | 865.6 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,110.5 | 996.1 | 2.12× faster |
| empty like | 1,024 elements | 243.5 | 114.8 | 2.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.0 | 105.0 | 2.12× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,866.5 | 7,468.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 599.2 | 282.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,999.2 | 939.8 | 2.13× faster |
| bitwise or | 1,024 elements | 559.6 | 262.9 | 2.13× faster |
| 3D vector component-wise multiplication | pre-existing rows | 332.0 | 155.7 | 2.13× faster |
| Arguments: tobytes order | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 418.8 | 196.1 | 2.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,017.2 | 944.1 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,869.2 | 874.2 | 2.14× faster |
| isscalar | 3 elements | 567.8 | 265.2 | 2.14× faster |
| integer divide | 1,024 elements, int64 | 1,366.6 | 638.1 | 2.14× faster |
| size | 1,024 elements | 196.0 | 91.5 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 597.3 | 278.5 | 2.14× faster |
| ndim | 1,024 elements | 160.0 | 74.5 | 2.15× faster |
| Array method: astype | 3 elements | 261.0 | 121.3 | 2.15× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 970.0 | 450.0 | 2.16× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 510.7 | 236.8 | 2.16× faster |
| bitwise xor | 1,024 elements | 559.9 | 259.6 | 2.16× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 488.8 | 226.3 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 403.5 | 186.7 | 2.16× faster |
| isscalar | 1,024 elements | 564.0 | 260.8 | 2.16× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 650.0 | 300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 606.3 | 279.7 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,049.2 | 944.5 | 2.17× faster |
| size | 3 elements | 198.3 | 91.2 | 2.17× faster |
| Output reuse: radians | 8 × 3, float64 | 221.0 | 101.5 | 2.18× faster |
| true divide | 3 elements | 280.7 | 128.9 | 2.18× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 992.0 | 455.5 | 2.18× faster |
| ndim | 3 elements | 160.2 | 73.5 | 2.18× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 504.3 | 231.3 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,165.2 | 993.0 | 2.18× faster |
| integer operator.subtract | 1,024 elements, int64 | 554.7 | 254.3 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 477.4 | 218.8 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 472.3 | 216.4 | 2.18× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,397.8 | 640.1 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,174.6 | 995.3 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,903.9 | 871.1 | 2.19× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 245.0 | 112.0 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,510.0 | 690.0 | 2.19× faster |
| fromiter | 3 elements | 438.5 | 200.2 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 763.3 | 348.4 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,988.3 | 1,363.7 | 2.19× faster |
| rad2deg | 3 elements | 276.7 | 126.2 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,746.9 | 2,621.1 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 474.6 | 216.4 | 2.19× faster |
| deg2rad | 3 elements | 261.9 | 119.2 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 7,100.0 | 2.20× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,340.2 | 1,974.6 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 593.5 | 270.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 955.5 | 434.4 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 401.5 | 182.5 | 2.20× faster |
| integer not equal | 3 elements, int64 | 286.9 | 130.3 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 411.3 | 186.7 | 2.20× faster |
| rint | 3 elements | 247.2 | 112.2 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 499.3 | 226.5 | 2.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 405.5 | 183.7 | 2.21× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,898.1 | 7,201.5 | 2.21× faster |
| Output reuse: less | 512 × 3, float64 | 530.8 | 240.3 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 700.8 | 317.2 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 564.4 | 255.3 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 728.1 | 328.9 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 846.9 | 382.4 | 2.21× faster |
| Output reuse: equal | 512 × 3, float64 | 530.5 | 239.2 | 2.22× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,310.0 | 590.0 | 2.22× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 628.1 | 282.4 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,350.5 | 6,900.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 748.8 | 336.3 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,700.0 | 7,500.0 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 719.1 | 322.7 | 2.23× faster |
| radians | 3 elements | 266.1 | 119.2 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 805.9 | 360.9 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 777.4 | 347.7 | 2.24× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 554.5 | 248.0 | 2.24× faster |
| integer remainder | 3 elements, int64 | 276.6 | 123.6 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 519.3 | 232.0 | 2.24× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,172.8 | 1,417.0 | 2.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 535.5 | 239.0 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 763.3 | 340.6 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 745.3 | 332.4 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,250.5 | 5,900.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 851.2 | 378.9 | 2.25× faster |
| integer less equal | 3 elements, int64 | 284.4 | 126.5 | 2.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 331.4 | 147.4 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 624.3 | 277.5 | 2.25× faster |
| in-place left shift | 3 elements | 899.9 | 400.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 551.5 | 245.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,432.0 | 636.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 529.0 | 234.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 1,950.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 780.5 | 345.7 | 2.26× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 896.1 | 396.9 | 2.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 540.0 | 239.0 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 350.0 | 2.26× faster |
| fabs | 3 elements | 236.0 | 104.3 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 6,800.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 783.2 | 345.3 | 2.27× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 233.7 | 103.0 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 778.5 | 343.0 | 2.27× faster |
| degrees | 3 elements | 267.3 | 117.7 | 2.27× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 766.0 | 337.2 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,050.5 | 5,300.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 5,800.0 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 791.8 | 347.7 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,622.7 | 1,151.6 | 2.28× faster |
| 3D vector addition | pre-existing rows | 330.5 | 145.1 | 2.28× faster |
| nanmax | 1,024 elements, finite/NaN | 1,829.5 | 802.5 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,445.5 | 633.8 | 2.28× faster |
| operator.divmod | 3 elements | 653.6 | 286.3 | 2.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,793.4 | 1,223.4 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.5 | 255.5 | 2.29× faster |
| integer mod | 3 elements, int64 | 277.4 | 121.2 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 732.0 | 319.5 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 702.0 | 306.3 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 550.5 | 240.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.0 | 91.0 | 2.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,930.0 | 840.0 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,278.1 | 1,425.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,300.0 | 2.30× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 527.7 | 228.5 | 2.31× faster |
| column stack | 3 elements | 1,163.5 | 503.8 | 2.31× faster |
| reshape | 1,024 elements | 517.5 | 224.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 757.4 | 327.3 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 793.8 | 343.0 | 2.31× faster |
| 2D vector addition | pre-existing rows | 337.1 | 145.6 | 2.32× faster |
| not equal | 3 elements | 304.0 | 131.3 | 2.32× faster |
| trunc | 3 elements | 244.3 | 105.5 | 2.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,500.5 | 6,681.5 | 2.32× faster |
| Array protocol: unpickle | 3 int64 elements | 2,521.6 | 1,085.8 | 2.32× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,785.0 | 6,365.0 | 2.32× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,819.5 | 21,855.1 | 2.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 615.8 | 264.5 | 2.33× faster |
| Output reuse: greater | 512 × 3, float64 | 556.0 | 238.7 | 2.33× faster |
| integer less | 3 elements, int64 | 281.8 | 120.9 | 2.33× faster |
| integer add | 3 elements, int64 | 296.9 | 127.3 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| where(condition): 2d | 8 × 2 | 560.0 | 240.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: fromiter count | 8 Python integers | 630.0 | 270.0 | 2.33× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 210.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 769.9 | 329.7 | 2.34× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.0 | 86.5 | 2.34× faster |
| atleast 1d | 1,024 elements | 208.7 | 89.3 | 2.34× faster |
| copysign | 1,024 elements | 780.5 | 333.8 | 2.34× faster |
| atleast 1d | 3 elements | 210.5 | 90.0 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 757.0 | 323.4 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 752.7 | 321.5 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 285.3 | 121.5 | 2.35× faster |
| copysign | 3 elements | 274.8 | 117.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,168.0 | 3,049.0 | 2.35× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 22,910.1 | 9,705.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,660.9 | 1,124.6 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 746.5 | 315.2 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 303.4 | 128.1 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 750.4 | 316.8 | 2.37× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,730.1 | 730.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 752.0 | 317.2 | 2.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 787.1 | 332.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 712.5 | 300.0 | 2.38× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 800.0 | 2.38× faster |
| ceil | 3 elements | 254.3 | 107.0 | 2.38× faster |
| logical and | 3 elements | 302.2 | 127.1 | 2.38× faster |
| atleast 2d | 1,024 elements | 387.5 | 162.8 | 2.38× faster |
| logical or | 1,024 elements | 793.9 | 333.3 | 2.38× faster |
| greater equal | 3 elements | 300.1 | 125.8 | 2.39× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 896.5 | 375.8 | 2.39× faster |
| where | 1,024 elements | 1,211.5 | 507.6 | 2.39× faster |
| integer floor divide | 3 elements, int64 | 283.0 | 118.4 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 793.8 | 332.0 | 2.39× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,941.0 | 3,315.3 | 2.40× faster |
| floor | 3 elements | 268.7 | 112.1 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| in-place bitwise or | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 755.5 | 314.5 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 753.5 | 313.3 | 2.41× faster |
| cos | 3 elements | 272.0 | 113.0 | 2.41× faster |
| less equal | 3 elements | 301.3 | 125.0 | 2.41× faster |
| logical not | 3 elements | 258.0 | 107.0 | 2.41× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,424.3 | 2,663.5 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 782.0 | 324.2 | 2.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 783.6 | 324.2 | 2.42× faster |
| integer divmod | 3 elements, int64 | 656.0 | 271.4 | 2.42× faster |
| Output reuse: floor divide | 8 × 3, float64 | 429.8 | 177.5 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 315.6 | 130.3 | 2.42× faster |
| right shift | 3 elements | 297.0 | 122.6 | 2.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 435.1 | 179.6 | 2.42× faster |
| bitwise invert | 3 elements | 256.1 | 105.7 | 2.42× faster |
| integer equal | 3 elements, int64 | 294.2 | 121.3 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,213.3 | 911.3 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,120.7 | 872.7 | 2.43× faster |
| count nonzero | 16,384 values, packed bool | 816.5 | 336.0 | 2.43× faster |
| squared length | 16,384 values, packed bool | 820.8 | 337.5 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 841.8 | 346.1 | 2.43× faster |
| atleast 2d | 3 elements | 396.0 | 162.5 | 2.44× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,263.3 | 1,338.5 | 2.44× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 471.5 | 193.3 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 797.7 | 327.0 | 2.44× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,984.3 | 3,678.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 767.6 | 314.1 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,428.1 | 993.4 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| sin | 3 elements | 265.3 | 108.5 | 2.45× faster |
| Output reuse: not equal | 512 × 3, float64 | 582.3 | 238.0 | 2.45× faster |
| tan | 3 elements | 266.2 | 108.8 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 999.5 | 407.0 | 2.46× faster |
| frombuffer | 3 elements | 241.5 | 98.3 | 2.46× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,300.0 | 935.0 | 2.46× faster |
| left shift | 3 elements | 285.2 | 115.7 | 2.46× faster |
| integer operator.less equal | 3 elements, int64 | 302.8 | 122.8 | 2.47× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,965.0 | 3,230.0 | 2.47× faster |
| greater | 3 elements | 293.6 | 119.0 | 2.47× faster |
| bincount | 3 elements | 262.3 | 106.3 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 712.5 | 288.7 | 2.47× faster |
| frombuffer | 1,024 elements | 239.5 | 97.0 | 2.47× faster |
| integer greater | 3 elements, int64 | 297.8 | 120.6 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| equal | 3 elements | 306.8 | 124.1 | 2.47× faster |
| unravel index | 3 elements | 557.5 | 225.5 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 304.9 | 123.1 | 2.48× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,385.0 | 960.0 | 2.48× faster |
| less | 3 elements | 300.7 | 120.9 | 2.49× faster |
| arccos | 3 elements | 281.9 | 113.3 | 2.49× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 782.4 | 314.1 | 2.49× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,210.0 | 885.0 | 2.50× faster |
| hypot | 3 elements | 295.9 | 118.4 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 500.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 500.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 751.2 | 300.4 | 2.50× faster |
| bool | scalar 1,024 | 192.3 | 76.8 | 2.50× faster |
| searchsorted | 1,024 elements | 9,473.0 | 3,776.3 | 2.51× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,675.3 | 5,847.8 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 828.1 | 329.7 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 801.6 | 319.1 | 2.51× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 330.0 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 826.6 | 328.1 | 2.52× faster |
| integer maximum | 3 elements, int64 | 292.2 | 115.9 | 2.52× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 876.0 | 347.3 | 2.52× faster |
| nanmin | 1,024 elements, finite/NaN | 1,900.2 | 753.3 | 2.52× faster |
| maximum | 3 elements | 285.9 | 113.2 | 2.53× faster |
| integer operator.add | 3 elements, int64 | 330.5 | 130.8 | 2.53× faster |
| bool | scalar 3 | 196.8 | 77.8 | 2.53× faster |
| invert | 3 elements | 254.0 | 100.4 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,100.0 | 2.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 593.0 | 233.6 | 2.54× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,898.5 | 1,929.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 419.0 | 164.8 | 2.54× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,281.0 | 1,289.8 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 801.6 | 314.8 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,540.2 | 996.9 | 2.55× faster |
| Output reuse: logical not | 8 × 3, float64 | 216.3 | 84.7 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 758.6 | 296.9 | 2.56× faster |
| minimum | 3 elements | 290.8 | 113.8 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 624.2 | 243.8 | 2.56× faster |
| Array protocol: pickle | 3 int64 elements | 3,901.2 | 1,523.2 | 2.56× faster |
| diag | 32 elements | 992.3 | 387.2 | 2.56× faster |
| integer operator.not equal | 3 elements, int64 | 304.5 | 118.8 | 2.56× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 500.0 | 195.0 | 2.56× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 47,197.4 | 18,379.1 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,408.2 | 937.5 | 2.57× faster |
| in-place right shift | 3 elements | 900.0 | 350.0 | 2.57× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,650.0 | 1,030.0 | 2.57× faster |
| integer negative | 3 elements, int64 | 257.3 | 100.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 734.0 | 285.2 | 2.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 611.3 | 237.5 | 2.57× faster |
| bitwise not | 3 elements | 271.9 | 105.6 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,562.1 | 994.5 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.9 | 225.4 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,800.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 621.9 | 241.0 | 2.58× faster |
| integer operator.equal | 3 elements, int64 | 309.2 | 119.8 | 2.58× faster |
| shape | 1,024 elements | 182.5 | 70.7 | 2.58× faster |
| positive | 3 elements | 260.2 | 100.7 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,576.6 | 996.9 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,446.5 | 946.1 | 2.59× faster |
| integer operator.less | 3 elements, int64 | 308.5 | 119.3 | 2.59× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.9 | 227.3 | 2.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,270.1 | 5,130.0 | 2.59× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,190.0 | 460.0 | 2.59× faster |
| integer operator.greater | 3 elements, int64 | 307.9 | 119.0 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 630.9 | 243.8 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 598.4 | 231.2 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 594.9 | 229.7 | 2.59× faster |
| unravel index | 1,024 elements | 1,889.3 | 728.5 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,448.4 | 943.8 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,460.2 | 947.7 | 2.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,327.0 | 1,281.2 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 621.1 | 239.1 | 2.60× faster |
| round.decimals | 3 elements | 1,682.0 | 647.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,507.0 | 1,350.0 | 2.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 500.0 | 2.60× faster |
| shape | 3 elements | 182.3 | 70.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 590.2 | 226.6 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,800.0 | 2.61× faster |
| sign | 3 elements | 262.7 | 100.5 | 2.61× faster |
| transpose | 16 × 64 | 315.7 | 120.7 | 2.62× faster |
| integer positive | 1,024 elements, int64 | 500.2 | 191.2 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,200.0 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 602.3 | 229.7 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,310.1 | 5,070.0 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 654.7 | 249.2 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 735.5 | 279.7 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 655.5 | 249.2 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 713.0 | 271.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 734.4 | 278.9 | 2.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,356.6 | 1,274.6 | 2.63× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,761.0 | 3,703.8 | 2.64× faster |
| operator.floordiv | 3 elements | 324.6 | 122.9 | 2.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,500.1 | 5,110.1 | 2.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 614.5 | 232.4 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.5 | 219.5 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 655.1 | 247.7 | 2.64× faster |
| transpose | 1 × 3 | 319.5 | 120.8 | 2.64× faster |
| operator.right shift | 3 elements | 310.3 | 117.3 | 2.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,716.0 | 1,026.6 | 2.65× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,514.0 | 1,326.3 | 2.65× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,300.0 | 38,947.9 | 2.65× faster |
| Output reuse: sign | 8 × 3, float64 | 216.0 | 81.3 | 2.66× faster |
| Arguments: unique equal nan | 512 elements | 7,230.0 | 2,720.0 | 2.66× faster |
| reshape | 3 elements | 542.3 | 204.0 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,534.4 | 953.1 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 660.9 | 248.4 | 2.66× faster |
| integer positive | 3 elements, int64 | 254.7 | 95.7 | 2.66× faster |
| full | 1,024 elements | 754.0 | 283.2 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.8 | 296.9 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 592.2 | 221.9 | 2.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,322.3 | 869.9 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 655.1 | 245.3 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 695.3 | 260.2 | 2.67× faster |
| diag | 3 elements | 770.7 | 287.8 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 846.1 | 315.6 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,736.3 | 1,019.9 | 2.68× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,271.1 | 6,062.3 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 510.0 | 190.0 | 2.68× faster |
| where(condition): 1d | 512 elements | 1,235.0 | 460.0 | 2.68× faster |
| integer operator.positive | 1,024 elements, int64 | 507.6 | 188.8 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,384.8 | 885.9 | 2.69× faster |
| integer operator.greater equal | 3 elements, int64 | 336.0 | 124.8 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 782.0 | 290.2 | 2.69× faster |
| negative | 3 elements | 257.1 | 95.3 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 662.1 | 245.3 | 2.70× faster |
| 2D vector absolute value | pre-existing rows | 255.4 | 94.6 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,890.0 | 700.0 | 2.70× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| integer abs | 3 elements, int64 | 260.6 | 96.5 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 620.7 | 229.7 | 2.70× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,087.1 | 6,322.0 | 2.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 838.7 | 310.2 | 2.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.6 | 246.9 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 704.3 | 260.2 | 2.71× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 470.5 | 173.8 | 2.71× faster |
| Array method: prod | 3 elements | 464.5 | 171.5 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 667.2 | 246.1 | 2.71× faster |
| amin | 1,024 elements | 1,145.8 | 422.6 | 2.71× faster |
| integer minimum | 3 elements, int64 | 291.3 | 107.4 | 2.71× faster |
| diagonal | 32 × 32 | 515.5 | 190.0 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 694.5 | 255.5 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,336.3 | 858.6 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 622.7 | 228.5 | 2.73× faster |
| abs | 3 elements | 259.2 | 95.1 | 2.73× faster |
| sqrt | 3 elements | 261.4 | 95.9 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.5 | 218.7 | 2.73× faster |
| integer absolute | 3 elements, int64 | 264.3 | 96.8 | 2.73× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,379.3 | 4,167.3 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 832.8 | 304.7 | 2.73× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 692.2 | 253.1 | 2.73× faster |
| logical or | 3 elements | 286.0 | 104.5 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 707.8 | 258.6 | 2.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.6 | 243.8 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 695.3 | 253.9 | 2.74× faster |
| nonzero | 3 elements | 415.0 | 151.5 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,393.0 | 873.1 | 2.74× faster |
| outer | 1,024 elements | 6,439.8 | 2,349.0 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 696.1 | 253.9 | 2.74× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 386.8 | 141.0 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 685.9 | 250.0 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.4 | 218.7 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 835.2 | 303.9 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 669.1 | 243.0 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 662.5 | 240.6 | 2.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,259.0 | 1,182.8 | 2.76× faster |
| Output reuse: invert | 8 × 3, int64 | 206.8 | 75.0 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 601.2 | 218.0 | 2.76× faster |
| integer operator.negative | 3 elements, int64 | 280.4 | 101.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 669.1 | 242.2 | 2.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 783.6 | 283.6 | 2.76× faster |
| count nonzero | 3 elements | 226.7 | 82.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.4 | 250.8 | 2.76× faster |
| logical xor | 3 elements | 300.1 | 108.5 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 309.3 | 111.8 | 2.77× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 798.1 | 288.3 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 784.0 | 282.8 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 258.5 | 93.2 | 2.77× faster |
| diagonal | 1 × 3 | 527.0 | 190.0 | 2.77× faster |
| operator.left shift | 3 elements | 318.8 | 114.9 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| full like | 1,024 elements | 876.5 | 315.5 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 704.3 | 253.1 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 589.8 | 211.7 | 2.79× faster |
| absolute | 3 elements | 276.1 | 99.1 | 2.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 825.0 | 296.1 | 2.79× faster |
| array equal | 1,024 elements | 1,114.5 | 399.8 | 2.79× faster |
| amax | 1,024 elements | 1,096.3 | 392.9 | 2.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 641.0 | 229.7 | 2.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 811.3 | 290.6 | 2.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 798.4 | 285.9 | 2.79× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 678.9 | 243.0 | 2.79× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 696.5 | 249.2 | 2.79× faster |
| eye | 32 × 32 | 1,026.8 | 367.3 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.4 | 238.3 | 2.80× faster |
| eye | 2 × 2 | 763.5 | 273.0 | 2.80× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 386.0 | 138.0 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 287.9 | 102.9 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 789.1 | 282.0 | 2.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 203.7 | 72.7 | 2.80× faster |
| result type | 3 elements | 194.2 | 69.3 | 2.80× faster |
| integer power | 3 elements, int64 | 285.0 | 101.7 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 703.9 | 250.4 | 2.81× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,396.0 | 4,049.3 | 2.81× faster |
| Output reuse: abs | 8 × 3, float64 | 210.3 | 74.7 | 2.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 649.2 | 230.5 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 675.4 | 239.8 | 2.82× faster |
| Output reuse: rint | 8 × 3, float64 | 202.0 | 71.7 | 2.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 251.6 | 2.82× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,290.3 | 812.0 | 2.82× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,205.4 | 19,924.3 | 2.82× faster |
| array equiv | 1,024 elements | 1,317.5 | 466.8 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| Output reuse: floor | 8 × 3, float64 | 209.0 | 74.0 | 2.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,266.4 | 1,155.5 | 2.83× faster |
| integer pow | 3 elements, int64 | 289.9 | 102.5 | 2.83× faster |
| Output reuse: negative | 8 × 3, float64 | 210.8 | 74.5 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 703.1 | 248.4 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,600.0 | 4,800.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 696.1 | 245.3 | 2.84× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.0 | 74.0 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 297.5 | 104.7 | 2.84× faster |
| result type | 1,024 elements | 206.1 | 72.5 | 2.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 621.9 | 218.7 | 2.84× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,930.1 | 1,380.0 | 2.85× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,340.0 | 470.1 | 2.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 793.0 | 277.3 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,388.3 | 1,184.0 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 741.4 | 259.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,495.3 | 871.5 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,701.6 | 943.4 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 890.1 | 310.0 | 2.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.0 | 73.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 2,500.0 | 2.88× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,270.0 | 440.0 | 2.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 726.6 | 251.6 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,080.0 | 720.0 | 2.89× faster |
| flip | 3 elements | 348.5 | 120.5 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,900.0 | 4,800.0 | 2.90× faster |
| vstack | 1,024 elements | 1,682.5 | 580.8 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 836.7 | 288.3 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 794.1 | 273.4 | 2.90× faster |
| int64 | scalar 3 | 211.3 | 72.7 | 2.91× faster |
| flip | 1,024 elements | 352.3 | 121.2 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,300.0 | 2.91× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,250.0 | 430.0 | 2.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.2 | 71.2 | 2.91× faster |
| Output reuse: round | 512 × 3, float64 | 908.5 | 311.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| int64 | scalar 1,024 | 225.3 | 77.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| random.randint | 1,024 elements | 8,928.8 | 3,039.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 616.4 | 209.4 | 2.94× faster |
| fliplr | 1,024 elements | 283.5 | 96.3 | 2.94× faster |
| arange | 3 elements | 359.6 | 122.1 | 2.95× faster |
| integer operator.positive | 3 elements, int64 | 290.2 | 98.5 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,638.3 | 894.5 | 2.95× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 707.8 | 239.8 | 2.95× faster |
| sort | 3 elements, non-monotonic | 570.0 | 193.0 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 236.7 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 703.5 | 237.5 | 2.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 694.5 | 234.4 | 2.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,900.0 | 640.0 | 2.97× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 388.5 | 130.8 | 2.97× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 737.9 | 248.4 | 2.97× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 738.3 | 248.4 | 2.97× faster |
| bitwise or | 3 elements | 281.8 | 94.8 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,200.0 | 2.98× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| Output reuse: isfinite | 8 × 3, float64 | 210.0 | 70.5 | 2.98× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,936.3 | 1,320.8 | 2.98× faster |
| Output reuse: sum | 512 × 3, float64 | 4,886.8 | 1,639.0 | 2.98× faster |
| remainder | 3 elements | 293.5 | 98.4 | 2.98× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,990.1 | 1,000.0 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 741.4 | 247.7 | 2.99× faster |
| Output reuse: positive | 8 × 3, float64 | 212.8 | 71.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 900.0 | 300.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 699.9 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 745.7 | 248.4 | 3.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,012.2 | 337.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 709.8 | 236.3 | 3.00× faster |
| intp | scalar 3 | 227.7 | 75.7 | 3.01× faster |
| intp | scalar 1,024 | 227.7 | 75.7 | 3.01× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,677.0 | 557.0 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 708.2 | 235.2 | 3.01× faster |
| 3D vector unary plus | pre-existing rows | 297.2 | 98.6 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 742.6 | 246.1 | 3.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,540.2 | 1,172.7 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 708.6 | 234.4 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 281.6 | 93.1 | 3.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 780.0 | 3.03× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,532.0 | 1,167.3 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,700.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,700.0 | 3.03× faster |
| fliplr | 3 elements | 286.2 | 94.5 | 3.03× faster |
| squared distance | 1,024 elements | 1,424.5 | 468.9 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 14,907.0 | 4,902.3 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| squeeze | 1 × 3 | 243.5 | 80.0 | 3.04× faster |
| Array method: any | 3 elements | 787.7 | 258.7 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 709.0 | 232.8 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,550.0 | 2,150.0 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 702.3 | 230.5 | 3.05× faster |
| frombuffer.offset | 3 elements | 451.3 | 148.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,615.3 | 1,182.0 | 3.06× faster |
| mod | 3 elements | 293.1 | 95.8 | 3.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 640.0 | 3.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 770.0 | 3.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,440.0 | 795.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,355.1 | 4,990.0 | 3.08× faster |
| Output reuse: fabs | 8 × 3, float64 | 222.3 | 72.2 | 3.08× faster |
| trace | 32 × 32 | 760.3 | 246.8 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,228.8 | 1,047.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 3,500.0 | 3.09× faster |
| interp.periodic | 1,024 elements | 26,050.3 | 8,438.0 | 3.09× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,933.5 | 3,848.5 | 3.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,990.1 | 640.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| ones | 1,024 elements | 890.7 | 285.3 | 3.12× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 376.2 | 120.5 | 3.12× faster |
| Array protocol: repr | 1,024 int64 elements | 18,656.0 | 5,969.2 | 3.13× faster |
| all | 1,024 elements | 1,417.9 | 453.6 | 3.13× faster |
| squared length | 128 values, stepped bool | 222.0 | 71.0 | 3.13× faster |
| diff | 1,024 elements | 1,666.5 | 532.8 | 3.13× faster |
| bitwise xor | 3 elements | 282.0 | 90.0 | 3.13× faster |
| 2D vector unary plus | pre-existing rows | 293.7 | 93.7 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| positive | 1,024 elements | 651.3 | 207.6 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,850.0 | 2,500.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,600.0 | 5,250.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.5 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| bitwise and | 3 elements | 301.0 | 95.0 | 3.17× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,481.6 | 6,456.5 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,935.5 | 1,239.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 726.0 | 228.5 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,748.0 | 1,177.8 | 3.18× faster |
| integer multiply | 3 elements, int64 | 290.8 | 91.3 | 3.19× faster |
| fromiter | 1,024 elements | 13,522.3 | 4,237.5 | 3.19× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,123.3 | 978.5 | 3.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,250.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 478.0 | 149.2 | 3.20× faster |
| random.rand | 3 elements | 455.5 | 142.0 | 3.21× faster |
| trace | 1 × 3 | 754.8 | 235.2 | 3.21× faster |
| clip | 1,024 elements | 1,874.2 | 583.7 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,700.0 | 5,200.0 | 3.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 343.0 | 106.7 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,006.6 | 935.2 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 15,235.0 | 4,735.0 | 3.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 412.5 | 128.2 | 3.22× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,471.5 | 3,869.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,961.7 | 917.6 | 3.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| array equiv | 3 elements | 1,057.3 | 327.0 | 3.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,286.7 | 706.2 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,126.3 | 347.5 | 3.24× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,400.1 | 4,745.0 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 346.5 | 106.7 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,957.4 | 602.3 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| integer subtract | 3 elements, int64 | 294.2 | 90.4 | 3.25× faster |
| arange | 1,024 elements | 709.5 | 217.6 | 3.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 295.5 | 90.2 | 3.28× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 767.6 | 234.0 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| array equal | 3 elements | 859.5 | 261.3 | 3.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,897.5 | 1,182.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,700.0 | 3.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 724.2 | 219.5 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| Array method: max | 3 elements | 433.1 | 131.2 | 3.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 958.8 | 290.0 | 3.31× faster |
| Arguments: take clip | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 687.9 | 207.8 | 3.31× faster |
| Array method: min | 3 elements | 449.4 | 135.7 | 3.31× faster |
| around | 1,024 elements | 981.5 | 296.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,300.0 | 2,500.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,300.0 | 2,500.0 | 3.32× faster |
| broadcast arrays | 3 elements | 971.3 | 292.5 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.5 | 600.0 | 3.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 720.0 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 4,600.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,057.0 | 614.1 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 3D vector negation | pre-existing rows | 306.1 | 91.3 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,100.0 | 3.36× faster |
| linspace: dtype=float64 | 512 samples | 3,610.0 | 1,075.0 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 482.3 | 143.5 | 3.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,281.6 | 677.3 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,027.3 | 894.5 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 2,300.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,300.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 966.3 | 284.8 | 3.39× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 723.8 | 213.3 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.5 | 1,000.0 | 3.40× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 532.8 | 156.5 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 729.3 | 214.1 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,101.3 | 2,073.8 | 3.42× faster |
| flatnonzero | 3 elements | 753.0 | 219.5 | 3.43× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,926.0 | 560.3 | 3.44× faster |
| vecdot | 3 elements | 419.7 | 122.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| vstack | 3 elements | 1,297.5 | 376.5 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 1,900.0 | 3.45× faster |
| ix  | 3 elements | 1,727.9 | 500.5 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,250.0 | 2,100.0 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 338.5 | 98.0 | 3.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,490.0 | 720.0 | 3.46× faster |
| cumprod | 1,024 elements | 4,537.5 | 1,310.9 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| round | 1,024 elements | 918.9 | 263.2 | 3.49× faster |
| Output reuse: add | 8 × 3, float64 | 343.5 | 98.3 | 3.49× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,360.0 | 4,394.0 | 3.50× faster |
| Arguments: interp period | 512 elements | 10,670.0 | 3,050.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.5 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 758.2 | 216.4 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,218.0 | 632.8 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 786.3 | 224.2 | 3.51× faster |
| Output reuse: minimum | 8 × 3, float64 | 344.0 | 98.0 | 3.51× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,227.7 | 634.4 | 3.51× faster |
| divmod | 3 elements | 633.5 | 180.2 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,970.0 | 560.0 | 3.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,164.5 | 899.2 | 3.52× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,620.0 | 460.0 | 3.52× faster |
| integer operator.subtract | 3 elements, int64 | 308.6 | 87.6 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 5,873.5 | 1,666.8 | 3.52× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,725.8 | 4,173.3 | 3.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,234.8 | 632.0 | 3.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,236.7 | 632.4 | 3.54× faster |
| integer operator.multiply | 3 elements, int64 | 310.2 | 87.6 | 3.54× faster |
| diff | 3 elements | 1,374.8 | 388.0 | 3.54× faster |
| Output reuse: divide | 8 × 3, float64 | 335.0 | 94.5 | 3.54× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,240.6 | 632.0 | 3.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,950.1 | 550.0 | 3.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 350.5 | 98.8 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,100.3 | 591.5 | 3.55× faster |
| identity | 32 × 32 | 1,385.8 | 390.0 | 3.55× faster |
| ix  | 1,024 elements | 1,824.0 | 513.3 | 3.55× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,047.8 | 1,420.3 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 899.9 | 3.56× faster |
| integer operator.bitwise or | 3 elements, int64 | 321.5 | 90.4 | 3.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 950.5 | 3.58× faster |
| matmul | 3 elements | 525.4 | 146.8 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,382.8 | 665.6 | 3.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,389.1 | 666.8 | 3.58× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,770.0 | 1,330.1 | 3.59× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 679.7 | 189.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| nonzero | 1,024 elements | 2,299.5 | 638.5 | 3.60× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.0 | 290.0 | 3.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,435.5 | 675.0 | 3.61× faster |
| Output reuse: clip | 8 × 3, float64 | 1,319.0 | 365.5 | 3.61× faster |
| integer operator.bitwise and | 3 elements, int64 | 314.4 | 87.1 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| Array method: prod | 1,024 elements | 1,844.5 | 510.5 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,140.1 | 315.0 | 3.62× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 776.8 | 214.5 | 3.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,650.0 | 455.0 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,202.4 | 607.0 | 3.63× faster |
| count nonzero | 128 values, packed bool | 196.0 | 54.0 | 3.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,650.0 | 730.0 | 3.63× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,710.5 | 1,296.3 | 3.63× faster |
| Arguments: take wrap | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| Output reuse: positive | 512 × 3, float64 | 746.3 | 204.3 | 3.65× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 706.6 | 3.66× faster |
| matmul | 1,024 elements | 994.9 | 271.7 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: multiply | 8 × 3, float64 | 341.0 | 93.0 | 3.67× faster |
| Array method: any | 1,024 elements | 960.8 | 261.8 | 3.67× faster |
| ones like | 1,024 elements | 1,055.0 | 287.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| squared length | 128 values, packed bool | 207.5 | 56.2 | 3.69× faster |
| linspace: dtype=int64 | 512 samples | 4,320.1 | 1,170.0 | 3.69× faster |
| ravel multi index | 3 elements | 648.3 | 175.5 | 3.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,730.0 | 1,550.0 | 3.70× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,446.3 | 2,824.0 | 3.70× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,471.9 | 668.0 | 3.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,200.0 | 4,640.0 | 3.71× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,006.3 | 2,428.8 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,483.3 | 3,349.3 | 3.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 881.5 | 235.3 | 3.75× faster |
| identity | 2 × 2 | 1,109.3 | 296.0 | 3.75× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,200.0 | 320.0 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 922.3 | 245.3 | 3.76× faster |
| rollaxis | 16 × 64 | 507.8 | 135.0 | 3.76× faster |
| argmin | 1,024 elements | 1,068.0 | 283.8 | 3.76× faster |
| operator.matmul | 1,024 elements | 873.5 | 231.8 | 3.77× faster |
| distance | 1,024 elements | 1,820.1 | 482.7 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,389.1 | 633.6 | 3.77× faster |
| rollaxis | 1 × 3 | 514.3 | 136.3 | 3.77× faster |
| operator.xor | 3 elements | 328.7 | 87.1 | 3.77× faster |
| Arguments: fromiter count | 512 Python integers | 8,385.0 | 2,220.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 590.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,514.5 | 664.8 | 3.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,310.0 | 610.0 | 3.79× faster |
| Output reuse: subtract | 8 × 3, float64 | 352.8 | 93.0 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,150.0 | 1,355.0 | 3.80× faster |
| flatnonzero | 1,024 elements | 2,669.0 | 701.8 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,105.0 | 290.0 | 3.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,715.1 | 450.0 | 3.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,195.1 | 1,360.0 | 3.82× faster |
| Array method: sum | 1,024 elements | 613.6 | 160.6 | 3.82× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,971.1 | 6,010.8 | 3.82× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,874.8 | 47,274.2 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 691.8 | 180.5 | 3.83× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,833.7 | 47,091.6 | 3.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,556.3 | 665.6 | 3.84× faster |
| where(condition): 2d | 512 × 2 | 6,080.1 | 1,580.0 | 3.85× faster |
| stack | 1,024 elements | 1,980.2 | 513.6 | 3.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,473.1 | 641.4 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 699.9 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 693.4 | 179.7 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 688.3 | 178.1 | 3.86× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,758.2 | 454.5 | 3.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 614.3 | 158.2 | 3.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,598.8 | 668.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| interp | 3 elements | 568.3 | 145.3 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 805.5 | 205.5 | 3.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 963.3 | 245.7 | 3.92× faster |
| full like | 3 elements | 627.5 | 160.0 | 3.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 696.1 | 177.3 | 3.93× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 453.7 | 115.5 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| Arguments: searchsorted right | 512 elements | 865.0 | 220.0 | 3.93× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 853.5 | 217.0 | 3.93× faster |
| 2D vector addition | indexed row, tuple as right operand | 603.7 | 153.3 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 707.8 | 179.7 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 702.3 | 178.1 | 3.94× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,887.1 | 4,536.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 610.8 | 154.8 | 3.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,514.8 | 633.6 | 3.97× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,110.8 | 2,799.0 | 3.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 705.5 | 177.3 | 3.98× faster |
| hstack | 1,024 elements | 1,405.1 | 353.1 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 640.4 | 160.9 | 3.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 560.0 | 3.98× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,494.9 | 626.2 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 818.8 | 205.5 | 3.98× faster |
| inner | 1,024 elements | 964.5 | 241.7 | 3.99× faster |
| repeat | 1,024 elements | 1,875.5 | 469.3 | 4.00× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,132.0 | 1,784.5 | 4.00× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,528.6 | 5,883.8 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,920.1 | 480.0 | 4.00× faster |
| deg2rad | 1,024 elements | 1,229.7 | 306.9 | 4.01× faster |
| linspace: dtype=bool | 512 samples | 3,900.1 | 970.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 663.7 | 164.8 | 4.03× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,735.0 | 430.0 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,462.1 | 610.2 | 4.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,110.0 | 770.0 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 774.2 | 191.4 | 4.04× faster |
| linspace: retstep=True | 512 samples | 3,360.1 | 830.0 | 4.05× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,160.3 | 2,993.8 | 4.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,950.0 | 480.0 | 4.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,587.9 | 636.7 | 4.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,580.5 | 634.0 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 638.8 | 156.8 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 787.5 | 192.6 | 4.09× faster |
| 2D vector addition | indexed row, tuple as left operand | 634.6 | 155.1 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| dot | 1,024 elements | 838.5 | 204.2 | 4.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,573.4 | 626.6 | 4.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,462.5 | 599.2 | 4.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.9 | 633.6 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,745.3 | 667.2 | 4.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,739.1 | 665.6 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 705.9 | 171.1 | 4.13× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,977.5 | 1,690.5 | 4.13× faster |
| Output reuse: amax | 512 × 3, float64 | 8,666.8 | 2,098.3 | 4.13× faster |
| Output reuse: var | 512 × 3, float64 | 14,413.8 | 3,476.5 | 4.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,622.7 | 632.0 | 4.15× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,273.1 | 12,291.5 | 4.17× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,218.9 | 6,268.8 | 4.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,600.0 | 4.19× faster |
| interp.unordered | 3 elements | 600.3 | 143.3 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 629.5 | 150.2 | 4.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 660.6 | 157.2 | 4.20× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,764.9 | 14,684.3 | 4.21× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 190.0 | 4.21× faster |
| where | 3 elements | 564.4 | 134.0 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 625.6 | 148.5 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| operator.matmul | 3 elements | 439.3 | 104.0 | 4.22× faster |
| Output reuse: less | 8 × 3, float64 | 347.8 | 82.3 | 4.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 632.3 | 149.6 | 4.23× faster |
| radians | 1,024 elements | 1,238.7 | 292.9 | 4.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 637.4 | 150.6 | 4.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,040.0 | 245.0 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| squared length | 1,024 elements | 916.8 | 215.1 | 4.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 664.7 | 155.7 | 4.27× faster |
| full | 3 elements | 494.5 | 115.8 | 4.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,857.8 | 669.1 | 4.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,007.4 | 703.5 | 4.27× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 629.9 | 147.3 | 4.28× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,070.0 | 250.0 | 4.28× faster |
| Output reuse: equal | 8 × 3, float64 | 350.0 | 81.7 | 4.28× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 772.3 | 180.1 | 4.29× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 638.5 | 148.6 | 4.30× faster |
| meshgrid | two 32-element vectors | 8,004.8 | 1,857.5 | 4.31× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,890.0 | 670.0 | 4.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,080.0 | 250.0 | 4.32× faster |
| indices | 32 × 32 | 2,410.3 | 557.7 | 4.32× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 382.5 | 88.5 | 4.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,860.0 | 430.0 | 4.33× faster |
| integer operator.matmul | 3 elements, int64 | 527.7 | 121.9 | 4.33× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,691.1 | 10,550.5 | 4.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 744.3 | 171.8 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| integer divide | 3 elements, int64 | 599.0 | 138.0 | 4.34× faster |
| Output reuse: not equal | 8 × 3, float64 | 349.8 | 80.5 | 4.35× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 870.0 | 200.0 | 4.35× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,469.5 | 1,026.8 | 4.35× faster |
| Output reuse: greater | 8 × 3, float64 | 354.5 | 81.3 | 4.36× faster |
| Arguments: var correction | 512 × 3, float64 | 14,740.1 | 3,380.0 | 4.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,860.0 | 3,400.0 | 4.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 353.8 | 80.8 | 4.38× faster |
| cumsum | 1,024 elements | 4,455.5 | 1,016.8 | 4.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,470.0 | 1,020.0 | 4.38× faster |
| 3D vector addition | indexed row, tuple as left operand | 657.5 | 150.0 | 4.38× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 661.2 | 150.8 | 4.38× faster |
| integer true divide | 3 elements, int64 | 603.4 | 137.6 | 4.39× faster |
| broadcast shapes | 1,024 elements | 926.3 | 210.8 | 4.39× faster |
| broadcast shapes | 3 elements | 927.5 | 210.8 | 4.40× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 108,158.4 | 24,579.5 | 4.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,321.1 | 525.0 | 4.42× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,170.1 | 1,620.0 | 4.43× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,785.1 | 3,340.0 | 4.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 356.3 | 80.3 | 4.44× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 801.2 | 180.5 | 4.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,310.0 | 520.0 | 4.44× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 382.3 | 85.7 | 4.46× faster |
| repeat | 3 elements | 626.0 | 139.7 | 4.48× faster |
| integer operator.true divide | 3 elements, int64 | 619.0 | 138.0 | 4.49× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,705.5 | 379.2 | 4.50× faster |
| zeros like: dtype=bool | 8 elements | 900.0 | 200.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.5 | 900.0 | 4.50× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,176.9 | 7,355.5 | 4.51× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,790.3 | 396.5 | 4.52× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,784.3 | 394.7 | 4.52× faster |
| Array method: sum | 3 elements | 430.2 | 94.5 | 4.55× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,687.8 | 369.5 | 4.57× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,647.3 | 2,983.8 | 4.57× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,180.0 | 690.0 | 4.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,160.0 | 6,100.0 | 4.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,023.5 | 870.0 | 4.62× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.0 | 490.0 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,368.4 | 295.3 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,366.0 | 294.5 | 4.64× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,231.5 | 5,639.3 | 4.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,853.5 | 613.3 | 4.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,273.8 | 488.3 | 4.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,800.0 | 600.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,480.2 | 5,885.1 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,369.1 | 293.0 | 4.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,258.6 | 482.8 | 4.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 535.4 | 114.4 | 4.68× faster |
| 2D vector addition | existing row, tuple as right operand | 525.6 | 112.3 | 4.68× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,430.0 | 305.0 | 4.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,261.7 | 482.0 | 4.69× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.0 | 740.0 | 4.70× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 528.9 | 112.3 | 4.71× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 741.3 | 157.3 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,310.0 | 490.0 | 4.71× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,216.1 | 5,550.0 | 4.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,989.1 | 632.0 | 4.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,148.4 | 665.6 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 554.9 | 117.3 | 4.73× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,610.0 | 340.0 | 4.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.2 | 806.6 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 557.6 | 117.2 | 4.76× faster |
| 3D vector subtraction | existing row, tuple as right operand | 548.9 | 115.3 | 4.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,873.4 | 602.7 | 4.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,014.5 | 632.0 | 4.77× faster |
| Output reuse: radians | 512 × 3, float64 | 1,610.8 | 337.5 | 4.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,179.3 | 665.6 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 552.0 | 115.4 | 4.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,051.2 | 843.4 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 539.5 | 112.2 | 4.81× faster |
| stack | 3 elements | 1,447.0 | 300.1 | 4.82× faster |
| unique: return index | 512 elements | 8,830.1 | 1,830.0 | 4.83× faster |
| Output reuse: prod | 512 × 3, float64 | 4,257.3 | 882.0 | 4.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,728.1 | 772.3 | 4.83× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,652.0 | 342.2 | 4.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,096.5 | 640.6 | 4.83× faster |
| linspace: endpoint=False | 512 samples | 3,150.0 | 650.0 | 4.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,065.1 | 6,200.0 | 4.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,736.3 | 769.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,079.3 | 633.6 | 4.86× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 212,003.7 | 43,619.2 | 4.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,815.0 | 990.0 | 4.86× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 12,995.5 | 2,667.8 | 4.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,088.3 | 633.6 | 4.87× faster |
| argwhere | 1,024 elements | 3,608.8 | 739.3 | 4.88× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,080.0 | 630.0 | 4.89× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,690.7 | 345.8 | 4.89× faster |
| Output reuse: argmin | 8 × 3, float64 | 733.5 | 150.0 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 562.5 | 114.7 | 4.90× faster |
| Arguments: index range | 8 × 3, float64 | 1,670.0 | 340.0 | 4.91× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,843.0 | 5,042.8 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 574.2 | 116.5 | 4.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,625.2 | 6,190.1 | 4.95× faster |
| broadcast to | 1,024 elements | 1,627.0 | 328.3 | 4.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,400.0 | 2,300.0 | 4.96× faster |
| 3D vector addition | existing row, tuple as right operand | 569.0 | 114.7 | 4.96× faster |
| 3D vector addition | existing row, tuple as left operand | 570.2 | 114.8 | 4.97× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 345.5 | 69.5 | 4.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 555.8 | 111.8 | 4.97× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,432.0 | 489.1 | 4.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,838.3 | 771.9 | 4.97× faster |
| zeros like: dtype=int | 8 elements | 895.1 | 180.0 | 4.97× faster |
| broadcast to | 3 elements | 1,635.8 | 328.8 | 4.98× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 528.1 | 106.1 | 4.98× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,730.1 | 5,140.0 | 5.01× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,565.0 | 1,110.0 | 5.01× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,459.4 | 489.8 | 5.02× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,990.1 | 5,170.0 | 5.03× faster |
| moveaxis | 1 × 3 | 2,044.0 | 406.5 | 5.03× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,667.8 | 530.3 | 5.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 550.2 | 109.3 | 5.03× faster |
| interp | 1,024 elements | 3,545.3 | 704.2 | 5.03× faster |
| zeros like: dtype=bool | 512 elements | 960.0 | 190.0 | 5.05× faster |
| Output reuse: stack | 8 × 3, float64 | 1,631.5 | 322.3 | 5.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| inner | 3 elements | 498.3 | 98.3 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,501.6 | 296.1 | 5.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,035.6 | 793.8 | 5.08× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,300.0 | 5.09× faster |
| prod | 1,024 elements | 2,222.8 | 436.3 | 5.09× faster |
| moveaxis | 16 × 64 | 2,022.8 | 396.7 | 5.10× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,500.0 | 490.0 | 5.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,745.2 | 5,410.1 | 5.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,780.2 | 5,410.0 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| isneginf | 1,024 elements | 1,191.8 | 231.5 | 5.15× faster |
| array | 1,024 elements | 18,546.1 | 3,602.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,473.1 | 285.9 | 5.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,573.4 | 497.3 | 5.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,540.1 | 490.0 | 5.18× faster |
| rad2deg | 1,024 elements | 1,313.3 | 253.3 | 5.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 806.6 | 155.5 | 5.19× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,455.0 | 5,100.0 | 5.19× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,540.1 | 5,110.0 | 5.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 922.7 | 177.3 | 5.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,535.1 | 5,670.1 | 5.21× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,985.2 | 5,370.0 | 5.21× faster |
| degrees | 1,024 elements | 1,230.3 | 235.8 | 5.22× faster |
| zeros like: dtype=float | 8 elements | 890.0 | 170.0 | 5.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,529.0 | 5,233.6 | 5.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 884.8 | 167.6 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| cross | 1,024 × 3 | 16,524.1 | 3,114.9 | 5.30× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 562.0 | 105.9 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,464.9 | 275.4 | 5.32× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,670.0 | 500.0 | 5.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,409.5 | 825.0 | 5.34× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,476.6 | 275.4 | 5.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.8 | 878.8 | 5.38× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,095.4 | 6,522.5 | 5.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,738.5 | 880.0 | 5.38× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,599.8 | 295.7 | 5.41× faster |
| determinant | 32 × 32 | 6,768.5 | 1,248.8 | 5.42× faster |
| linalg.det | 32 × 32 | 6,412.7 | 1,183.0 | 5.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 959.8 | 176.6 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 928.1 | 170.7 | 5.44× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 978.9 | 179.7 | 5.45× faster |
| zeros like: dtype=float | 512 elements | 1,090.0 | 200.0 | 5.45× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 210,361.7 | 38,457.2 | 5.47× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,710.5 | 1,226.5 | 5.47× faster |
| zeros like: dtype=int | 512 elements | 1,095.0 | 200.0 | 5.48× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,370.0 | 250.0 | 5.48× faster |
| 2D vector cross product | pre-existing rows | 420.5 | 76.7 | 5.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,707.3 | 855.8 | 5.50× faster |
| 3D vector dot product | pre-existing rows | 429.5 | 78.0 | 5.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,200.0 | 760.0 | 5.53× faster |
| Array protocol: iter | 1,024 int64 elements | 27,470.0 | 4,954.2 | 5.54× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,087.3 | 1,634.5 | 5.56× faster |
| array split | 1,024 elements | 4,855.8 | 872.0 | 5.57× faster |
| split | 1,024 elements | 4,890.8 | 878.0 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,955.0 | 350.0 | 5.59× faster |
| Array method: all | 3 elements | 750.9 | 134.4 | 5.59× faster |
| Array method: mean | 1,024 elements | 1,818.0 | 324.5 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,970.0 | 350.0 | 5.63× faster |
| hstack | 3 elements | 970.5 | 172.0 | 5.64× faster |
| dot | 3 elements | 418.3 | 73.6 | 5.68× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,390.0 | 770.0 | 5.70× faster |
| take | 3 elements | 698.7 | 122.0 | 5.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,295.0 | 575.0 | 5.73× faster |
| diagflat | 32 elements | 2,633.3 | 457.7 | 5.75× faster |
| Output reuse: amin | 512 × 3, float64 | 8,537.8 | 1,472.5 | 5.80× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,160.0 | 200.0 | 5.80× faster |
| 2D vector dot product | pre-existing rows | 422.1 | 72.7 | 5.81× faster |
| meshgrid | two 3-element vectors | 7,341.8 | 1,256.8 | 5.84× faster |
| array split | 3 elements | 3,854.0 | 659.0 | 5.85× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,755.5 | 1,154.0 | 5.85× faster |
| split | 3 elements | 4,389.0 | 749.0 | 5.86× faster |
| Output reuse: take | 512 × 3, float64 | 1,985.8 | 338.2 | 5.87× faster |
| ravel multi index | 1,024 elements | 3,796.3 | 644.2 | 5.89× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,482.8 | 4,827.5 | 5.90× faster |
| Output reuse: stack | 512 × 3, float64 | 4,680.8 | 793.3 | 5.90× faster |
| random.uniform | 3 elements | 1,192.0 | 200.0 | 5.96× faster |
| isclose | 1,024 elements | 10,976.0 | 1,840.0 | 5.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,460.0 | 580.0 | 5.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 700.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,589.9 | 260.9 | 6.09× faster |
| searchsorted | 3 elements | 666.2 | 109.3 | 6.10× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,611.5 | 261.7 | 6.16× faster |
| expand dims | 1,024 elements | 1,191.0 | 192.0 | 6.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 960.2 | 154.7 | 6.21× faster |
| around | 3 elements | 774.0 | 124.5 | 6.22× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.8 | 202.5 | 6.23× faster |
| Array method: mean | 3 elements | 1,522.5 | 243.5 | 6.25× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 455.0 | 6.26× faster |
| 3D vector squared length | pre-existing rows | 465.8 | 74.3 | 6.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,160.0 | 185.0 | 6.27× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,530.1 | 2,790.0 | 6.28× faster |
| expand dims | 3 elements | 1,211.0 | 191.7 | 6.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 929.7 | 146.9 | 6.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 3,060.0 | 480.0 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| squared length | 3 elements | 475.8 | 74.3 | 6.40× faster |
| ones like | 3 elements | 798.8 | 124.3 | 6.43× faster |
| isposinf | 1,024 elements | 1,495.5 | 232.5 | 6.43× faster |
| outer | 3 elements | 1,106.5 | 171.3 | 6.46× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,198.8 | 3,882.0 | 6.49× faster |
| Arguments: unique options | 512 elements | 18,245.1 | 2,800.0 | 6.52× faster |
| argsort | 3 elements, non-monotonic | 917.0 | 140.3 | 6.54× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,368.0 | 208.6 | 6.56× faster |
| 2D vector squared length | pre-existing rows | 476.3 | 72.4 | 6.58× faster |
| diagflat | 3 elements | 2,317.5 | 350.7 | 6.61× faster |
| isneginf | 3 elements | 843.3 | 126.7 | 6.66× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 492.0 | 73.5 | 6.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,432.5 | 213.1 | 6.72× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,649.8 | 243.0 | 6.79× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,120.1 | 310.0 | 6.84× faster |
| linspace: dtype=int64 | 8 samples | 3,630.0 | 530.0 | 6.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,170.0 | 170.0 | 6.88× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,400.0 | 2,380.0 | 6.89× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 806.8 | 117.0 | 6.90× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,335.8 | 193.0 | 6.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 495.5 | 71.3 | 6.95× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,395.0 | 200.0 | 6.98× faster |
| ones | 3 elements | 655.1 | 93.6 | 7.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| argmin | 3 elements | 782.5 | 111.0 | 7.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,975.0 | 280.0 | 7.05× faster |
| argmax | 3 elements | 783.3 | 110.7 | 7.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| cumsum | 3 elements | 1,025.3 | 144.5 | 7.10× faster |
| allclose | 1,024 elements | 11,823.8 | 1,651.5 | 7.16× faster |
| tile | 1,024 elements | 2,427.0 | 338.8 | 7.16× faster |
| linspace: dtype=float64 | 8 samples | 3,180.0 | 440.0 | 7.23× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,139.0 | 157.2 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| zeros like | 1,024 elements | 1,074.3 | 146.8 | 7.32× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,500.0 | 1,700.0 | 7.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,150.5 | 1,100.0 | 7.41× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,531.0 | 206.2 | 7.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,200.0 | 1,100.0 | 7.45× faster |
| round | 3 elements | 717.9 | 96.3 | 7.45× faster |
| unique: return index | 8 elements | 3,030.1 | 405.0 | 7.48× faster |
| sum | 1,024 elements | 1,235.2 | 164.3 | 7.52× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,904.0 | 253.0 | 7.53× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,617.2 | 214.8 | 7.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,860.1 | 1,840.0 | 7.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,300.0 | 1,100.0 | 7.55× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,440.0 | 190.0 | 7.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,100.0 | 1,700.0 | 7.71× faster |
| linspace | 1,024 elements | 3,864.6 | 500.9 | 7.72× faster |
| linspace: dtype=bool | 8 samples | 3,405.0 | 440.0 | 7.74× faster |
| linspace: retstep=True | 8 samples | 2,955.0 | 380.0 | 7.78× faster |
| indices | 2 × 2 | 1,696.0 | 217.3 | 7.80× faster |
| Output reuse: logical and | 8 × 3, float64 | 956.8 | 121.0 | 7.91× faster |
| Output reuse: sum | 8 × 3, float64 | 1,240.5 | 156.5 | 7.93× faster |
| fabs | 1,024 elements | 2,152.5 | 269.8 | 7.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,630.1 | 203.9 | 7.99× faster |
| Arguments: interp period | 8 elements | 6,380.0 | 790.0 | 8.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,283.8 | 158.3 | 8.11× faster |
| linspace: endpoint=False | 8 samples | 2,765.0 | 340.0 | 8.13× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,763.5 | 216.8 | 8.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 822.0 | 101.0 | 8.14× faster |
| any | 3 elements | 1,218.8 | 149.7 | 8.14× faster |
| ptp | 3 elements | 1,359.8 | 167.0 | 8.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,535.1 | 1,290.0 | 8.17× faster |
| zeros like | 3 elements | 784.9 | 95.8 | 8.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,320.7 | 160.9 | 8.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,450.8 | 175.8 | 8.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,335.0 | 1,250.0 | 8.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,280.0 | 1,240.0 | 8.29× faster |
| isposinf | 3 elements | 1,045.0 | 125.0 | 8.36× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,510.0 | 180.0 | 8.39× faster |
| nansum | 1,024 elements, finite/NaN | 4,457.3 | 530.5 | 8.40× faster |
| Output reuse: prod | 8 × 3, float64 | 1,178.5 | 140.0 | 8.42× faster |
| interp.periodic | 3 elements | 5,620.5 | 666.5 | 8.43× faster |
| squared length | 16,384 values, stepped bool | 5,102.0 | 603.5 | 8.45× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 440.8 | 52.0 | 8.48× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,015.5 | 119.7 | 8.48× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 441.5 | 51.5 | 8.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: amin | 8 × 3, float64 | 1,276.3 | 146.8 | 8.69× faster |
| Output reuse: logical or | 8 × 3, float64 | 898.0 | 103.0 | 8.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,179.2 | 134.0 | 8.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,159.4 | 245.3 | 8.80× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,950.0 | 220.0 | 8.86× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,527.8 | 172.0 | 8.88× faster |
| cumprod | 3 elements | 1,060.6 | 119.3 | 8.89× faster |
| Output reuse: round | 8 × 3, float64 | 674.3 | 75.2 | 8.97× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,269.5 | 141.5 | 8.97× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,505.8 | 167.5 | 8.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,208.6 | 245.3 | 9.00× faster |
| var | 1,024 elements | 5,742.8 | 636.5 | 9.02× faster |
| interp.unordered | 1,024 elements | 44,466.0 | 4,912.5 | 9.05× faster |
| prod | 3 elements | 982.0 | 108.0 | 9.09× faster |
| mean | 1,024 elements | 1,878.0 | 205.7 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 8 × 3, float64 | 1,219.0 | 131.8 | 9.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| std | 1,024 elements | 6,472.8 | 699.5 | 9.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,295.3 | 139.5 | 9.29× faster |
| 3D vector squared distance | pre-existing rows | 713.0 | 76.5 | 9.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 800.0 | 9.38× faster |
| Output reuse: all | 8 × 3, float64 | 1,237.3 | 131.7 | 9.39× faster |
| 2D vector squared distance | pre-existing rows | 723.9 | 76.6 | 9.45× faster |
| any | 1,024 elements | 1,430.3 | 149.7 | 9.55× faster |
| 2D vector length (norm) | pre-existing rows | 815.8 | 84.1 | 9.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,015.5 | 307.0 | 9.82× faster |
| squared distance | 3 elements | 758.5 | 76.6 | 9.90× faster |
| roll | 1,024 elements | 4,728.3 | 475.0 | 9.95× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,652.5 | 166.0 | 9.95× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,318.8 | 1,637.8 | 9.96× faster |
| clip | 3 elements | 1,473.1 | 147.6 | 9.98× faster |
| 3D vector length (norm) | pre-existing rows | 862.9 | 85.9 | 10.05× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,145.3 | 113.5 | 10.09× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,390.0 | 136.8 | 10.16× faster |
| amax | 3 elements | 963.4 | 94.0 | 10.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,387.5 | 231.3 | 10.32× faster |
| Output reuse: take | 8 × 3, float64 | 1,007.8 | 97.3 | 10.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,590.0 | 250.0 | 10.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,851.0 | 1,910.5 | 10.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,600.0 | 250.0 | 10.40× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,858.5 | 559.5 | 10.47× faster |
| amin | 3 elements | 997.3 | 95.2 | 10.48× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,648.0 | 155.7 | 10.58× faster |
| linalg.norm | 3 elements | 865.6 | 81.6 | 10.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 650.0 | 10.62× faster |
| sum | 3 elements | 1,052.1 | 98.2 | 10.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,825.0 | 170.0 | 10.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,915.1 | 830.0 | 10.74× faster |
| 2D vector distance | pre-existing rows | 1,160.5 | 107.5 | 10.80× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,745.3 | 160.8 | 10.85× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,600.0 | 700.0 | 10.86× faster |
| 3D vector distance | pre-existing rows | 1,132.7 | 103.3 | 10.97× faster |
| distance | 3 elements | 1,196.8 | 108.9 | 10.99× faster |
| Output reuse: isneginf | 8 × 3, float64 | 778.5 | 70.7 | 11.01× faster |
| Output reuse: any | 512 × 3, float64 | 5,171.8 | 459.2 | 11.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,875.8 | 1,749.5 | 11.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,672.8 | 145.0 | 11.54× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,760.5 | 151.5 | 11.62× faster |
| linalg.det | 3 × 3 | 1,615.1 | 136.5 | 11.83× faster |
| determinant | 3 × 3 | 1,619.3 | 136.7 | 11.85× faster |
| random.randint | 3 elements | 2,784.5 | 233.5 | 11.93× faster |
| mean | 3 elements | 1,689.8 | 141.5 | 11.94× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,715.1 | 1,060.0 | 12.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,300.0 | 600.0 | 12.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,215.0 | 180.0 | 12.31× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,428.0 | 115.3 | 12.39× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,255.8 | 177.8 | 12.69× faster |
| Output reuse: all | 512 × 3, float64 | 5,033.5 | 396.3 | 12.70× faster |
| all | 3 elements | 1,205.0 | 94.5 | 12.75× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,941.3 | 150.7 | 12.88× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 114,911.9 | 8,840.5 | 13.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 963.8 | 73.7 | 13.08× faster |
| 3D vector normalization | pre-existing rows | 1,307.1 | 94.1 | 13.89× faster |
| Output reuse: var | 8 × 3, float64 | 5,201.3 | 369.8 | 14.07× faster |
| Output reuse: mean | 8 × 3, float64 | 2,227.3 | 155.3 | 14.34× faster |
| roll | 3 elements | 4,270.0 | 297.3 | 14.36× faster |
| normalize | 3 elements | 1,282.3 | 89.2 | 14.38× faster |
| argwhere | 3 elements | 1,681.2 | 116.7 | 14.41× faster |
| tile | 3 elements | 1,992.5 | 138.3 | 14.41× faster |
| Output reuse: std | 8 × 3, float64 | 5,459.0 | 377.8 | 14.45× faster |
| linspace | 3 elements | 3,026.1 | 208.3 | 14.53× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,310.1 | 560.0 | 14.84× faster |
| unique: return counts | 8 elements | 5,420.0 | 360.0 | 15.06× faster |
| nanmin | 3 elements, finite/NaN | 1,734.5 | 114.2 | 15.19× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,405.0 | 550.0 | 15.28× faster |
| nanmax | 3 elements, finite/NaN | 1,690.0 | 109.7 | 15.41× faster |
| Arguments: unique equal nan | 8 elements | 5,240.0 | 340.0 | 15.41× faster |
| sum | 128 values, packed bool | 1,321.8 | 85.5 | 15.46× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,725.6 | 822.3 | 15.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,915.0 | 380.0 | 15.57× faster |
| 2D vector normalization | pre-existing rows | 1,384.5 | 88.7 | 15.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,300.0 | 590.0 | 15.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,770.0 | 109.0 | 16.24× faster |
| Arguments: var correction | 8 × 3, float64 | 6,140.1 | 370.0 | 16.59× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,255.1 | 370.0 | 16.91× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,118.3 | 182.5 | 17.09× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,667.3 | 155.8 | 17.12× faster |
| unique: axis=0, return counts | 512 × 2 | 198,981.1 | 11,550.0 | 17.23× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 224,864.0 | 13,042.8 | 17.24× faster |
| Arguments: unique options | 8 elements | 9,410.1 | 540.0 | 17.43× faster |
| Array protocol: contains | 3 int64 elements | 1,222.0 | 67.3 | 18.16× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,994.8 | 646.5 | 18.55× faster |
| Arguments: std correction | 8 × 3, float64 | 6,450.0 | 345.0 | 18.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,470.0 | 340.0 | 19.03× faster |
| Arguments: var dtype | 8 × 3, float64 | 6,155.0 | 320.0 | 19.23× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 225,791.2 | 11,170.1 | 20.21× faster |
| unique: axis=0, return index | 512 × 2 | 213,531.2 | 10,520.1 | 20.30× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,778.3 | 182.5 | 20.70× faster |
| nansum | 3 elements, finite/NaN | 2,322.5 | 111.0 | 20.92× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,966.8 | 556.0 | 21.52× faster |
| sum | 16,384 values, packed bool | 8,001.5 | 369.3 | 21.67× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,842.5 | 176.8 | 21.73× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 283,965.8 | 11,970.0 | 23.72× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,475.4 | 918.3 | 25.56× faster |
| unique | 3 elements | 5,400.0 | 196.3 | 27.51× faster |
| std | 3 elements | 5,205.8 | 156.8 | 33.20× faster |
| unique: axis=0, return index | 8 × 2 | 17,000.1 | 510.0 | 33.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 24,205.1 | 720.0 | 33.62× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,700.0 | 610.0 | 33.93× faster |
| isclose | 3 elements | 9,157.5 | 252.5 | 36.27× faster |
| unique: axis=0, return counts | 8 × 2 | 18,895.1 | 510.0 | 37.05× faster |
| var | 3 elements | 4,789.3 | 121.3 | 39.48× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 74,054.1 | 1,818.8 | 40.72× faster |
| allclose | 3 elements | 10,076.8 | 164.5 | 61.26× faster |
| 3D vector cross product | pre-existing rows | 11,454.0 | 98.2 | 116.64× faster |
| cross | 3 elements | 11,534.5 | 92.3 | 124.97× faster |
| Array protocol: repr | 3 int64 elements | 14,131.0 | 112.0 | 126.17× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,116.4 | 168.3 | 131.41× faster |
| coplanar | 4 points | 13,637.0 | 53.0 | 257.30× faster |
| coplanar | 1,024 points | 727,409.8 | 1,020.5 | 712.80× faster |
| get vector math | Python setting | — | 54.7 | — |
| set vector math | Python setting | — | 59.4 | — |
| vector math | Python setting | — | 983.6 | — |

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
