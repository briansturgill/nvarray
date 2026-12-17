# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 17:33 MST on **fluffy**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2085/2125**
Median nvarray vs NumPy: **2.30× faster** · Average nvarray vs NumPy: **3.88× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,737.6 | 42,334.4 | 3.61× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,500.6 | 38,948.8 | 3.12× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,985.6 | 27,757.7 | 2.53× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,075.6 | 29,179.2 | 2.42× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 353.0 | 614.0 | 1.74× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,980.0 | 7,453.6 | 1.50× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,079.0 | 7,493.1 | 1.48× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,091.0 | 7,450.6 | 1.46× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 394.0 | 568.0 | 1.44× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 405.5 | 580.5 | 1.43× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 390.0 | 552.0 | 1.42× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,669.1 | 11,923.1 | 1.38× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 326.0 | 417.5 | 1.28× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 332.0 | 419.0 | 1.26× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 326.5 | 407.0 | 1.25× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 341.0 | 400.5 | 1.17× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 350.0 | 406.5 | 1.16× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,804.2 | 25,291.7 | 1.16× slower |
| fmin **NumPy wins** | 1,024 elements | 481.5 | 556.5 | 1.16× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,243.6 | 17,561.7 | 1.15× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,023.6 | 12,611.1 | 1.14× slower |
| fmax **NumPy wins** | 1,024 elements | 495.5 | 560.0 | 1.13× slower |
| fmin.different **NumPy wins** | 1,024 elements | 467.5 | 523.0 | 1.12× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 910.0 | 1,010.0 | 1.11× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,785.1 | 11,895.6 | 1.10× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 84,987.2 | 89,754.8 | 1.06× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 56.1 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 68.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,430.0 | 6,590.0 | 1.02× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,662.1 | 8,863.6 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| zeros **NumPy wins** | 1,024 elements | 200.7 | 204.9 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,704.6 | 5,814.6 | 1.02× slower |
| minimum **NumPy wins** | 1,024 elements | 438.8 | 445.3 | 1.01× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,684.0 | 5,766.6 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,714.5 | 5,791.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 67.5 | 1.01× slower |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 9,300.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| arctan | 1,024 elements | 3,472.5 | 3,466.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.7 | 53.6 | 1.00× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,819.5 | 5,808.5 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 14,050.0 | 1.00× faster |
| maximum | 1,024 elements | 462.8 | 460.6 | 1.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.5 | 12,700.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,900.0 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,831.0 | 5,761.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,100.0 | 21,800.0 | 1.01× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,575.0 | 7,460.0 | 1.02× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,709.1 | 8,571.1 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 12,400.0 | 1.02× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,746.6 | 8,606.6 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.5 | 11,900.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,200.0 | 19,850.5 | 1.02× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,378.1 | 6,261.1 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 15,300.0 | 1.02× faster |
| sinh | 1,024 elements | 6,856.6 | 6,707.1 | 1.02× faster |
| arccos | 1,024 elements | 4,567.6 | 4,465.8 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 16,700.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,580.1 | 10,330.1 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,400.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 6,040.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,450.0 | 14,050.5 | 1.03× faster |
| arctan2 | 1,024 elements | 8,449.2 | 8,214.2 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.5 | 11,850.5 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 12,300.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.1 | 4,800.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,900.1 | 9,580.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.3 | 206.4 | 1.03× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,699.6 | 8,414.6 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,385.1 | 7,140.1 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,600.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,800.5 | 23,000.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 16,700.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,035.1 | 10,630.1 | 1.04× faster |
| arcsinh | 1,024 elements | 6,906.6 | 6,653.1 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,401.6 | 6,159.5 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 5,540.0 | 5,330.1 | 1.04× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,217.2 | 1,170.4 | 1.04× faster |
| log10 | 1,024 elements | 5,304.0 | 5,095.0 | 1.04× faster |
| Array method: tolist | 3 elements | 129.1 | 123.8 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,100.0 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,416.6 | 6,140.1 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,200.0 | 15,500.0 | 1.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,700.0 | 21,700.0 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,788.1 | 8,400.6 | 1.05× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,428.1 | 6,136.1 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,940.1 | 5,670.0 | 1.05× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,436.1 | 6,131.1 | 1.05× faster |
| log1p | 1,024 elements | 5,038.0 | 4,794.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,800.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,700.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,882.0 | 3,691.5 | 1.05× faster |
| divide | 1,024 elements | 459.3 | 436.6 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.1 | 5,560.1 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,050.0 | 8,600.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,400.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,750.0 | 12,100.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,400.0 | 12,700.0 | 1.06× faster |
| Array method: min | 1,024 elements | 467.9 | 443.3 | 1.06× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 5,510.1 | 1.06× faster |
| Array method: max | 1,024 elements | 464.9 | 439.6 | 1.06× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 436.5 | 412.5 | 1.06× faster |
| cos | 1,024 elements | 4,296.4 | 4,060.0 | 1.06× faster |
| arcsin | 1,024 elements | 4,175.5 | 3,943.0 | 1.06× faster |
| true divide | 1,024 elements | 447.4 | 422.1 | 1.06× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 2,000.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,500.0 | 11,700.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 16,196.2 | 15,156.1 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,000.0 | 12,100.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,618.1 | 6,139.1 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 2,500.0 | 1.08× faster |
| tan | 1,024 elements | 4,408.9 | 4,078.7 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 11,350.5 | 1.08× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,131.6 | 8,390.6 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.5 | 8,800.0 | 1.09× faster |
| sin out | 512 elements | 2,245.1 | 2,050.1 | 1.10× faster |
| sin | 1,024 elements | 4,253.9 | 3,881.2 | 1.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,750.5 | 10,700.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,337.6 | 68,983.6 | 1.11× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,384.6 | 8,473.6 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 999.9 | 900.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.3 | 86.6 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| sqrt out | 512 elements | 470.1 | 420.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,425.5 | 51,293.4 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 8,300.0 | 1.12× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,739.0 | 3,332.0 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| logical and | 1,024 elements | 754.5 | 670.1 | 1.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 905.1 | 800.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,500.6 | 63,992.5 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,200.5 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,200.0 | 1.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 699.9 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.5 | 700.0 | 1.14× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 690.0 | 1.14× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,796.7 | 16,371.6 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.0 | 204.5 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| argmax | 1,024 elements | 1,294.0 | 1,119.5 | 1.16× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,391.3 | 80,685.2 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| pow | 1,024 elements | 6,812.9 | 5,871.2 | 1.16× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 405.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,450.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 2,400.0 | 1.17× faster |
| power | 1,024 elements | 6,852.6 | 5,856.9 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.1 | 8,660.1 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 265.8 | 227.0 | 1.17× faster |
| bincount | 1,024 elements | 1,324.5 | 1,130.5 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.5 | 127.5 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,100.0 | 1.17× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,100.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,050.0 | 9,300.0 | 1.19× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 4,440.0 | 1.19× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 4,445.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,200.0 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,280.0 | 6,115.1 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,099.9 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 167.7 | 139.7 | 1.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,972.0 | 4,131.5 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,900.5 | 1.20× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 390.0 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 390.0 | 1.21× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,563.6 | 11,247.6 | 1.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.5 | 8,000.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,300.0 | 1.22× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 385.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,994.5 | 4,079.5 | 1.22× faster |
| Array method: transpose | 1,024 elements | 192.0 | 156.5 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 765.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 8,900.5 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| unique | 1,024 elements | 8,185.0 | 6,546.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,389.3 | 1,109.1 | 1.25× faster |
| sqrt | 1,024 elements | 597.3 | 476.3 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,000.5 | 1.26× faster |
| log2 | 1,024 elements | 3,687.0 | 2,935.5 | 1.26× faster |
| Array method: transpose | 3 elements | 203.0 | 161.0 | 1.26× faster |
| log | 1,024 elements | 3,641.5 | 2,882.5 | 1.26× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.5 | 950.0 | 1.26× faster |
| ceil | 1,024 elements | 358.6 | 282.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| right shift | 1,024 elements | 540.4 | 424.3 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,770.2 | 20,210.2 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,160.2 | 21,270.2 | 1.28× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 899.9 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,580.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| ptp | 1,024 elements | 1,632.0 | 1,257.5 | 1.30× faster |
| negative | 1,024 elements | 380.5 | 292.4 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,300.0 | 1.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,600.0 | 1.31× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 390.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,405.3 | 20,180.2 | 1.31× faster |
| Array method: ravel | 3 elements | 113.2 | 86.5 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 2,400.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,440.3 | 20,140.2 | 1.31× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 1,020.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 114.3 | 86.7 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,331.9 | 1,007.6 | 1.32× faster |
| vecdot | 1,024 elements | 877.0 | 662.5 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,240.3 | 21,305.2 | 1.33× faster |
| operator.right shift | 1,024 elements | 564.5 | 425.5 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 2,600.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,050.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 600.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 350.5 | 262.5 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,300.0 | 1.34× faster |
| integer negative | 1,024 elements, int64 | 354.6 | 263.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| random.rand | 1,024 elements | 3,894.5 | 2,880.5 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| Column-major output: add | 16 × 8, float64, transposed | 354.5 | 260.5 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,535.3 | 20,190.2 | 1.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,300.6 | 1.37× faster |
| nvarray | 1,024 elements | 203.2 | 148.3 | 1.37× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 357.0 | 260.5 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,695.2 | 20,160.2 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,775.2 | 20,195.2 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 930.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 464.0 | 335.0 | 1.39× faster |
| Array method: reshape | 3 elements | 169.0 | 122.0 | 1.39× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,237.0 | 1,614.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,750.0 | 1.39× faster |
| hypot | 1,024 elements | 4,526.0 | 3,254.4 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 330.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.5 | 3,900.0 | 1.40× faster |
| isfinite | 1,024 elements | 383.0 | 274.0 | 1.40× faster |
| floor | 1,024 elements | 378.2 | 270.5 | 1.40× faster |
| exp | 1,024 elements | 3,187.5 | 2,277.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 499.9 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.1 | 9,330.0 | 1.40× faster |
| logical xor | 1,024 elements | 858.5 | 611.3 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.5 | 2,100.0 | 1.41× faster |
| trunc | 1,024 elements | 452.5 | 322.0 | 1.41× faster |
| count nonzero | 1,024 elements | 509.5 | 362.5 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 342.5 | 243.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 600.0 | 1.42× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 343.0 | 242.0 | 1.42× faster |
| isnan | 1,024 elements | 401.0 | 282.5 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,290.1 | 9,350.1 | 1.42× faster |
| Column-major output: add | 16 × 8, int64, transposed | 355.5 | 250.0 | 1.42× faster |
| isinf | 1,024 elements | 397.5 | 279.5 | 1.42× faster |
| random.seed | seed value | 1,376.5 | 967.0 | 1.42× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 342.5 | 240.5 | 1.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 660.0 | 1.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: sign | 512 × 3, float64 | 960.1 | 670.0 | 1.43× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 344.0 | 240.0 | 1.43× faster |
| Column-major output: less | 16 × 8, float64, transposed | 345.5 | 241.0 | 1.43× faster |
| absolute | 1,024 elements | 390.6 | 272.4 | 1.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,090.0 | 760.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 7,800.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 8,000.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 8,200.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| copysign | 1,024 elements | 748.5 | 517.5 | 1.45× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,686.5 | 1,162.0 | 1.45× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 348.5 | 240.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 7,500.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| zeros | 3 elements | 129.4 | 88.9 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,186.4 | 813.7 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| square | 1,024 elements | 432.5 | 295.5 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,547.6 | 7,200.1 | 1.46× faster |
| integer operator.negative | 1,024 elements, int64 | 377.4 | 257.6 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Output reuse: clip | 512 × 3, float64 | 1,915.0 | 1,300.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 2,000.0 | 1.48× faster |
| empty | 1,024 elements | 150.9 | 102.3 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,705.1 | 9,290.1 | 1.48× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 358.5 | 242.5 | 1.48× faster |
| abs | 1,024 elements | 389.3 | 262.9 | 1.48× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 386.5 | 261.0 | 1.48× faster |
| subtract | 1,024 elements | 440.0 | 295.8 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,130.1 | 4,110.1 | 1.49× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 381.0 | 255.0 | 1.49× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,234.0 | 3,500.5 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,212.6 | 810.8 | 1.50× faster |
| divmod | 1,024 elements | 5,213.9 | 3,484.1 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 2,390.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 599.9 | 400.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 405.0 | 270.0 | 1.50× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| logical not | 1,024 elements | 704.6 | 468.1 | 1.51× faster |
| empty | 3 elements | 124.5 | 82.6 | 1.51× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.1 | 3,310.1 | 1.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,895.0 | 1,914.0 | 1.51× faster |
| float64 | scalar 1,024 | 129.5 | 85.5 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 6,500.0 | 1.52× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.1 | 560.0 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| operator.divmod | 1,024 elements | 1,915.1 | 1,257.5 | 1.52× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,845.0 | 5,150.1 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,150.1 | 4,035.0 | 1.52× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,310.0 | 1,515.0 | 1.52× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 950.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.5 | 1,700.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,125.1 | 4,655.0 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 470.0 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,904.0 | 1,242.1 | 1.53× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,638.5 | 1,068.1 | 1.53× faster |
| multiply | 1,024 elements | 434.5 | 283.2 | 1.53× faster |
| float64 | scalar 3 | 130.5 | 85.0 | 1.54× faster |
| Output reuse: fmax | 512 × 3, float64 | 845.0 | 550.0 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,627.5 | 1,059.1 | 1.54× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,273.6 | 9,928.6 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 371.5 | 241.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,950.0 | 3,200.0 | 1.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 730.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| sign | 1,024 elements | 703.2 | 453.6 | 1.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.9 | 150.2 | 1.55× faster |
| integer mod | 1,024 elements, int64 | 1,628.9 | 1,050.4 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,350.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 540.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.1 | 225.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 7,700.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.5 | 7,700.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 390.0 | 1.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,250.5 | 7,800.0 | 1.57× faster |
| add | 1,024 elements | 446.7 | 284.4 | 1.57× faster |
| nvarray | 3 elements | 137.0 | 87.2 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 7,000.5 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.5 | 700.0 | 1.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 540.0 | 1.57× faster |
| rint | 1,024 elements | 427.5 | 271.5 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 392.9 | 249.2 | 1.58× faster |
| around.decimals | 1,024 elements | 2,201.5 | 1,393.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| round.decimals | 1,024 elements | 2,215.5 | 1,397.5 | 1.59× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 1,020.1 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 7,350.0 | 1.59× faster |
| iterable | 1,024 elements | 117.0 | 73.5 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 4,440.1 | 1.59× faster |
| radians | 3 elements | 213.4 | 133.9 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| iterable | 3 elements | 117.5 | 73.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| less equal | 1,024 elements | 404.9 | 252.5 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| equal | 1,024 elements | 420.2 | 261.3 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.1 | 740.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 401.4 | 248.9 | 1.61× faster |
| greater | 1,024 elements | 423.1 | 262.2 | 1.61× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,810.0 | 1,740.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 6,150.5 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 466.1 | 287.4 | 1.62× faster |
| random.uniform | 1,024 elements | 4,838.0 | 2,981.5 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 400.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 5,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,150.0 | 1.63× faster |
| less | 1,024 elements | 407.5 | 250.3 | 1.63× faster |
| integer add | 1,024 elements, int64 | 476.6 | 292.6 | 1.63× faster |
| remainder | 1,024 elements | 5,055.8 | 3,103.9 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Array method: all | 1,024 elements | 785.4 | 481.3 | 1.63× faster |
| greater equal | 1,024 elements | 407.4 | 249.6 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,950.5 | 6,700.0 | 1.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.5 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 603.9 | 368.4 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Array method: copy | 1,024 elements | 314.5 | 191.3 | 1.64× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,532.1 | 3,971.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 6,200.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,800.0 | 1.65× faster |
| integer equal | 1,024 elements, int64 | 421.0 | 255.1 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.5 | 6,800.0 | 1.65× faster |
| fabs | 3 elements | 232.5 | 140.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| invert | 1,024 elements | 458.2 | 276.2 | 1.66× faster |
| integer less equal | 1,024 elements, int64 | 415.9 | 250.6 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,595.9 | 1,563.7 | 1.66× faster |
| power | 3 elements | 269.3 | 161.9 | 1.66× faster |
| integer abs | 1,024 elements, int64 | 432.0 | 259.5 | 1.66× faster |
| mod | 1,024 elements | 5,133.4 | 3,081.5 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 599.9 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,270.1 | 4,360.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.5 | 600.0 | 1.67× faster |
| left shift | 1,024 elements | 511.9 | 306.2 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 422.8 | 252.9 | 1.67× faster |
| Output reuse: left shift | 512 × 3, int64 | 820.0 | 490.0 | 1.67× faster |
| integer less | 1,024 elements, int64 | 416.7 | 249.0 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 385.0 | 230.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 416.6 | 248.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| Array method: astype | 1,024 elements | 476.7 | 283.9 | 1.68× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| deg2rad | 3 elements | 225.3 | 134.1 | 1.68× faster |
| bitwise invert | 1,024 elements | 444.7 | 264.6 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| bitwise and | 1,024 elements | 516.6 | 306.9 | 1.68× faster |
| bitwise not | 1,024 elements | 445.6 | 264.6 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| add | 3 elements | 245.6 | 145.5 | 1.69× faster |
| floor divide | 1,024 elements | 5,086.2 | 3,012.1 | 1.69× faster |
| array | 3 elements | 219.2 | 129.8 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 740.1 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 419.2 | 248.1 | 1.69× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 709.0 | 419.5 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| trunc | 3 elements | 252.5 | 149.0 | 1.69× faster |
| integer absolute | 1,024 elements, int64 | 440.0 | 259.3 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 2,150.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| subtract | 3 elements | 243.7 | 142.8 | 1.71× faster |
| integer operator.add | 1,024 elements, int64 | 485.8 | 284.4 | 1.71× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,080.0 | 1,800.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.9 | 248.2 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 451.0 | 262.4 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 585.0 | 340.0 | 1.72× faster |
| fmin | 3 elements | 265.0 | 154.0 | 1.72× faster |
| Array method: flatten | 1,024 elements | 327.0 | 189.6 | 1.72× faster |
| pow | 3 elements | 280.1 | 162.4 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 462.0 | 267.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 220.0 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 435.6 | 250.9 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 710.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 484.5 | 277.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.9 | 276.5 | 1.75× faster |
| logical or | 1,024 elements | 753.1 | 430.3 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.5 | 1,400.0 | 1.75× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,491.5 | 1,994.5 | 1.75× faster |
| fromiter | 3 elements | 432.5 | 246.5 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| operator.xor | 1,024 elements | 488.4 | 277.6 | 1.76× faster |
| bitwise or | 1,024 elements | 493.0 | 280.2 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.4 | 361.3 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| bitwise xor | 1,024 elements | 494.6 | 280.1 | 1.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.5 | 1,500.0 | 1.77× faster |
| degrees | 3 elements | 215.4 | 121.9 | 1.77× faster |
| operator.left shift | 1,024 elements | 556.0 | 314.4 | 1.77× faster |
| integer operator.subtract | 1,024 elements, int64 | 502.2 | 283.4 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,250.0 | 1.78× faster |
| remainder | 3 elements | 252.1 | 141.6 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 1,600.0 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 423.0 | 237.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| fmax | 3 elements | 268.0 | 150.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,080.0 | 1.79× faster |
| multiply | 3 elements | 253.7 | 141.9 | 1.79× faster |
| mod | 3 elements | 262.1 | 146.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 335.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 385.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,050.0 | 5,600.0 | 1.79× faster |
| take | 1,024 elements | 1,395.5 | 777.5 | 1.79× faster |
| 3D vector addition | pre-existing rows | 264.1 | 147.0 | 1.80× faster |
| not equal | 1,024 elements | 473.6 | 263.6 | 1.80× faster |
| square | 3 elements | 240.0 | 133.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,250.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,870.1 | 4,370.1 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 500.0 | 1.80× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,682.1 | 6,486.1 | 1.80× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 310.0 | 1.81× faster |
| Array method: flatten | 3 elements | 175.5 | 97.1 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 210.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.5 | 5,800.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 6,700.0 | 1.82× faster |
| empty like | 3 elements | 204.0 | 112.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 452.7 | 247.9 | 1.83× faster |
| 2D vector addition | pre-existing rows | 268.4 | 146.7 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.2 | 146.0 | 1.83× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,226.2 | 13,769.1 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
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
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.5 | 1,800.0 | 1.83× faster |
| arcsinh | 3 elements | 256.0 | 139.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 7,000.0 | 1.84× faster |
| Output reuse: floor | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.5 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,363.4 | 2,364.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| signbit | 3 elements | 234.5 | 127.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| sinh | 3 elements | 267.5 | 144.5 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 431.6 | 232.8 | 1.85× faster |
| Array method: copy | 3 elements | 179.0 | 96.5 | 1.85× faster |
| ndim | 1,024 elements | 168.0 | 90.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| ndim | 3 elements | 169.0 | 91.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,350.0 | 1,800.0 | 1.86× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 290.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 6,750.5 | 1.87× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| 2D vector subtraction | pre-existing rows | 264.8 | 141.5 | 1.87× faster |
| rad2deg | 3 elements | 226.0 | 120.7 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.1 | 254.7 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 6,400.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| isfinite | 3 elements | 242.0 | 129.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 2,050.0 | 1.88× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,415.3 | 16,175.1 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.5 | 2,100.0 | 1.88× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,125.1 | 4,317.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| concatenate | 1,024 elements | 739.5 | 392.5 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 97.5 | 1.89× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 990.0 | 1.89× faster |
| Arguments: astype dtype | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| 3D vector subtraction | pre-existing rows | 267.3 | 141.1 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 950.0 | 1.89× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 285.0 | 1.89× faster |
| true divide | 3 elements | 248.0 | 130.7 | 1.90× faster |
| unique: return counts | 512 elements | 7,525.0 | 3,965.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| signbit | 1,024 elements | 374.5 | 197.0 | 1.90× faster |
| isnan | 3 elements | 244.5 | 128.5 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 315.0 | 1.90× faster |
| isinf | 3 elements | 244.0 | 128.0 | 1.91× faster |
| concatenate | 3 elements | 399.5 | 209.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 2,150.0 | 1.91× faster |
| frombuffer.writable | 3 elements | 185.0 | 97.0 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.2 | 146.9 | 1.91× faster |
| Array method: astype | 3 elements | 222.7 | 116.7 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: divmod | 8 × 3, float64 | 860.0 | 450.0 | 1.91× faster |
| log10 | 3 elements | 248.5 | 130.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,275.0 | 2,752.0 | 1.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 3,700.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,514.6 | 6,494.1 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,040.3 | 15,050.2 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| Arguments: transpose axes | 8 × 3, float64 | 425.0 | 220.0 | 1.93× faster |
| log1p | 3 elements | 244.5 | 126.5 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,100.5 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 1,250.0 | 1.94× faster |
| normalize | 1,024 elements | 1,844.2 | 952.4 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 3,200.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,209.0 | 623.9 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 244.0 | 125.5 | 1.94× faster |
| divide | 3 elements | 243.4 | 125.1 | 1.95× faster |
| expm1 | 3 elements | 244.5 | 125.5 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,482.8 | 760.7 | 1.95× faster |
| log2 | 3 elements | 238.0 | 122.0 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,484.6 | 760.2 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,950.5 | 5,600.0 | 1.96× faster |
| arcsin | 3 elements | 244.5 | 125.0 | 1.96× faster |
| arctan | 3 elements | 240.0 | 122.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,700.0 | 2,900.5 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,503.8 | 759.6 | 1.98× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,345.3 | 14,280.1 | 1.98× faster |
| log | 3 elements | 241.5 | 121.5 | 1.99× faster |
| floor divide | 3 elements | 261.8 | 131.7 | 1.99× faster |
| integer subtract | 3 elements, int64 | 242.3 | 121.7 | 1.99× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,231.6 | 618.5 | 1.99× faster |
| exp | 3 elements | 238.0 | 119.5 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,190.6 | 591.8 | 2.01× faster |
| integer add | 3 elements, int64 | 252.8 | 125.3 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.5 | 5,700.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,300.0 | 2.02× faster |
| operator.divmod | 3 elements | 572.2 | 283.3 | 2.02× faster |
| arctan2 | 3 elements | 256.9 | 126.8 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,400.0 | 2.03× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,287.0 | 1,619.5 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 315.0 | 2.03× faster |
| copy | 1,024 elements | 507.5 | 249.5 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 5,500.0 | 2.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 260.0 | 2.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 260.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| column stack | 1,024 elements | 1,727.0 | 843.5 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,900.0 | 2.05× faster |
| fmin.different | 3 elements | 239.5 | 116.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,300.0 | 2.06× faster |
| logical xor | 3 elements | 256.7 | 124.8 | 2.06× faster |
| integer multiply | 3 elements, int64 | 250.5 | 121.7 | 2.06× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 473.0 | 229.0 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 442.5 | 214.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,803.0 | 870.5 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 720.0 | 347.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 239.0 | 114.9 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 3,937.4 | 1,883.8 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 430.0 | 2.09× faster |
| integer divmod | 3 elements, int64 | 555.1 | 265.0 | 2.09× faster |
| bitwise xor | 3 elements | 240.6 | 114.6 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: ceil | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 373.2 | 177.6 | 2.10× faster |
| isscalar | 1,024 elements | 528.5 | 251.5 | 2.10× faster |
| integer divide | 1,024 elements, int64 | 1,308.3 | 622.5 | 2.10× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 490.0 | 2.10× faster |
| bitwise and | 3 elements | 245.9 | 116.7 | 2.11× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,378.5 | 1,128.0 | 2.11× faster |
| integer less equal | 3 elements, int64 | 253.8 | 120.3 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,080.0 | 2.11× faster |
| floor | 3 elements | 228.8 | 108.2 | 2.11× faster |
| tan | 3 elements | 228.8 | 108.2 | 2.11× faster |
| where | 1,024 elements | 1,072.3 | 506.1 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 245.0 | 2.12× faster |
| integer power | 3 elements, int64 | 238.2 | 112.1 | 2.12× faster |
| isscalar | 3 elements | 531.5 | 250.0 | 2.13× faster |
| copy | 3 elements | 325.5 | 153.0 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 150.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,950.0 | 5,600.0 | 2.13× faster |
| integer not equal | 3 elements, int64 | 242.1 | 113.3 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| integer greater | 3 elements, int64 | 240.7 | 112.4 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| size | 1,024 elements | 209.0 | 97.5 | 2.14× faster |
| empty like | 1,024 elements | 240.5 | 112.0 | 2.15× faster |
| sin | 3 elements | 219.3 | 102.1 | 2.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 406.0 | 189.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer pow | 3 elements, int64 | 242.1 | 112.6 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| ceil | 3 elements | 217.8 | 101.1 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,900.0 | 2.16× faster |
| integer equal | 3 elements, int64 | 246.6 | 114.2 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 185.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,550.5 | 2,100.0 | 2.17× faster |
| rint | 3 elements | 233.0 | 107.5 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,000.0 | 2.17× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 230.0 | 2.17× faster |
| size | 3 elements | 208.0 | 95.5 | 2.18× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,160.3 | 14,270.2 | 2.18× faster |
| equal | 3 elements | 250.7 | 114.8 | 2.18× faster |
| logical or | 3 elements | 266.1 | 121.8 | 2.18× faster |
| not equal | 3 elements | 248.3 | 113.6 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.5 | 6,750.5 | 2.19× faster |
| maximum | 3 elements | 245.0 | 111.7 | 2.19× faster |
| logical not | 3 elements | 228.2 | 104.0 | 2.19× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 414.0 | 188.5 | 2.20× faster |
| logical and | 3 elements | 250.4 | 114.0 | 2.20× faster |
| cos | 3 elements | 219.5 | 99.9 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.5 | 500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,850.5 | 7,200.0 | 2.20× faster |
| integer less | 3 elements, int64 | 249.7 | 113.4 | 2.20× faster |
| greater | 3 elements | 249.6 | 113.3 | 2.20× faster |
| greater equal | 3 elements | 249.9 | 113.4 | 2.20× faster |
| invert | 3 elements | 225.5 | 102.3 | 2.20× faster |
| bitwise not | 3 elements | 214.2 | 97.1 | 2.21× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 416.0 | 188.5 | 2.21× faster |
| integer negative | 3 elements, int64 | 213.7 | 96.8 | 2.21× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,186.0 | 985.5 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.5 | 5,400.0 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 670.0 | 2.22× faster |
| less equal | 3 elements | 251.0 | 112.8 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| integer operator.multiply | 3 elements, int64 | 262.4 | 117.2 | 2.24× faster |
| right shift | 3 elements | 253.2 | 112.9 | 2.24× faster |
| bitwise or | 3 elements | 255.7 | 113.9 | 2.24× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 376.5 | 167.5 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer mod | 3 elements, int64 | 243.3 | 108.1 | 2.25× faster |
| integer operator.less equal | 3 elements, int64 | 265.6 | 118.0 | 2.25× faster |
| arccos | 3 elements | 222.2 | 98.5 | 2.26× faster |
| integer operator.add | 3 elements, int64 | 263.4 | 116.7 | 2.26× faster |
| integer remainder | 3 elements, int64 | 244.9 | 108.0 | 2.27× faster |
| less | 3 elements | 253.3 | 111.6 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 265.8 | 117.1 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,120.0 | 930.0 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 439.5 | 192.4 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 258.8 | 113.2 | 2.29× faster |
| sign | 3 elements | 219.5 | 96.0 | 2.29× faster |
| integer absolute | 3 elements, int64 | 215.2 | 94.1 | 2.29× faster |
| bitwise invert | 3 elements | 222.1 | 97.1 | 2.29× faster |
| result type | 3 elements | 165.7 | 72.4 | 2.29× faster |
| diag | 3 elements | 769.0 | 336.0 | 2.29× faster |
| left shift | 3 elements | 255.2 | 111.4 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.5 | 1,200.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,400.0 | 2.30× faster |
| sqrt | 3 elements | 213.4 | 92.8 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,850.0 | 5,150.5 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.5 | 500.0 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 272.5 | 118.3 | 2.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,890.0 | 820.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 480.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| atleast 1d | 3 elements | 205.0 | 88.5 | 2.32× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,530.0 | 660.0 | 2.32× faster |
| atleast 1d | 1,024 elements | 204.0 | 88.0 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,400.0 | 2.32× faster |
| column stack | 3 elements | 1,149.5 | 495.0 | 2.32× faster |
| integer minimum | 3 elements, int64 | 239.5 | 103.1 | 2.32× faster |
| integer positive | 3 elements, int64 | 212.0 | 91.2 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 226.0 | 97.2 | 2.33× faster |
| integer maximum | 3 elements, int64 | 239.3 | 102.8 | 2.33× faster |
| argmin | 1,024 elements | 1,108.0 | 475.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 409.5 | 175.5 | 2.33× faster |
| copysign | 3 elements | 259.0 | 111.0 | 2.33× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 532.5 | 228.0 | 2.34× faster |
| minimum | 3 elements | 246.0 | 105.3 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,150.0 | 5,200.0 | 2.34× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 729.0 | 312.0 | 2.34× faster |
| atleast 2d | 1,024 elements | 379.0 | 162.0 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 226.3 | 96.5 | 2.35× faster |
| operator.xor | 3 elements | 274.2 | 116.9 | 2.35× faster |
| reshape | 1,024 elements | 535.0 | 228.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| operator.floordiv | 3 elements | 264.2 | 112.1 | 2.36× faster |
| integer operator.subtract | 3 elements, int64 | 280.8 | 119.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| negative | 3 elements | 229.5 | 96.9 | 2.37× faster |
| positive | 3 elements | 219.6 | 92.4 | 2.38× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 986.5 | 414.5 | 2.38× faster |
| operator.right shift | 3 elements | 265.4 | 111.5 | 2.38× faster |
| hypot | 3 elements | 264.1 | 110.9 | 2.38× faster |
| integer operator.greater equal | 3 elements, int64 | 265.5 | 111.4 | 2.38× faster |
| integer abs | 3 elements, int64 | 224.8 | 94.3 | 2.38× faster |
| vstack | 1,024 elements | 1,648.0 | 690.5 | 2.39× faster |
| absolute | 3 elements | 218.4 | 91.5 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.2 | 111.6 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 262.2 | 109.5 | 2.39× faster |
| integer operator.greater | 3 elements, int64 | 264.5 | 110.3 | 2.40× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,255.0 | 940.0 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| atleast 2d | 3 elements | 387.0 | 161.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| result type | 1,024 elements | 172.9 | 71.6 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.less | 3 elements, int64 | 271.5 | 112.1 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 350.1 | 2.43× faster |
| Array method: prod | 3 elements | 445.5 | 183.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.7 | 110.5 | 2.44× faster |
| unravel index | 3 elements | 517.5 | 212.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| bincount | 3 elements | 268.5 | 109.5 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 817.5 | 333.0 | 2.45× faster |
| operator.left shift | 3 elements | 284.5 | 115.6 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.not equal | 3 elements, int64 | 276.5 | 112.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Array method: max | 3 elements | 355.9 | 143.3 | 2.48× faster |
| nanmin | 1,024 elements, finite/NaN | 1,789.5 | 720.5 | 2.48× faster |
| integer operator.positive | 3 elements, int64 | 231.2 | 92.9 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 281.1 | 112.9 | 2.49× faster |
| frombuffer | 3 elements | 219.5 | 88.0 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 264.1 | 105.8 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,250.0 | 500.5 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 242.6 | 97.1 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 480.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 1,010.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 484.5 | 193.3 | 2.51× faster |
| frombuffer | 1,024 elements | 221.0 | 88.0 | 2.51× faster |
| abs | 3 elements | 229.0 | 91.1 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,550.0 | 2.52× faster |
| arange | 3 elements | 269.4 | 107.0 | 2.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,725.0 | 685.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| full | 1,024 elements | 712.5 | 282.0 | 2.53× faster |
| unravel index | 1,024 elements | 1,821.5 | 720.5 | 2.53× faster |
| amax | 1,024 elements | 1,031.8 | 407.9 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,950.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| interp.periodic | 1,024 elements | 24,800.2 | 9,751.1 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,650.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| Array method: min | 3 elements | 365.1 | 142.5 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 234.7 | 91.6 | 2.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 390.0 | 2.56× faster |
| 2D vector negation | pre-existing rows | 239.4 | 93.2 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| amin | 1,024 elements | 1,056.4 | 410.0 | 2.58× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.1 | 470.0 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 246.7 | 95.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| around.decimals | 3 elements | 1,622.0 | 622.5 | 2.61× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 610.0 | 2.61× faster |
| shape | 1,024 elements | 193.0 | 74.0 | 2.61× faster |
| diag | 32 elements | 999.0 | 382.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,900.0 | 2.62× faster |
| bool | scalar 3 | 186.0 | 71.0 | 2.62× faster |
| shape | 3 elements | 191.5 | 73.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,050.5 | 400.0 | 2.63× faster |
| bool | scalar 1,024 | 186.5 | 71.0 | 2.63× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,575.0 | 1,360.0 | 2.63× faster |
| searchsorted | 1,024 elements | 10,530.1 | 3,995.0 | 2.64× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 104,269.9 | 39,488.3 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| round.decimals | 3 elements | 1,623.0 | 613.5 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| diagonal | 1 × 3 | 501.5 | 189.0 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 17,795.2 | 6,690.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place left shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 4,350.0 | 1,630.0 | 2.67× faster |
| reshape | 3 elements | 556.0 | 208.0 | 2.67× faster |
| diagonal | 32 × 32 | 508.5 | 190.0 | 2.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 720.0 | 2.68× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,390.0 | 2.68× faster |
| ones | 1,024 elements | 776.0 | 288.4 | 2.69× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,879.0 | 1,809.5 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.0 | 106.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| Arguments: unique equal nan | 512 elements | 7,310.0 | 2,700.1 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 19,250.5 | 7,100.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| vstack | 3 elements | 1,297.5 | 477.5 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,250.0 | 2.72× faster |
| transpose | 1 × 3 | 326.5 | 120.0 | 2.72× faster |
| 3D vector negation | pre-existing rows | 249.8 | 91.8 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| integer operator.absolute | 3 elements, int64 | 248.0 | 90.9 | 2.73× faster |
| transpose | 16 × 64 | 327.5 | 120.0 | 2.73× faster |
| nonzero | 3 elements | 410.5 | 150.0 | 2.74× faster |
| array equiv | 1,024 elements | 1,368.0 | 499.0 | 2.74× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 645.0 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.5 | 2.75× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.1 | 560.1 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| array equal | 1,024 elements | 1,134.5 | 411.5 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 270.0 | 2.78× faster |
| Array method: any | 3 elements | 723.0 | 260.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| count nonzero | 3 elements | 219.5 | 78.5 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 650.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 655.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.5 | 4,400.0 | 2.81× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| eye | 2 × 2 | 752.0 | 267.0 | 2.82× faster |
| Output reuse: sum | 512 × 3, float64 | 4,790.1 | 1,700.1 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 450.0 | 2.82× faster |
| outer | 1,024 elements | 6,474.6 | 2,293.0 | 2.82× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,160.0 | 410.0 | 2.83× faster |
| flip | 3 elements | 362.5 | 128.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.1 | 760.0 | 2.84× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 980.0 | 2.84× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,165.0 | 410.0 | 2.84× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,165.0 | 410.0 | 2.84× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,063.0 | 19,694.7 | 2.85× faster |
| flip | 1,024 elements | 365.0 | 128.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,450.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 253.8 | 88.7 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.1 | 790.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| eye | 32 × 32 | 1,042.5 | 361.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 630.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 300.0 | 2.90× faster |
| array equiv | 3 elements | 1,060.0 | 365.5 | 2.90× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 780.0 | 2.90× faster |
| squared distance | 1,024 elements | 1,281.9 | 439.8 | 2.91× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,140.0 | 1,420.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 574.5 | 197.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.5 | 2.92× faster |
| full like | 1,024 elements | 882.5 | 302.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 150.1 | 2.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.5 | 899.9 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 950.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.5 | 1,000.0 | 2.95× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,683.0 | 569.0 | 2.96× faster |
| all | 1,024 elements | 1,370.9 | 462.8 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,400.0 | 2.98× faster |
| random.randint | 1,024 elements | 8,891.1 | 2,976.5 | 2.99× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,152.9 | 15,080.6 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.5 | 3,700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,950.5 | 650.0 | 3.00× faster |
| clip | 1,024 elements | 1,747.5 | 580.0 | 3.01× faster |
| trace | 32 × 32 | 760.0 | 252.0 | 3.02× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,045.2 | 4,985.1 | 3.02× faster |
| Arguments: interp period | 512 elements | 9,640.0 | 3,170.1 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,550.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| intp | scalar 3 | 212.0 | 69.5 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 730.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 15,000.1 | 4,890.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.5 | 2,100.0 | 3.07× faster |
| Array protocol: repr | 1,024 int64 elements | 17,480.7 | 5,683.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 1,024 | 214.0 | 69.5 | 3.08× faster |
| divmod | 3 elements | 563.3 | 182.7 | 3.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| frombuffer.offset | 3 elements | 408.5 | 132.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| diff | 1,024 elements | 1,636.5 | 528.0 | 3.10× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,050.1 | 4,855.1 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| int64 | scalar 1,024 | 216.0 | 69.5 | 3.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 740.0 | 3.11× faster |
| int64 | scalar 3 | 228.5 | 73.5 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| arange | 1,024 elements | 649.6 | 208.8 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 899.9 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| Array method: sum | 1,024 elements | 526.4 | 168.5 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| squeeze | 1 × 3 | 249.0 | 79.5 | 3.13× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 680.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.5 | 5,000.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| fliplr | 1,024 elements | 292.5 | 93.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| trace | 1 × 3 | 750.5 | 238.0 | 3.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.5 | 650.0 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 416.0 | 131.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| positive | 1,024 elements | 603.6 | 190.4 | 3.17× faster |
| fliplr | 3 elements | 295.0 | 93.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 15,025.1 | 4,735.1 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| stack | 1,024 elements | 1,789.5 | 562.2 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,150.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,800.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.5 | 1,000.0 | 3.20× faster |
| linspace: dtype=float64 | 512 samples | 3,465.0 | 1,080.0 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| around | 1,024 elements | 911.0 | 281.0 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.5 | 1,850.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| array equal | 3 elements | 882.5 | 270.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.5 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,950.5 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| matmul | 1,024 elements | 915.7 | 277.8 | 3.30× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,110.0 | 640.1 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| round | 1,024 elements | 853.9 | 257.9 | 3.31× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,855.1 | 560.0 | 3.31× faster |
| random.rand | 3 elements | 437.5 | 132.0 | 3.31× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,651.0 | 496.5 | 3.33× faster |
| broadcast arrays | 3 elements | 992.0 | 298.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 450.0 | 3.33× faster |
| Array method: any | 1,024 elements | 874.5 | 262.0 | 3.34× faster |
| broadcast to | 3 elements | 1,788.5 | 535.0 | 3.34× faster |
| broadcast arrays | 1,024 elements | 976.5 | 292.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,692.5 | 503.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| matmul | 3 elements | 463.8 | 137.6 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 305.0 | 3.38× faster |
| Output reuse: stack | 8 × 3, float64 | 1,760.0 | 520.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 999.9 | 3.40× faster |
| Array method: sum | 3 elements | 359.8 | 105.6 | 3.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.0 | 720.0 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| Array protocol: iter | 3 int64 elements | 470.3 | 136.6 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 899.9 | 3.44× faster |
| flatnonzero | 3 elements | 756.5 | 219.5 | 3.45× faster |
| moveaxis | 1 × 3 | 2,125.0 | 616.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| distance | 1,024 elements | 1,737.5 | 502.3 | 3.46× faster |
| meshgrid | two 32-element vectors | 7,932.1 | 2,285.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,605.1 | 460.0 | 3.49× faster |
| moveaxis | 16 × 64 | 2,129.0 | 610.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 300.0 | 3.50× faster |
| cumprod | 1,024 elements | 4,625.3 | 1,313.6 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.5 | 950.0 | 3.53× faster |
| ix  | 1,024 elements | 1,659.0 | 469.8 | 3.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 4,500.0 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,050.0 | 580.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: mean | 512 × 3, float64 | 6,035.1 | 1,700.1 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| linspace: dtype=int64 | 512 samples | 4,210.1 | 1,180.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.1 | 500.0 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.8 | 142.3 | 3.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| nonzero | 1,024 elements | 2,289.0 | 638.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.1 | 580.0 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.5 | 140.3 | 3.62× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 832.0 | 230.0 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 560.0 | 3.62× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| identity | 32 × 32 | 1,415.5 | 388.5 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,873.5 | 1,333.5 | 3.65× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 410.0 | 3.66× faster |
| dot | 1,024 elements | 786.6 | 214.8 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 503.6 | 137.3 | 3.67× faster |
| ix  | 3 elements | 1,663.6 | 452.3 | 3.68× faster |
| Arguments: ones like shape | 8 × 3, float64 | 885.0 | 240.0 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,985.1 | 2,430.1 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 270.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.1 | 1,510.0 | 3.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 600.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.4 | 136.8 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 519.4 | 138.7 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 200.0 | 3.75× faster |
| diff | 3 elements | 1,547.0 | 412.5 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.6 | 142.5 | 3.75× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.1 | 1,950.0 | 3.75× faster |
| stack | 3 elements | 1,307.2 | 347.9 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.7 | 135.3 | 3.76× faster |
| vecdot | 3 elements | 412.0 | 109.5 | 3.76× faster |
| fromiter | 1,024 elements | 13,572.6 | 3,599.5 | 3.77× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 888.5 | 235.5 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.5 | 3.78× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| Arguments: searchsorted right | 512 elements | 795.0 | 210.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 531.6 | 140.4 | 3.79× faster |
| flatnonzero | 1,024 elements | 2,630.5 | 694.0 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 534.1 | 140.6 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 500.0 | 3.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.1 | 710.0 | 3.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| linspace: retstep=True | 512 samples | 3,210.0 | 840.0 | 3.82× faster |
| broadcast shapes | 1,024 elements | 942.0 | 246.0 | 3.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.2 | 136.4 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,390.0 | 1,400.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 451.5 | 117.0 | 3.86× faster |
| integer operator.matmul | 3 elements, int64 | 454.5 | 117.7 | 3.86× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.6 | 137.3 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 750.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,150.0 | 3.87× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,380.0 | 1,390.0 | 3.87× faster |
| linspace: dtype=bool | 512 samples | 3,755.0 | 970.0 | 3.87× faster |
| ones like | 1,024 elements | 1,098.0 | 283.5 | 3.87× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,905.0 | 750.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 851.5 | 219.5 | 3.88× faster |
| 2D vector addition | existing row, tuple as right operand | 429.5 | 110.7 | 3.88× faster |
| ravel multi index | 3 elements | 651.0 | 167.5 | 3.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,405.1 | 1,390.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 552.0 | 141.8 | 3.89× faster |
| operator.matmul | 1,024 elements | 941.5 | 241.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,669.5 | 428.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,050.0 | 3.90× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,075.6 | 4,369.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 550.3 | 140.7 | 3.91× faster |
| rollaxis | 1 × 3 | 533.0 | 136.0 | 3.92× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,150.0 | 3.94× faster |
| rollaxis | 16 × 64 | 534.5 | 135.5 | 3.94× faster |
| where | 3 elements | 502.5 | 127.3 | 3.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 559.9 | 141.5 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 553.6 | 139.8 | 3.96× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 450.0 | 3.98× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,790.0 | 450.0 | 3.98× faster |
| identity | 2 × 2 | 1,169.5 | 293.5 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 531.1 | 133.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| inner | 1,024 elements | 917.5 | 229.0 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 429.0 | 107.0 | 4.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 525.0 | 4.02× faster |
| radians | 1,024 elements | 1,187.3 | 295.2 | 4.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.3 | 111.1 | 4.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.5 | 111.6 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,951.6 | 3,187.0 | 4.06× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,652.0 | 406.5 | 4.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 429.9 | 105.0 | 4.09× faster |
| integer true divide | 3 elements, int64 | 514.5 | 125.6 | 4.10× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 433.9 | 105.8 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| Arguments: var correction | 512 × 3, float64 | 14,575.2 | 3,550.0 | 4.11× faster |
| integer divide | 3 elements, int64 | 510.9 | 124.4 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.4 | 107.7 | 4.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 14,485.2 | 3,520.1 | 4.11× faster |
| repeat | 1,024 elements | 1,983.5 | 481.0 | 4.12× faster |
| full | 3 elements | 483.0 | 117.0 | 4.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.8 | 109.5 | 4.14× faster |
| hstack | 1,024 elements | 1,420.6 | 343.5 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| expand dims | 3 elements | 1,259.0 | 302.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector addition | existing row, tuple as left operand | 452.9 | 108.6 | 4.17× faster |
| 3D vector addition | existing row, tuple as right operand | 464.8 | 111.4 | 4.17× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,400.5 | 14,705.6 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 439.9 | 105.2 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| Array method: all | 3 elements | 606.8 | 144.7 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| expand dims | 1,024 elements | 1,264.5 | 301.0 | 4.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 680.0 | 4.21× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,845.2 | 6,850.0 | 4.21× faster |
| full like | 3 elements | 602.5 | 143.0 | 4.21× faster |
| squared length | 1,024 elements | 859.7 | 203.6 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.5 | 112.3 | 4.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,655.1 | 3,460.1 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as right operand | 467.6 | 110.2 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,380.7 | 5,273.0 | 4.24× faster |
| deg2rad | 1,024 elements | 1,251.5 | 293.9 | 4.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,010.1 | 940.0 | 4.27× faster |
| broadcast shapes | 3 elements | 1,049.5 | 244.0 | 4.30× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,355.1 | 1,010.0 | 4.31× faster |
| unique: return index | 512 elements | 8,985.1 | 2,080.0 | 4.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,425.3 | 6,780.1 | 4.34× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 145.0 | 4.34× faster |
| broadcast to | 1,024 elements | 1,744.0 | 401.0 | 4.35× faster |
| cumsum | 1,024 elements | 4,418.0 | 1,015.5 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 480.3 | 110.3 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 21,697.7 | 4,976.6 | 4.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,300.2 | 3,505.0 | 4.37× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,340.0 | 305.0 | 4.39× faster |
| 3D vector addition | existing row, tuple as left operand | 476.3 | 108.3 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,705.0 | 1,750.0 | 4.40× faster |
| array split | 1,024 elements | 4,672.0 | 1,060.5 | 4.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,650.0 | 600.0 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.1 | 190.0 | 4.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 900.0 | 4.43× faster |
| indices | 32 × 32 | 2,422.5 | 541.5 | 4.47× faster |
| repeat | 3 elements | 672.5 | 149.5 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 3D vector subtraction | existing row, tuple as left operand | 481.1 | 106.9 | 4.50× faster |
| array split | 3 elements | 4,047.5 | 894.5 | 4.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,400.2 | 5,820.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 660.0 | 4.55× faster |
| interp | 1,024 elements | 3,296.5 | 722.5 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,385.1 | 520.0 | 4.59× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 500.0 | 4.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,315.0 | 720.0 | 4.60× faster |
| integer operator.true divide | 3 elements, int64 | 537.1 | 116.6 | 4.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,865.1 | 620.0 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,945.3 | 5,830.1 | 4.62× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,485.0 | 320.0 | 4.64× faster |
| operator.matmul | 3 elements | 486.0 | 104.5 | 4.65× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,840.3 | 5,960.0 | 4.67× faster |
| meshgrid | two 3-element vectors | 7,447.1 | 1,593.5 | 4.67× faster |
| zeros like: dtype=int | 8 elements | 845.0 | 180.0 | 4.69× faster |
| zeros like: dtype=float | 8 elements | 845.1 | 180.0 | 4.70× faster |
| split | 1,024 elements | 5,320.0 | 1,131.0 | 4.70× faster |
| split | 3 elements | 4,619.0 | 979.5 | 4.72× faster |
| zeros like: dtype=bool | 512 elements | 900.1 | 190.0 | 4.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,825.3 | 5,440.1 | 4.75× faster |
| argwhere | 1,024 elements | 3,481.1 | 733.0 | 4.75× faster |
| Output reuse: prod | 512 × 3, float64 | 4,515.0 | 950.0 | 4.75× faster |
| 2D vector cross product | pre-existing rows | 346.5 | 72.3 | 4.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.5 | 800.0 | 4.81× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,350.0 | 280.0 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.1 | 970.0 | 4.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,640.2 | 5,680.0 | 4.87× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,725.2 | 5,690.1 | 4.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| interp.unordered | 3 elements | 570.5 | 117.0 | 4.88× faster |
| 2D vector dot product | pre-existing rows | 355.8 | 72.9 | 4.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,480.2 | 5,420.1 | 4.89× faster |
| 3D vector dot product | pre-existing rows | 364.6 | 74.6 | 4.89× faster |
| Array method: mean | 1,024 elements | 1,583.5 | 322.5 | 4.91× faster |
| interp | 3 elements | 567.5 | 115.5 | 4.91× faster |
| dot | 3 elements | 359.8 | 73.2 | 4.92× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,716.5 | 349.0 | 4.92× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,910.3 | 5,650.1 | 4.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,685.0 | 340.0 | 4.96× faster |
| Output reuse: stack | 512 × 3, float64 | 4,970.0 | 1,000.0 | 4.97× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,835.3 | 5,190.1 | 4.98× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,490.1 | 1,100.0 | 4.99× faster |
| prod | 1,024 elements | 2,226.5 | 442.0 | 5.04× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,232.8 | 6,585.6 | 5.05× faster |
| Output reuse: take | 512 × 3, float64 | 2,130.0 | 420.0 | 5.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,300.0 | 2,200.0 | 5.14× faster |
| array | 1,024 elements | 18,886.2 | 3,676.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,221.5 | 236.0 | 5.18× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,740.3 | 5,150.1 | 5.19× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,820.0 | 350.0 | 5.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,005.1 | 1,730.0 | 5.21× faster |
| inner | 3 elements | 468.5 | 90.0 | 5.21× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,000.0 | 960.0 | 5.21× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,000.0 | 960.0 | 5.21× faster |
| linalg.det | 32 × 32 | 6,224.0 | 1,193.6 | 5.21× faster |
| cross | 1,024 × 3 | 16,291.2 | 3,121.7 | 5.22× faster |
| take | 3 elements | 691.5 | 132.5 | 5.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 245.0 | 5.22× faster |
| determinant | 32 × 32 | 6,556.9 | 1,252.4 | 5.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 150.0 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| squared length | 3 elements | 389.3 | 73.6 | 5.29× faster |
| rad2deg | 1,024 elements | 1,199.5 | 226.5 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,980.0 | 560.0 | 5.32× faster |
| isneginf | 1,024 elements | 1,241.5 | 233.0 | 5.33× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,970.1 | 930.0 | 5.34× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 325.0 | 5.38× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 180.0 | 5.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.5 | 550.0 | 5.46× faster |
| degrees | 1,024 elements | 1,243.1 | 227.0 | 5.48× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.1 | 1,550.0 | 5.48× faster |
| Array protocol: contains | 1,024 int64 elements | 1,172.2 | 213.9 | 5.48× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 406.3 | 73.7 | 5.51× faster |
| Array method: mean | 3 elements | 1,395.5 | 253.0 | 5.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 320.0 | 5.53× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,221.3 | 6,345.1 | 5.55× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,555.0 | 460.0 | 5.55× faster |
| diagflat | 32 elements | 2,557.0 | 459.0 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 590.0 | 5.58× faster |
| 2D vector squared length | pre-existing rows | 407.4 | 72.3 | 5.63× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,055.1 | 1,250.0 | 5.64× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,715.0 | 480.0 | 5.66× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 480.0 | 5.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,640.1 | 3,060.0 | 5.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 280.0 | 5.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 190.0 | 5.84× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,696.6 | 1,145.5 | 5.85× faster |
| Output reuse: take | 8 × 3, float64 | 1,170.0 | 200.0 | 5.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,742.0 | 637.5 | 5.87× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.1 | 235.0 | 5.92× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,011.6 | 1,185.0 | 5.92× faster |
| isclose | 1,024 elements | 11,172.1 | 1,879.5 | 5.94× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,556.7 | 4,760.5 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,345.1 | 1,720.0 | 6.01× faster |
| Output reuse: any | 8 × 3, float64 | 1,325.1 | 220.0 | 6.02× faster |
| hstack | 3 elements | 906.1 | 148.0 | 6.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.1 | 1,650.0 | 6.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.1 | 1,650.0 | 6.12× faster |
| Arguments: unique options | 512 elements | 17,485.2 | 2,840.0 | 6.16× faster |
| argmin | 3 elements | 793.0 | 128.5 | 6.17× faster |
| random.uniform | 3 elements | 1,120.0 | 181.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| argmax | 3 elements | 822.5 | 132.0 | 6.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,995.0 | 320.0 | 6.23× faster |
| ones | 3 elements | 544.7 | 87.2 | 6.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 270.0 | 6.33× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,315.5 | 206.0 | 6.39× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 220.0 | 6.41× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 140.0 | 6.43× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,134.0 | 176.0 | 6.44× faster |
| zeros like | 1,024 elements | 936.7 | 144.6 | 6.48× faster |
| ones like | 3 elements | 758.5 | 117.0 | 6.48× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,430.1 | 220.0 | 6.50× faster |
| outer | 3 elements | 1,095.0 | 168.0 | 6.52× faster |
| around | 3 elements | 764.0 | 117.0 | 6.53× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,440.0 | 220.0 | 6.55× faster |
| isneginf | 3 elements | 852.0 | 130.0 | 6.55× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| diagflat | 3 elements | 2,295.0 | 349.0 | 6.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,250.0 | 1,100.0 | 6.59× faster |
| linspace | 1,024 elements | 3,167.6 | 479.5 | 6.61× faster |
| sum | 1,024 elements | 1,130.4 | 170.9 | 6.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,650.0 | 1,000.0 | 6.65× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,330.0 | 200.0 | 6.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,455.1 | 2,320.0 | 6.66× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,070.1 | 310.0 | 6.68× faster |
| isposinf | 1,024 elements | 1,570.5 | 234.5 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.5 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 999.9 | 6.80× faster |
| searchsorted | 3 elements | 704.5 | 103.5 | 6.81× faster |
| linspace: dtype=int64 | 8 samples | 3,490.0 | 510.0 | 6.84× faster |
| ptp | 3 elements | 1,356.0 | 197.5 | 6.87× faster |
| argsort | 3 elements, non-monotonic | 933.0 | 135.5 | 6.89× faster |
| unique: return index | 8 elements | 2,915.1 | 420.0 | 6.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| tile | 1,024 elements | 2,381.0 | 335.0 | 7.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,700.0 | 7.12× faster |
| fabs | 1,024 elements | 2,172.5 | 305.0 | 7.12× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 1,750.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.5 | 1,000.0 | 7.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,335.0 | 185.0 | 7.22× faster |
| round | 3 elements | 671.1 | 92.9 | 7.22× faster |
| linspace: dtype=float64 | 8 samples | 3,030.1 | 410.0 | 7.39× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,115.0 | 150.0 | 7.43× faster |
| cumsum | 3 elements | 1,031.0 | 138.5 | 7.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.5 | 950.0 | 7.47× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,875.0 | 250.0 | 7.50× faster |
| any | 3 elements | 1,235.5 | 161.5 | 7.65× faster |
| zeros like | 3 elements | 679.0 | 88.5 | 7.67× faster |
| linspace: dtype=bool | 8 samples | 3,230.1 | 420.0 | 7.69× faster |
| prod | 3 elements | 944.0 | 122.5 | 7.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 230.0 | 7.74× faster |
| linspace: retstep=True | 8 samples | 2,795.0 | 360.0 | 7.76× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,387.5 | 178.5 | 7.77× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,359.5 | 174.5 | 7.79× faster |
| linspace: endpoint=False | 8 samples | 2,575.0 | 330.0 | 7.80× faster |
| Arguments: interp period | 8 elements | 5,820.0 | 740.0 | 7.86× faster |
| allclose | 1,024 elements | 13,651.1 | 1,728.5 | 7.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,125.2 | 1,750.0 | 8.07× faster |
| 3D vector squared distance | pre-existing rows | 619.1 | 76.7 | 8.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 380.0 | 8.11× faster |
| indices | 2 × 2 | 1,705.5 | 210.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,475.1 | 180.0 | 8.19× faster |
| cumprod | 3 elements | 961.6 | 117.1 | 8.21× faster |
| amin | 3 elements | 925.5 | 111.5 | 8.30× faster |
| nansum | 1,024 elements, finite/NaN | 4,388.5 | 525.5 | 8.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,420.0 | 170.0 | 8.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.1 | 850.0 | 8.35× faster |
| isposinf | 3 elements | 1,053.0 | 126.0 | 8.36× faster |
| 2D vector squared distance | pre-existing rows | 611.5 | 72.8 | 8.40× faster |
| interp.unordered | 1,024 elements | 44,607.4 | 5,310.5 | 8.40× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,825.0 | 217.0 | 8.41× faster |
| amax | 3 elements | 905.1 | 106.7 | 8.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| squared distance | 3 elements | 630.4 | 73.1 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,950.5 | 800.0 | 8.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.5 | 800.0 | 8.69× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,825.1 | 210.0 | 8.69× faster |
| any | 1,024 elements | 1,399.5 | 161.0 | 8.69× faster |
| mean | 1,024 elements | 1,874.5 | 214.0 | 8.76× faster |
| interp.periodic | 3 elements | 5,636.5 | 642.5 | 8.77× faster |
| sum | 3 elements | 943.2 | 107.3 | 8.79× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,469.0 | 161.5 | 9.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,517.0 | 165.5 | 9.17× faster |
| var | 1,024 elements | 5,654.5 | 616.0 | 9.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 750.0 | 9.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,450.5 | 700.0 | 9.21× faster |
| roll | 1,024 elements | 4,624.5 | 497.0 | 9.30× faster |
| std | 1,024 elements | 6,083.1 | 649.0 | 9.37× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,440.0 | 260.0 | 9.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,450.0 | 260.0 | 9.42× faster |
| linalg.norm | 3 elements | 747.7 | 79.2 | 9.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,240.2 | 1,700.0 | 9.55× faster |
| 2D vector length (norm) | pre-existing rows | 761.8 | 79.6 | 9.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 190.0 | 9.58× faster |
| 3D vector length (norm) | pre-existing rows | 788.7 | 82.1 | 9.61× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 510.0 | 9.63× faster |
| 3D vector distance | pre-existing rows | 1,060.2 | 109.2 | 9.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 180.0 | 9.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.5 | 650.0 | 9.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.5 | 600.0 | 10.00× faster |
| all | 3 elements | 1,144.3 | 113.8 | 10.06× faster |
| clip | 3 elements | 1,441.0 | 143.3 | 10.06× faster |
| distance | 3 elements | 1,042.7 | 103.2 | 10.10× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,410.0 | 236.0 | 10.21× faster |
| Output reuse: mean | 8 × 3, float64 | 2,365.1 | 230.0 | 10.28× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,997.1 | 579.5 | 10.35× faster |
| 2D vector distance | pre-existing rows | 1,125.7 | 106.4 | 10.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,669.2 | 1,855.0 | 10.60× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.1 | 470.0 | 10.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,890.1 | 815.0 | 10.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,080.0 | 190.0 | 10.95× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.5 | 600.0 | 11.00× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,764.0 | 158.0 | 11.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,733.7 | 1,652.5 | 11.34× faster |
| mean | 3 elements | 1,709.5 | 150.5 | 11.36× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,950.5 | 600.0 | 11.58× faster |
| random.randint | 3 elements | 2,705.5 | 232.0 | 11.66× faster |
| determinant | 3 × 3 | 1,473.5 | 124.9 | 11.80× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,720.0 | 145.0 | 11.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.0 | 600.0 | 12.25× faster |
| 2D vector normalization | pre-existing rows | 1,179.1 | 93.9 | 12.56× faster |
| Output reuse: var | 8 × 3, float64 | 5,405.0 | 430.0 | 12.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.1 | 220.0 | 12.59× faster |
| linalg.det | 3 × 3 | 1,478.1 | 116.1 | 12.73× faster |
| normalize | 3 elements | 1,139.2 | 88.7 | 12.84× faster |
| unique: axis=0, return counts | 512 × 2 | 143,116.3 | 10,995.1 | 13.02× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,975.5 | 150.0 | 13.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,296.5 | 11,820.1 | 13.22× faster |
| roll | 3 elements | 4,227.5 | 318.0 | 13.29× faster |
| unique: axis=0, return index | 512 × 2 | 140,791.3 | 10,540.1 | 13.36× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,920.1 | 960.0 | 13.46× faster |
| linspace | 3 elements | 2,454.0 | 182.1 | 13.48× faster |
| Arguments: unique equal nan | 8 elements | 4,900.1 | 360.0 | 13.61× faster |
| unique: return counts | 8 elements | 5,320.1 | 390.0 | 13.64× faster |
| Output reuse: std | 8 × 3, float64 | 5,910.1 | 430.0 | 13.74× faster |
| 3D vector normalization | pre-existing rows | 1,220.3 | 88.4 | 13.80× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.1 | 390.0 | 13.95× faster |
| tile | 3 elements | 2,104.0 | 144.5 | 14.56× faster |
| argwhere | 3 elements | 1,641.4 | 111.7 | 14.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,620.1 | 505.0 | 15.09× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,750.0 | 380.0 | 15.13× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,285.1 | 540.0 | 15.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,215.0 | 590.0 | 15.62× faster |
| nanmax | 3 elements, finite/NaN | 1,681.0 | 106.5 | 15.78× faster |
| Arguments: var correction | 8 × 3, float64 | 5,375.0 | 340.0 | 15.81× faster |
| nanmin | 3 elements, finite/NaN | 1,688.0 | 105.5 | 16.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,630.0 | 350.0 | 16.09× faster |
| Array protocol: contains | 3 int64 elements | 1,058.6 | 64.8 | 16.34× faster |
| Arguments: unique options | 8 elements | 8,885.1 | 535.1 | 16.60× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.1 | 330.0 | 17.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,741.7 | 11,745.1 | 17.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,375.1 | 310.0 | 17.34× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,777.0 | 209.5 | 18.03× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,501.2 | 1,273.0 | 18.46× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,732.0 | 195.0 | 19.14× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,256.5 | 167.0 | 19.50× faster |
| nansum | 3 elements, finite/NaN | 2,264.5 | 108.0 | 20.97× faster |
| unique | 3 elements | 4,800.0 | 210.0 | 22.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,355.2 | 610.0 | 31.73× faster |
| isclose | 3 elements | 8,956.1 | 274.5 | 32.63× faster |
| std | 3 elements | 5,121.0 | 152.0 | 33.69× faster |
| unique: axis=0, return index | 8 × 2 | 16,770.2 | 470.0 | 35.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,890.2 | 640.0 | 35.77× faster |
| unique: axis=0, return counts | 8 × 2 | 18,110.2 | 480.0 | 37.73× faster |
| var | 3 elements | 4,972.0 | 115.0 | 43.23× faster |
| allclose | 3 elements | 10,103.1 | 151.5 | 66.69× faster |
| cross | 3 elements | 11,137.6 | 91.8 | 121.32× faster |
| 3D vector cross product | pre-existing rows | 11,252.6 | 92.0 | 122.31× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,257.7 | 163.5 | 130.02× faster |
| Array protocol: repr | 3 int64 elements | 13,630.1 | 103.6 | 131.56× faster |
| coplanar | 4 points | 13,754.1 | 50.0 | 275.08× faster |
| coplanar | 1,024 points | 717,475.6 | 972.5 | 737.76× faster |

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
