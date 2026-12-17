# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 18:20 MST on **fluffy**

**4310 benchmark measurements** · **2155 NumPy comparisons**

nvarray faster than NumPy: **2107/2155**
Median nvarray vs NumPy: **2.28× faster** · Average nvarray vs NumPy: **3.85× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 12,365.6 | 43,752.9 | 3.54× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,359.1 | 29,972.8 | 2.64× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,884.6 | 30,885.3 | 2.60× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,310.1 | 30,402.3 | 2.47× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 349.0 | 606.5 | 1.74× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,976.0 | 7,657.1 | 1.54× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,133.5 | 7,849.6 | 1.53× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,068.5 | 7,630.6 | 1.51× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 404.5 | 602.5 | 1.49× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 396.0 | 561.5 | 1.42× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 408.0 | 578.5 | 1.42× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,661.1 | 11,701.6 | 1.35× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 326.0 | 424.0 | 1.30× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 336.0 | 424.0 | 1.26× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 331.5 | 416.5 | 1.26× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 329.0 | 406.5 | 1.24× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 331.5 | 405.5 | 1.22× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 352.5 | 425.5 | 1.21× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,315.7 | 25,121.2 | 1.18× slower |
| fmin **NumPy wins** | 1,024 elements | 475.5 | 559.5 | 1.18× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,519.1 | 13,446.1 | 1.17× slower |
| fmin.different **NumPy wins** | 1,024 elements | 454.5 | 527.5 | 1.16× slower |
| fmax **NumPy wins** | 1,024 elements | 480.0 | 556.0 | 1.16× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 16,590.7 | 18,698.7 | 1.13× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,705.1 | 11,901.6 | 1.11× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,674.6 | 9,200.1 | 1.06× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 6,335.6 | 6,717.6 | 1.06× slower |
| argmax **NumPy wins** | 1,024 elements | 1,058.0 | 1,113.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 68.5 | 1.05× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,530.1 | 10,890.1 | 1.03× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 9,750.1 | 10,080.1 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 7,565.1 | 7,790.1 | 1.03× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,687.6 | 5,829.1 | 1.02× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,430.0 | 6,580.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 67.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,972.6 | 6,083.6 | 1.02× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,510.0 | 5,610.1 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 4,960.1 | 5,045.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 68.5 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 4,128.5 | 4,183.0 | 1.01× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 6,335.6 | 6,404.1 | 1.01× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,777.6 | 5,835.6 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,734.6 | 5,782.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.9 | 1.01× slower |
| Array method: tolist **NumPy wins** | 3 elements | 129.6 | 130.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Output reuse: sin | 512 × 3, float64 | 5,850.1 | 5,850.1 | same speed |
| Column-major output: negative | 128 × 256, float64, transposed | 5,784.5 | 5,780.6 | 1.00× faster |
| Output reuse: tan | 512 × 3, float64 | 5,805.1 | 5,800.0 | 1.00× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,680.6 | 8,624.1 | 1.01× faster |
| maximum | 1,024 elements | 461.4 | 457.9 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,301.0 | 13,200.0 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 12,400.0 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,724.1 | 8,625.1 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 16,700.0 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,695.6 | 8,590.1 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 15,300.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 20,500.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,601.0 | 13,400.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.5 | 1.02× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,378.1 | 6,274.6 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 21,700.0 | 1.02× faster |
| sin | 1,024 elements | 3,952.0 | 3,860.2 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 16,800.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,100.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.1 | 7,160.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 11,900.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,900.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 15,600.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 18,900.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,250.5 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.1 | 6,040.1 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,800.0 | 1.03× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,371.6 | 6,195.6 | 1.03× faster |
| Array method: min | 1,024 elements | 463.0 | 449.9 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,378.1 | 6,192.6 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.1 | 5,660.1 | 1.03× faster |
| cos | 1,024 elements | 4,303.1 | 4,176.9 | 1.03× faster |
| minimum | 1,024 elements | 476.1 | 461.9 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 9,200.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,903.1 | 6,673.1 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.1 | 11,210.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,770.2 | 81,808.2 | 1.04× faster |
| sin out | 512 elements | 2,250.0 | 2,170.0 | 1.04× faster |
| log10 | 1,024 elements | 5,280.0 | 5,089.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,750.5 | 11,300.0 | 1.04× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,215.4 | 1,168.7 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 12,300.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| sinh | 1,024 elements | 6,527.1 | 6,247.1 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,694.1 | 8,311.6 | 1.05× faster |
| arctan2 | 1,024 elements | 9,099.3 | 8,692.2 | 1.05× faster |
| log1p | 1,024 elements | 5,029.0 | 4,796.0 | 1.05× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,717.6 | 8,309.1 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 9,100.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 214.1 | 204.0 | 1.05× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.1 | 2,110.0 | 1.06× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,837.6 | 8,360.1 | 1.06× faster |
| expm1 | 1,024 elements | 3,870.5 | 3,659.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,950.0 | 9,400.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| arctan | 1,024 elements | 3,437.0 | 3,237.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,000.0 | 1.06× faster |
| arccos | 1,024 elements | 4,501.4 | 4,225.3 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,784.1 | 68,169.6 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,200.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 730.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.5 | 10,800.0 | 1.08× faster |
| true divide | 1,024 elements | 459.5 | 423.8 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 11,300.0 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 8,900.0 | 1.09× faster |
| Array method: transpose | 1,024 elements | 186.0 | 170.5 | 1.09× faster |
| Array method: max | 1,024 elements | 479.7 | 437.8 | 1.10× faster |
| divide | 1,024 elements | 481.1 | 438.5 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 999.9 | 1.10× faster |
| Array method: tolist | 1,024 elements | 17,062.6 | 15,469.1 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.2 | 87.1 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,700.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,350.1 | 64,056.1 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.5 | 2,600.0 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,891.1 | 6,143.1 | 1.12× faster |
| tan | 1,024 elements | 4,577.0 | 4,069.4 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| logical and | 1,024 elements | 751.1 | 667.1 | 1.13× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,714.0 | 3,285.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.0 | 206.5 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,200.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,200.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,072.0 | 51,175.9 | 1.13× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,896.2 | 16,621.1 | 1.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.0 | 800.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,250.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,500.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,200.0 | 1.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 920.0 | 800.0 | 1.15× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.1 | 4,590.1 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| power | 1,024 elements | 6,814.3 | 5,885.1 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.5 | 8,200.0 | 1.16× faster |
| Output reuse: floor | 512 × 3, float64 | 475.1 | 410.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 405.0 | 1.16× faster |
| pow | 1,024 elements | 6,835.3 | 5,855.0 | 1.17× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: power | 512 × 3, float64 | 10,675.1 | 9,070.1 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.0 | 118.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,800.0 | 1.18× faster |
| Output reuse: square | 512 × 3, float64 | 495.1 | 420.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.5 | 8,100.0 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.1 | 4,430.1 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,300.0 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,100.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 168.7 | 140.8 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,350.0 | 6,120.0 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 289.2 | 240.6 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,882.5 | 4,051.5 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| Array method: transpose | 3 elements | 190.0 | 157.0 | 1.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,000.0 | 1.21× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 97,641.9 | 80,499.2 | 1.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,949.5 | 4,080.5 | 1.21× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,055.2 | 22,295.1 | 1.21× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,300.5 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.5 | 700.0 | 1.21× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,165.6 | 6,707.1 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 410.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| sqrt | 1,024 elements | 604.4 | 488.5 | 1.24× faster |
| random.rand | 1,024 elements | 3,922.0 | 3,167.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,050.5 | 8,900.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,385.9 | 1,115.6 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| log2 | 1,024 elements | 3,681.0 | 2,940.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,000.0 | 1.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,075.2 | 21,540.1 | 1.26× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,155.6 | 11,242.1 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.5 | 2,500.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,894.5 | 3,856.0 | 1.27× faster |
| ptp | 1,024 elements | 1,677.0 | 1,320.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| zeros | 1,024 elements | 210.4 | 164.2 | 1.28× faster |
| sqrt out | 512 elements | 500.0 | 390.0 | 1.28× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,705.0 | 3,667.0 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 699.9 | 1.29× faster |
| log | 1,024 elements | 3,679.5 | 2,840.0 | 1.30× faster |
| right shift | 1,024 elements | 552.0 | 426.0 | 1.30× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 650.0 | 500.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 999.9 | 1.30× faster |
| floor | 1,024 elements | 367.9 | 281.8 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,425.2 | 20,160.2 | 1.31× faster |
| Array method: ravel | 3 elements | 118.9 | 90.6 | 1.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,550.2 | 20,200.2 | 1.31× faster |
| Array method: ravel | 1,024 elements | 113.8 | 86.5 | 1.32× faster |
| unique | 1,024 elements | 8,210.6 | 6,237.4 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,200.0 | 1.32× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 352.0 | 267.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 750.0 | 1.32× faster |
| bincount | 1,024 elements | 1,525.5 | 1,147.5 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.6 | 1,007.1 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,550.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.1 | 1,350.0 | 1.33× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,365.0 | 1,020.0 | 1.34× faster |
| empty | 1,024 elements | 141.6 | 105.4 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,205.2 | 20,205.1 | 1.35× faster |
| isnan | 1,024 elements | 382.0 | 283.0 | 1.35× faster |
| operator.right shift | 1,024 elements | 600.3 | 444.6 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,250.0 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 710.0 | 1.35× faster |
| Column-major output: add | 16 × 8, float64, transposed | 353.0 | 260.5 | 1.36× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 354.0 | 261.0 | 1.36× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 280.0 | 1.36× faster |
| ceil | 1,024 elements | 362.9 | 266.9 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,940.3 | 21,270.2 | 1.36× faster |
| Array method: reshape | 3 elements | 167.5 | 123.1 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,600.1 | 3,375.0 | 1.36× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 330.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,285.1 | 940.0 | 1.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,540.2 | 20,140.2 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,075.2 | 21,260.1 | 1.37× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,047.5 | 1,496.5 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,800.0 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,300.5 | 1.37× faster |
| hypot | 1,024 elements | 4,446.5 | 3,245.7 | 1.37× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,450.1 | 5,435.1 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| integer negative | 1,024 elements, int64 | 363.1 | 263.3 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,236.0 | 1,619.0 | 1.38× faster |
| trunc | 1,024 elements | 417.5 | 301.5 | 1.38× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 453,879.5 | 326,631.4 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,300.0 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| square | 1,024 elements | 411.5 | 294.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 300.0 | 1.40× faster |
| count nonzero | 1,024 elements | 507.5 | 362.5 | 1.40× faster |
| isfinite | 1,024 elements | 379.5 | 270.5 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,950.5 | 8,500.0 | 1.41× faster |
| logical xor | 1,024 elements | 856.8 | 608.7 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,825.2 | 9,820.1 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,875.1 | 9,825.1 | 1.41× faster |
| Column-major output: less | 16 × 8, float64, transposed | 343.0 | 242.5 | 1.41× faster |
| exp | 1,024 elements | 3,234.5 | 2,286.5 | 1.41× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 410.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,100.1 | 9,960.1 | 1.42× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 373,055.3 | 263,353.3 | 1.42× faster |
| divmod | 1,024 elements | 5,201.6 | 3,667.1 | 1.42× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 475.0 | 333.5 | 1.42× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,190.5 | 3,643.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,300.0 | 1.43× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 265.0 | 1.43× faster |
| isinf | 1,024 elements | 388.0 | 270.5 | 1.43× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 346.5 | 241.5 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 8,000.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 8,000.0 | 1.44× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 347.5 | 241.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.1 | 540.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,180.8 | 816.8 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.5 | 1,900.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| absolute | 1,024 elements | 396.0 | 272.9 | 1.45× faster |
| random.seed | seed value | 1,382.0 | 951.5 | 1.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 550.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,400.0 | 1.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 760.0 | 1.46× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 540.0 | 1.46× faster |
| subtract | 1,024 elements | 429.4 | 292.9 | 1.47× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 352.5 | 240.0 | 1.47× faster |
| integer remainder | 1,024 elements, int64 | 1,631.8 | 1,110.8 | 1.47× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,409.6 | 5,034.5 | 1.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,820.0 | 1.47× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.0 | 540.0 | 1.48× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 360.0 | 243.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| Column-major output: add | 16 × 8, int64, transposed | 361.0 | 243.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,224.9 | 824.4 | 1.49× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 855.0 | 574.5 | 1.49× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 360.0 | 241.5 | 1.49× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 365.0 | 244.5 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 3,910.0 | 1.49× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,011.1 | 5,359.5 | 1.49× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,982.0 | 3,323.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 386.5 | 257.5 | 1.50× faster |
| nvarray | 3 elements | 135.1 | 90.0 | 1.50× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 361.0 | 240.0 | 1.50× faster |
| abs | 1,024 elements | 393.0 | 260.7 | 1.51× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,280.1 | 3,490.1 | 1.51× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 485,012.2 | 320,484.7 | 1.51× faster |
| operator.divmod | 1,024 elements | 1,906.1 | 1,258.3 | 1.51× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 660.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 396.5 | 261.5 | 1.52× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 337,196.5 | 222,293.0 | 1.52× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 832.5 | 548.5 | 1.52× faster |
| float64 | scalar 1,024 | 123.0 | 81.0 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,901.2 | 1,907.8 | 1.52× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,661.5 | 1,091.0 | 1.52× faster |
| sign | 1,024 elements | 696.8 | 457.4 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| empty | 3 elements | 130.0 | 85.2 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,155.0 | 4,030.1 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| nvarray | 1,024 elements | 208.7 | 136.1 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,709.7 | 1,111.4 | 1.54× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| rint | 1,024 elements | 440.0 | 286.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| integer operator.negative | 1,024 elements, int64 | 395.7 | 256.3 | 1.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 730.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,614.6 | 3,608.5 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.7 | 142.5 | 1.56× faster |
| iterable | 1,024 elements | 111.0 | 71.0 | 1.56× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 8,100.0 | 1.57× faster |
| Output reuse: fmin | 512 × 3, float64 | 910.0 | 580.1 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,725.8 | 1,100.0 | 1.57× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| Output reuse: fmax | 512 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,040.0 | 3,210.5 | 1.57× faster |
| add | 1,024 elements | 442.6 | 281.7 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,500.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| mod | 1,024 elements | 4,901.6 | 3,110.9 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 7,800.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 7,800.0 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.1 | 1,020.0 | 1.58× faster |
| iterable | 3 elements | 110.5 | 70.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 8,100.0 | 1.58× faster |
| invert | 1,024 elements | 436.8 | 276.4 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,200.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 401.0 | 253.5 | 1.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 790.0 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 479.7 | 303.1 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.5 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,670.1 | 9,891.6 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,500.5 | 1.58× faster |
| multiply | 1,024 elements | 441.7 | 278.5 | 1.59× faster |
| array | 3 elements | 217.3 | 137.0 | 1.59× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 580.0 | 1.59× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,416.1 | 7,191.6 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.5 | 1.59× faster |
| integer add | 1,024 elements, int64 | 462.4 | 290.7 | 1.59× faster |
| logical not | 1,024 elements | 707.6 | 444.7 | 1.59× faster |
| negative | 1,024 elements | 415.5 | 261.1 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 399.7 | 250.8 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,600.0 | 1.59× faster |
| equal | 1,024 elements | 402.7 | 252.6 | 1.59× faster |
| less equal | 1,024 elements | 407.5 | 255.4 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,024.6 | 3,775.0 | 1.60× faster |
| less | 1,024 elements | 404.8 | 253.5 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 7,200.0 | 1.60× faster |
| radians | 3 elements | 214.0 | 133.9 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 401.2 | 251.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: subtract | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,385.0 | 1,485.1 | 1.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,860.1 | 2,400.0 | 1.61× faster |
| zeros | 3 elements | 134.3 | 83.5 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,510.0 | 4,660.1 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,200.0 | 1.61× faster |
| greater equal | 1,024 elements | 409.5 | 253.5 | 1.62× faster |
| Array method: flatten | 1,024 elements | 320.7 | 198.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,350.5 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 485.1 | 300.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| integer divmod | 1,024 elements, int64 | 2,014.8 | 1,244.1 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Array method: all | 1,024 elements | 782.1 | 480.5 | 1.63× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,270.0 | 780.0 | 1.63× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 2,300.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| integer equal | 1,024 elements, int64 | 411.8 | 252.3 | 1.63× faster |
| integer operator.less equal | 1,024 elements, int64 | 425.0 | 260.3 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 7,100.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.5 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,300.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| around.decimals | 1,024 elements | 2,248.5 | 1,372.0 | 1.64× faster |
| greater | 1,024 elements | 409.9 | 249.8 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| Array method: astype | 1,024 elements | 482.8 | 293.8 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,800.0 | 1.65× faster |
| Array method: copy | 1,024 elements | 310.6 | 188.5 | 1.65× faster |
| left shift | 1,024 elements | 503.1 | 305.2 | 1.65× faster |
| round.decimals | 1,024 elements | 2,258.5 | 1,369.5 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 416.6 | 252.5 | 1.65× faster |
| floor divide | 1,024 elements | 4,887.4 | 2,961.7 | 1.65× faster |
| random.uniform | 1,024 elements | 4,855.0 | 2,940.5 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: add | 512 × 3, float64 | 685.0 | 410.0 | 1.67× faster |
| add | 3 elements | 254.5 | 152.3 | 1.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,850.0 | 3,500.0 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,604.7 | 1,556.7 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 415.3 | 248.2 | 1.67× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,643.1 | 6,957.6 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 795.0 | 475.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,750.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,150.0 | 1.67× faster |
| Output reuse: sqrt | 8 × 3, float64 | 285.0 | 170.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| subtract | 3 elements | 242.4 | 144.4 | 1.68× faster |
| power | 3 elements | 272.0 | 161.8 | 1.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,465.1 | 4,440.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,180.0 | 700.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.5 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,080.0 | 1,820.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 420.0 | 247.9 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,050.0 | 1,800.0 | 1.69× faster |
| deg2rad | 3 elements | 224.7 | 132.4 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| pow | 3 elements | 261.6 | 153.6 | 1.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,333.2 | 13,110.1 | 1.70× faster |
| bitwise not | 1,024 elements | 449.5 | 263.8 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 501.1 | 294.0 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 444.1 | 260.5 | 1.70× faster |
| remainder | 1,024 elements | 5,175.8 | 3,026.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,150.0 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| integer multiply | 1,024 elements, int64 | 621.9 | 360.7 | 1.72× faster |
| integer operator.add | 1,024 elements, int64 | 493.1 | 285.8 | 1.73× faster |
| fromiter | 3 elements | 428.0 | 248.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 486.6 | 281.4 | 1.73× faster |
| integer abs | 1,024 elements, int64 | 450.6 | 260.3 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.1 | 340.0 | 1.74× faster |
| bitwise and | 1,024 elements | 492.2 | 283.4 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| operator.left shift | 1,024 elements | 528.5 | 304.2 | 1.74× faster |
| Array method: flatten | 3 elements | 174.9 | 100.6 | 1.74× faster |
| trunc | 3 elements | 244.5 | 140.5 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,150.5 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.5 | 285.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 734.5 | 419.0 | 1.75× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,513.0 | 2,002.0 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 423.6 | 241.1 | 1.76× faster |
| fabs | 3 elements | 242.0 | 137.5 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,184.2 | 2,371.4 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| fmin | 3 elements | 266.5 | 151.0 | 1.76× faster |
| operator.xor | 1,024 elements | 491.2 | 278.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| take | 1,024 elements | 1,477.0 | 834.0 | 1.77× faster |
| vecdot | 1,024 elements | 859.5 | 485.0 | 1.77× faster |
| integer operator.greater | 1,024 elements, int64 | 439.5 | 247.9 | 1.77× faster |
| integer operator.absolute | 1,024 elements, int64 | 473.8 | 267.2 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| bitwise or | 1,024 elements | 526.5 | 295.8 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 325.0 | 1.78× faster |
| multiply | 3 elements | 257.6 | 144.3 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 2,900.0 | 1.79× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,639.2 | 13,724.1 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,950.0 | 2,200.0 | 1.80× faster |
| not equal | 1,024 elements | 447.9 | 249.2 | 1.80× faster |
| integer minimum | 1,024 elements, int64 | 428.2 | 238.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| integer not equal | 1,024 elements, int64 | 457.7 | 254.0 | 1.80× faster |
| bitwise invert | 1,024 elements | 472.3 | 262.0 | 1.80× faster |
| remainder | 3 elements | 258.1 | 143.1 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 210.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Array method: copy | 3 elements | 173.1 | 95.4 | 1.81× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 504.6 | 278.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| integer operator.invert | 1,024 elements, int64 | 479.1 | 263.4 | 1.82× faster |
| Output reuse: vecdot | 8 × 3, float64 | 565.1 | 310.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| sinh | 3 elements | 248.0 | 136.0 | 1.82× faster |
| square | 3 elements | 241.0 | 132.0 | 1.83× faster |
| Output reuse: power | 8 × 3, float64 | 585.0 | 320.0 | 1.83× faster |
| logical or | 1,024 elements | 747.2 | 408.5 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| mod | 3 elements | 265.4 | 145.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| degrees | 3 elements | 220.1 | 120.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,050.0 | 7,100.0 | 1.84× faster |
| arcsinh | 3 elements | 255.5 | 139.0 | 1.84× faster |
| integer operator.multiply | 1,024 elements, int64 | 661.7 | 359.9 | 1.84× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 310.0 | 1.84× faster |
| isfinite | 3 elements | 240.0 | 130.5 | 1.84× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| concatenate | 1,024 elements | 725.5 | 393.5 | 1.84× faster |
| Output reuse: floor | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.5 | 3,900.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| empty like | 3 elements | 207.0 | 111.5 | 1.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 461.1 | 248.3 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 210.0 | 1.86× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,098.1 | 4,354.0 | 1.86× faster |
| signbit | 1,024 elements | 366.5 | 197.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,100.0 | 1.86× faster |
| rad2deg | 3 elements | 215.9 | 115.7 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 6,000.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 98.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,950.0 | 5,850.5 | 1.87× faster |
| where(condition): 1d | 8 elements | 300.0 | 160.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.5 | 1,600.0 | 1.88× faster |
| ndim | 3 elements | 160.5 | 85.5 | 1.88× faster |
| frombuffer.writable | 3 elements | 185.0 | 98.5 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 267.7 | 142.4 | 1.88× faster |
| divide | 3 elements | 236.9 | 126.0 | 1.88× faster |
| isnan | 3 elements | 245.5 | 130.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| signbit | 3 elements | 240.0 | 127.5 | 1.88× faster |
| concatenate | 3 elements | 396.5 | 210.5 | 1.88× faster |
| true divide | 3 elements | 248.0 | 131.6 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| isinf | 3 elements | 245.0 | 130.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.6 | 140.9 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.1 | 141.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,650.5 | 6,701.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,060.0 | 1,090.0 | 1.89× faster |
| ndim | 1,024 elements | 160.0 | 84.5 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 6,700.0 | 1.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.5 | 6,850.5 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,950.5 | 1.90× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.1 | 990.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| arcsin | 3 elements | 243.5 | 128.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Array protocol: pickle | 3 int64 elements | 3,903.1 | 2,043.3 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 335.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,600.0 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,300.0 | 1.92× faster |
| expm1 | 3 elements | 243.5 | 126.5 | 1.92× faster |
| log1p | 3 elements | 246.0 | 127.5 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,100.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,205.7 | 622.8 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 279.0 | 143.7 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,209.4 | 622.3 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,809.6 | 6,583.6 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 2,800.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.1 | 210.0 | 1.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 1,320.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,488.9 | 760.4 | 1.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,050.5 | 3,600.0 | 1.96× faster |
| arctan | 3 elements | 242.0 | 123.5 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 3,100.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,600.0 | 1.97× faster |
| Output reuse: negative | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| log | 3 elements | 244.5 | 124.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 247.5 | 125.5 | 1.97× faster |
| integer add | 3 elements, int64 | 254.7 | 128.9 | 1.98× faster |
| logical xor | 3 elements | 243.4 | 123.1 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 450.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,000.0 | 1.98× faster |
| log10 | 3 elements | 260.5 | 131.0 | 1.99× faster |
| 3D vector addition | pre-existing rows | 279.4 | 139.9 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.5 | 500.0 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,236.5 | 617.0 | 2.00× faster |
| Array method: astype | 3 elements | 220.5 | 110.0 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,277.0 | 1,630.0 | 2.01× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,307.0 | 1,146.5 | 2.01× faster |
| log2 | 3 elements | 244.5 | 121.5 | 2.01× faster |
| 2D vector addition | pre-existing rows | 279.9 | 138.8 | 2.02× faster |
| exp | 3 elements | 243.0 | 120.5 | 2.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,340.2 | 15,030.1 | 2.02× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 510.0 | 2.02× faster |
| unique: return counts | 512 elements | 7,515.1 | 3,720.0 | 2.02× faster |
| fmin.different | 3 elements | 240.0 | 118.5 | 2.03× faster |
| floor divide | 3 elements | 259.8 | 128.1 | 2.03× faster |
| Output reuse: isnan | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| integer true divide | 1,024 elements, int64 | 1,268.0 | 622.0 | 2.04× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,155.2 | 14,300.2 | 2.04× faster |
| column stack | 1,024 elements | 1,711.0 | 839.0 | 2.04× faster |
| integer subtract | 3 elements, int64 | 247.8 | 121.5 | 2.04× faster |
| copy | 1,024 elements | 474.0 | 232.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,650.5 | 5,700.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 256.3 | 125.3 | 2.05× faster |
| left shift | 3 elements | 243.2 | 118.8 | 2.05× faster |
| arctan2 | 3 elements | 259.5 | 126.7 | 2.05× faster |
| where | 1,024 elements | 1,072.2 | 522.8 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,600.0 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 382.0 | 186.0 | 2.05× faster |
| copy | 3 elements | 300.0 | 146.0 | 2.05× faster |
| operator.divmod | 3 elements | 600.5 | 291.9 | 2.06× faster |
| integer divmod | 3 elements, int64 | 574.2 | 278.7 | 2.06× faster |
| integer pow | 1,024 elements, int64 | 1,572.2 | 761.4 | 2.06× faster |
| logical or | 3 elements | 260.0 | 125.8 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,215.0 | 1,070.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,945.1 | 3,350.0 | 2.07× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 678.0 | 327.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,583.2 | 761.1 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| fmax | 3 elements | 316.5 | 151.5 | 2.09× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 474.5 | 227.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| empty like | 1,024 elements | 235.5 | 112.5 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 240.6 | 114.6 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 250.0 | 2.10× faster |
| normalize | 1,024 elements | 1,889.8 | 896.0 | 2.11× faster |
| isscalar | 1,024 elements | 537.5 | 254.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 330.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,117.0 | 995.0 | 2.13× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.0 | 185.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,590.3 | 14,300.1 | 2.14× faster |
| bitwise not | 3 elements | 216.7 | 101.2 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,350.0 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| isscalar | 3 elements | 528.5 | 245.5 | 2.15× faster |
| ceil | 3 elements | 217.8 | 101.1 | 2.15× faster |
| bitwise or | 3 elements | 245.4 | 113.9 | 2.15× faster |
| integer less equal | 3 elements, int64 | 241.7 | 112.1 | 2.16× faster |
| logical and | 3 elements | 246.6 | 114.2 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.5 | 7,400.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,500.0 | 2.16× faster |
| size | 3 elements | 196.0 | 90.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,550.0 | 2,100.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| integer not equal | 3 elements, int64 | 242.5 | 111.8 | 2.17× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 407.0 | 187.5 | 2.17× faster |
| floor | 3 elements | 226.9 | 104.5 | 2.17× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 405.0 | 186.5 | 2.17× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 556.5 | 256.0 | 2.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 7,400.0 | 2.18× faster |
| size | 1,024 elements | 198.0 | 91.0 | 2.18× faster |
| integer pow | 3 elements, int64 | 240.5 | 110.3 | 2.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| integer power | 3 elements, int64 | 253.2 | 116.0 | 2.18× faster |
| less equal | 3 elements | 249.6 | 114.2 | 2.19× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,140.2 | 14,240.2 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 670.0 | 2.19× faster |
| integer operator.add | 3 elements, int64 | 273.0 | 124.4 | 2.19× faster |
| integer less | 3 elements, int64 | 241.4 | 110.0 | 2.19× faster |
| bitwise xor | 3 elements | 252.1 | 114.8 | 2.20× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 414.0 | 188.5 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer equal | 3 elements, int64 | 242.1 | 109.6 | 2.21× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 993.0 | 449.5 | 2.21× faster |
| greater | 3 elements | 253.1 | 114.5 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 262.0 | 118.3 | 2.21× faster |
| integer remainder | 3 elements, int64 | 248.8 | 112.3 | 2.22× faster |
| tan | 3 elements | 229.7 | 103.6 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,650.5 | 5,700.0 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 256.9 | 115.7 | 2.22× faster |
| integer greater | 3 elements, int64 | 254.1 | 114.4 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,200.0 | 2.22× faster |
| sin | 3 elements | 220.2 | 99.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 7,100.0 | 2.23× faster |
| bincount | 3 elements | 268.5 | 120.5 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.1 | 169.2 | 2.23× faster |
| right shift | 3 elements | 253.9 | 113.9 | 2.23× faster |
| cos | 3 elements | 220.3 | 98.6 | 2.23× faster |
| less | 3 elements | 250.2 | 111.9 | 2.24× faster |
| greater equal | 3 elements | 250.0 | 111.8 | 2.24× faster |
| minimum | 3 elements | 247.3 | 110.5 | 2.24× faster |
| 2D vector component-wise division | pre-existing rows | 265.6 | 118.6 | 2.24× faster |
| rint | 3 elements | 252.0 | 112.5 | 2.24× faster |
| integer mod | 3 elements, int64 | 239.8 | 106.9 | 2.24× faster |
| invert | 3 elements | 227.2 | 101.2 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,700.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| atleast 1d | 3 elements | 202.5 | 90.0 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 282.9 | 125.7 | 2.25× faster |
| bitwise and | 3 elements | 259.1 | 115.1 | 2.25× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 395.5 | 175.5 | 2.25× faster |
| bitwise invert | 3 elements | 217.1 | 96.3 | 2.25× faster |
| hypot | 3 elements | 246.8 | 109.4 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 381.5 | 168.5 | 2.26× faster |
| logical not | 3 elements | 234.5 | 103.4 | 2.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.0 | 930.0 | 2.27× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 185.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| integer negative | 3 elements, int64 | 219.4 | 96.3 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 215.0 | 2.28× faster |
| arccos | 3 elements | 232.7 | 102.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 205.5 | 90.0 | 2.28× faster |
| integer abs | 3 elements, int64 | 227.2 | 99.5 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.1 | 665.0 | 2.29× faster |
| sqrt | 3 elements | 211.1 | 92.1 | 2.29× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| integer absolute | 3 elements, int64 | 217.2 | 94.7 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,400.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,350.0 | 2.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,890.0 | 820.0 | 2.30× faster |
| integer operator.subtract | 3 elements, int64 | 275.3 | 119.3 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.5 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| not equal | 3 elements | 257.7 | 111.3 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| maximum | 3 elements | 244.0 | 105.3 | 2.32× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| sign | 3 elements | 223.3 | 95.7 | 2.33× faster |
| equal | 3 elements | 260.2 | 111.5 | 2.33× faster |
| operator.floordiv | 3 elements | 265.2 | 113.2 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 225.8 | 96.3 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.5 | 1,300.0 | 2.35× faster |
| vstack | 1,024 elements | 1,641.5 | 699.5 | 2.35× faster |
| atleast 2d | 1,024 elements | 379.0 | 161.5 | 2.35× faster |
| column stack | 3 elements | 1,137.5 | 484.0 | 2.35× faster |
| integer maximum | 3 elements, int64 | 240.1 | 102.1 | 2.35× faster |
| copysign | 3 elements | 262.5 | 111.5 | 2.35× faster |
| integer minimum | 3 elements, int64 | 241.0 | 102.2 | 2.36× faster |
| copysign | 1,024 elements | 745.0 | 314.0 | 2.37× faster |
| searchsorted | 1,024 elements | 9,277.1 | 3,902.5 | 2.38× faster |
| negative | 3 elements | 216.8 | 91.1 | 2.38× faster |
| integer positive | 3 elements, int64 | 216.9 | 91.1 | 2.38× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 545.5 | 229.0 | 2.38× faster |
| integer operator.power | 3 elements, int64 | 276.6 | 115.9 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| reshape | 1,024 elements | 509.5 | 213.0 | 2.39× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,002.5 | 419.0 | 2.39× faster |
| integer operator.remainder | 3 elements, int64 | 270.5 | 113.0 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| frombuffer | 3 elements | 218.5 | 91.0 | 2.40× faster |
| atleast 2d | 3 elements | 390.5 | 162.5 | 2.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,180.0 | 490.0 | 2.41× faster |
| argmin | 1,024 elements | 1,081.0 | 448.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,480.1 | 2.41× faster |
| result type | 1,024 elements | 164.5 | 68.2 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,725.6 | 3,196.0 | 2.42× faster |
| result type | 3 elements | 165.4 | 68.4 | 2.42× faster |
| operator.right shift | 3 elements | 275.7 | 114.0 | 2.42× faster |
| integer operator.less | 3 elements, int64 | 262.4 | 108.5 | 2.42× faster |
| integer operator.less equal | 3 elements, int64 | 275.6 | 113.9 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 262.1 | 108.3 | 2.42× faster |
| positive | 3 elements | 217.2 | 89.5 | 2.43× faster |
| Array method: prod | 3 elements | 443.0 | 182.5 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 223.9 | 92.2 | 2.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,045.0 | 430.0 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 266.9 | 109.6 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.8 | 111.2 | 2.44× faster |
| integer positive | 1,024 elements, int64 | 442.1 | 181.3 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,150.0 | 1,700.0 | 2.44× faster |
| frombuffer | 1,024 elements | 221.0 | 90.5 | 2.44× faster |
| unravel index | 3 elements | 542.5 | 222.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 753.0 | 307.5 | 2.45× faster |
| integer operator.greater equal | 3 elements, int64 | 264.1 | 107.7 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.5 | 1,100.0 | 2.45× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,860.1 | 3,200.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| abs | 3 elements | 227.7 | 92.5 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,540.0 | 1,030.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,270.1 | 920.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.5 | 2.47× faster |
| integer operator.negative | 3 elements, int64 | 236.1 | 95.6 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,200.0 | 2.48× faster |
| operator.left shift | 3 elements | 276.0 | 111.4 | 2.48× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.4 | 111.8 | 2.48× faster |
| integer operator.greater | 3 elements, int64 | 277.5 | 111.7 | 2.48× faster |
| amin | 1,024 elements | 1,046.0 | 418.6 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| absolute | 3 elements | 230.0 | 92.0 | 2.50× faster |
| nanmax | 1,024 elements, finite/NaN | 2,230.0 | 888.0 | 2.51× faster |
| arange | 3 elements | 269.3 | 106.8 | 2.52× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 780.5 | 309.5 | 2.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,000.0 | 2.52× faster |
| operator.xor | 3 elements | 280.2 | 110.9 | 2.53× faster |
| bool | scalar 3 | 182.0 | 72.0 | 2.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 680.0 | 2.53× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 450.0 | 2.53× faster |
| Array method: max | 3 elements | 361.5 | 142.5 | 2.54× faster |
| vstack | 3 elements | 1,232.0 | 485.5 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 4,125.0 | 1,625.0 | 2.54× faster |
| diag | 32 elements | 992.0 | 390.5 | 2.54× faster |
| amax | 1,024 elements | 1,029.2 | 404.9 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| full | 1,024 elements | 715.5 | 279.5 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 478.3 | 186.8 | 2.56× faster |
| unravel index | 1,024 elements | 1,941.5 | 758.0 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 160.0 | 2.56× faster |
| bool | scalar 1,024 | 182.5 | 71.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| Array method: min | 3 elements | 363.7 | 141.3 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.5 | 3,900.0 | 2.58× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 6,915.0 | 2,670.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.5 | 1,100.0 | 2.59× faster |
| interp.periodic | 1,024 elements | 25,293.2 | 9,736.1 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 999.9 | 2.60× faster |
| shape | 1,024 elements | 183.0 | 70.0 | 2.61× faster |
| array equiv | 1,024 elements | 1,315.5 | 501.0 | 2.63× faster |
| around.decimals | 3 elements | 1,600.0 | 607.0 | 2.64× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 470.0 | 2.64× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 610.0 | 2.64× faster |
| eye | 32 × 32 | 1,015.5 | 384.5 | 2.64× faster |
| diagonal | 1 × 3 | 500.5 | 189.5 | 2.64× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,580.4 | 39,131.3 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,300.0 | 2.65× faster |
| shape | 3 elements | 182.0 | 68.5 | 2.66× faster |
| round.decimals | 3 elements | 1,605.5 | 603.5 | 2.66× faster |
| reshape | 3 elements | 520.0 | 194.5 | 2.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 280.0 | 2.68× faster |
| diagonal | 32 × 32 | 506.5 | 189.0 | 2.68× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 570.1 | 2.68× faster |
| Array method: any | 3 elements | 722.5 | 269.0 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 245.3 | 91.3 | 2.69× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 305.0 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,080.2 | 6,350.0 | 2.69× faster |
| integer operator.invert | 3 elements, int64 | 247.1 | 91.8 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,050.0 | 760.0 | 2.70× faster |
| diag | 3 elements | 775.5 | 287.5 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,350.5 | 500.0 | 2.70× faster |
| transpose | 1 × 3 | 312.0 | 115.5 | 2.70× faster |
| array equal | 1,024 elements | 1,094.5 | 405.0 | 2.70× faster |
| transpose | 16 × 64 | 313.5 | 116.0 | 2.70× faster |
| 2D vector unary plus | pre-existing rows | 247.5 | 91.4 | 2.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.1 | 450.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| Output reuse: not equal | 8 × 3, float64 | 435.0 | 160.1 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| integer operator.positive | 3 elements, int64 | 240.2 | 88.1 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 165.0 | 2.73× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,508.5 | 20,703.2 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.5 | 1,300.0 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 660.0 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 835.0 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 106.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,650.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,050.0 | 2.76× faster |
| eye | 2 × 2 | 754.5 | 273.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,980.0 | 1,800.1 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,963.0 | 1,790.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,050.0 | 4,700.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D vector negation | pre-existing rows | 240.3 | 86.2 | 2.79× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 850.0 | 2.79× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,820.1 | 1,370.0 | 2.79× faster |
| nanmin | 1,024 elements, finite/NaN | 2,026.0 | 726.0 | 2.79× faster |
| count nonzero | 3 elements | 225.0 | 80.5 | 2.80× faster |
| outer | 1,024 elements | 6,443.1 | 2,303.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,305.0 | 820.0 | 2.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 799.9 | 2.81× faster |
| flip | 3 elements | 377.0 | 134.0 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 700.0 | 2.81× faster |
| integer operator.absolute | 3 elements, int64 | 254.7 | 90.5 | 2.81× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,185.0 | 420.0 | 2.82× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,865.0 | 660.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 247.1 | 87.2 | 2.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 980.0 | 2.84× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,200.0 | 1,480.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 4,650.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.5 | 1,000.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| clip | 1,024 elements | 1,642.2 | 573.1 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| array equiv | 3 elements | 1,059.5 | 368.0 | 2.88× faster |
| full like | 1,024 elements | 868.0 | 301.0 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,190.0 | 410.0 | 2.90× faster |
| trace | 32 × 32 | 768.0 | 264.5 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 4,400.0 | 2.91× faster |
| flip | 1,024 elements | 381.0 | 130.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,930.0 | 660.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| random.randint | 1,024 elements | 8,835.1 | 3,016.0 | 2.93× faster |
| squared distance | 1,024 elements | 1,268.6 | 432.5 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 750.0 | 2.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,000.0 | 2.95× faster |
| all | 1,024 elements | 1,316.8 | 446.1 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 2,400.0 | 2.96× faster |
| Output reuse: std | 512 × 3, float64 | 15,245.1 | 5,115.1 | 2.98× faster |
| nonzero | 3 elements | 459.0 | 153.5 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 470.0 | 3.00× faster |
| ones | 1,024 elements | 822.0 | 272.7 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,200.0 | 3.02× faster |
| int64 | scalar 3 | 213.5 | 70.5 | 3.03× faster |
| intp | scalar 1,024 | 214.0 | 70.5 | 3.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 780.0 | 3.04× faster |
| divmod | 3 elements | 565.2 | 185.9 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| intp | scalar 3 | 214.5 | 70.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| squeeze | 1 × 3 | 244.5 | 80.0 | 3.06× faster |
| int64 | scalar 1,024 | 216.5 | 70.5 | 3.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 690.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| trace | 1 × 3 | 745.5 | 241.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 745.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.6 | 4,900.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| Array protocol: repr | 1,024 int64 elements | 17,704.1 | 5,689.1 | 3.11× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,691.5 | 543.5 | 3.11× faster |
| frombuffer.offset | 3 elements | 408.0 | 131.0 | 3.11× faster |
| stack | 1,024 elements | 1,873.8 | 601.5 | 3.12× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| fliplr | 3 elements | 306.0 | 98.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Output reuse: argmax | 8 × 3, float64 | 785.0 | 250.0 | 3.14× faster |
| broadcast arrays | 3 elements | 917.0 | 292.0 | 3.14× faster |
| Array method: sum | 1,024 elements | 527.5 | 167.9 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,050.0 | 3.14× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 470.0 | 3.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.5 | 650.0 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 1,705.0 | 540.0 | 3.16× faster |
| Array method: prod | 1,024 elements | 1,680.5 | 532.0 | 3.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 610.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,100.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.5 | 2,400.0 | 3.17× faster |
| array equal | 3 elements | 846.0 | 266.5 | 3.17× faster |
| diff | 1,024 elements | 1,671.0 | 526.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 415.0 | 130.5 | 3.18× faster |
| Arguments: std correction | 512 × 3, float64 | 15,025.1 | 4,700.1 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,050.1 | 4,705.1 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 450.0 | 3.20× faster |
| arange | 1,024 elements | 624.5 | 195.1 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.5 | 2,400.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| Arguments: interp period | 512 elements | 10,205.1 | 3,170.0 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| fliplr | 1,024 elements | 282.0 | 87.5 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 650.5 | 3.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,565.1 | 4,790.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,400.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.5 | 2,000.0 | 3.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 815.0 | 250.0 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.5 | 2,100.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,135.1 | 650.0 | 3.28× faster |
| around | 1,024 elements | 926.5 | 282.0 | 3.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,800.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 999.9 | 3.30× faster |
| Array method: any | 1,024 elements | 887.0 | 268.5 | 3.30× faster |
| Array protocol: iter | 3 int64 elements | 450.9 | 136.4 | 3.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 650.0 | 3.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| cumprod | 1,024 elements | 4,551.1 | 1,372.8 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| ravel multi index | 3 elements | 666.0 | 200.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 926.0 | 278.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.5 | 4,800.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 599.9 | 3.33× faster |
| positive | 1,024 elements | 607.1 | 181.6 | 3.34× faster |
| sort | 3 elements, non-monotonic | 679.0 | 203.0 | 3.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 720.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,300.0 | 3.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| matmul | 1,024 elements | 944.1 | 277.4 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,850.0 | 2,000.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,850.5 | 2,000.0 | 3.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,050.0 | 3.43× faster |
| Array method: sum | 3 elements | 358.4 | 104.4 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 285.0 | 3.44× faster |
| round | 1,024 elements | 896.5 | 260.6 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.2 | 147.3 | 3.45× faster |
| moveaxis | 1 × 3 | 2,021.5 | 585.5 | 3.45× faster |
| ix  | 1,024 elements | 1,660.0 | 480.4 | 3.46× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,820.0 | 524.5 | 3.47× faster |
| moveaxis | 16 × 64 | 2,035.0 | 586.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| flatnonzero | 3 elements | 753.0 | 216.5 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,020.1 | 580.0 | 3.48× faster |
| random.rand | 3 elements | 446.0 | 128.0 | 3.48× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,138.0 | 611.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 620.0 | 3.52× faster |
| matmul | 3 elements | 463.8 | 131.9 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.1 | 640.0 | 3.53× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 43,766.9 | 12,381.1 | 3.53× faster |
| Output reuse: mean | 512 × 3, float64 | 6,365.1 | 1,800.0 | 3.54× faster |
| identity | 32 × 32 | 1,375.5 | 388.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.1 | 605.0 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 510.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| diff | 3 elements | 1,408.0 | 395.5 | 3.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 500.0 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 516.1 | 143.7 | 3.59× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 470.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| linspace: dtype=int64 | 512 samples | 4,040.0 | 1,120.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| ix  | 3 elements | 1,645.9 | 454.5 | 3.62× faster |
| ones like | 1,024 elements | 1,027.0 | 283.5 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 776.0 | 212.5 | 3.65× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,790.0 | 490.0 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.7 | 138.1 | 3.65× faster |
| stack | 3 elements | 1,328.3 | 363.0 | 3.66× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,025.0 | 280.0 | 3.66× faster |
| meshgrid | two 32-element vectors | 8,235.1 | 2,249.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| vecdot | 3 elements | 404.5 | 110.0 | 3.68× faster |
| nonzero | 1,024 elements | 2,346.5 | 634.5 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 855.0 | 230.0 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,045.0 | 280.0 | 3.73× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 160.0 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,665.0 | 1,510.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 518.7 | 138.2 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.7 | 144.9 | 3.76× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,030.0 | 1,335.0 | 3.77× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,015.1 | 1,330.1 | 3.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,150.0 | 1,100.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.5 | 3.78× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 1,940.0 | 3.78× faster |
| fromiter | 1,024 elements | 13,611.1 | 3,601.0 | 3.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 527.0 | 139.3 | 3.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.9 | 136.1 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,661.5 | 1,231.0 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.4 | 137.6 | 3.79× faster |
| distance | 1,024 elements | 1,739.9 | 458.7 | 3.79× faster |
| broadcast shapes | 3 elements | 882.5 | 232.5 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 750.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.5 | 500.0 | 3.80× faster |
| dot | 1,024 elements | 794.5 | 209.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,850.0 | 1,800.0 | 3.81× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,860.0 | 750.0 | 3.81× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 270.0 | 3.81× faster |
| identity | 2 × 2 | 1,137.0 | 298.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 230.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| hstack | 1,024 elements | 1,384.6 | 361.1 | 3.83× faster |
| linspace: retstep=True | 512 samples | 3,070.1 | 800.0 | 3.84× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 750.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| flatnonzero | 1,024 elements | 2,666.0 | 690.5 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 528.3 | 136.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 580.0 | 3.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 1,700.0 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.3 | 137.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| broadcast shapes | 1,024 elements | 905.5 | 232.0 | 3.90× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 210.0 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 552.8 | 141.3 | 3.91× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,098.2 | 6,665.6 | 3.92× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.1 | 480.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 555.2 | 140.8 | 3.94× faster |
| rollaxis | 16 × 64 | 513.5 | 130.0 | 3.95× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 910.0 | 3.96× faster |
| Output reuse: amax | 512 × 3, float64 | 8,950.1 | 2,260.0 | 3.96× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 455.5 | 115.0 | 3.96× faster |
| rollaxis | 1 × 3 | 513.0 | 129.5 | 3.96× faster |
| deg2rad | 1,024 elements | 1,203.6 | 303.2 | 3.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 550.0 | 4.00× faster |
| inner | 1,024 elements | 967.5 | 241.5 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 533.3 | 132.9 | 4.01× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,711.5 | 426.5 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.8 | 111.7 | 4.02× faster |
| integer operator.matmul | 3 elements, int64 | 475.5 | 118.1 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 426.7 | 105.6 | 4.04× faster |
| expand dims | 3 elements | 1,231.0 | 304.0 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,000.0 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 557.1 | 137.5 | 4.05× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,676.5 | 413.0 | 4.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,173.6 | 2,988.5 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 566.9 | 138.9 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| where | 3 elements | 492.5 | 120.6 | 4.08× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,812.1 | 3,125.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| squared length | 1,024 elements | 868.9 | 211.6 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,460.1 | 2,300.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 433.2 | 105.0 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 436.4 | 105.3 | 4.14× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,886.5 | 14,690.6 | 4.14× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,508.7 | 4,218.0 | 4.15× faster |
| Output reuse: var | 512 × 3, float64 | 14,500.2 | 3,490.0 | 4.15× faster |
| repeat | 1,024 elements | 1,894.0 | 455.5 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 571.2 | 137.3 | 4.16× faster |
| broadcast to | 1,024 elements | 1,594.0 | 381.5 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 443.9 | 106.2 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 425.0 | 101.6 | 4.18× faster |
| full | 3 elements | 475.0 | 113.5 | 4.19× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 934.0 | 223.0 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 447.3 | 106.5 | 4.20× faster |
| 3D vector addition | existing row, tuple as right operand | 445.8 | 106.1 | 4.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 680.0 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 950.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| radians | 1,024 elements | 1,225.2 | 289.8 | 4.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 300.0 | 4.23× faster |
| integer divide | 3 elements, int64 | 529.4 | 125.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,507.2 | 5,310.0 | 4.24× faster |
| Array method: all | 3 elements | 609.5 | 143.4 | 4.25× faster |
| 3D vector addition | existing row, tuple as left operand | 472.9 | 111.2 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,580.2 | 3,420.0 | 4.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,360.2 | 6,150.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 454.0 | 105.9 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 455.1 | 106.0 | 4.29× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,970.1 | 1,620.0 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 443.1 | 102.9 | 4.31× faster |
| broadcast to | 3 elements | 1,634.5 | 379.5 | 4.31× faster |
| Array protocol: iter | 1,024 int64 elements | 22,474.7 | 5,210.6 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.5 | 108.9 | 4.32× faster |
| 2D vector addition | existing row, tuple as left operand | 459.4 | 106.3 | 4.32× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,465.2 | 6,810.0 | 4.33× faster |
| unique: return index | 512 elements | 9,050.1 | 2,090.0 | 4.33× faster |
| Arguments: var correction | 512 × 3, float64 | 14,515.2 | 3,350.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| integer true divide | 3 elements, int64 | 550.8 | 127.1 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 468.8 | 107.9 | 4.34× faster |
| array split | 1,024 elements | 4,399.0 | 1,007.5 | 4.37× faster |
| indices | 32 × 32 | 2,364.0 | 541.0 | 4.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,465.1 | 3,310.0 | 4.37× faster |
| expand dims | 1,024 elements | 1,448.5 | 331.0 | 4.38× faster |
| integer operator.true divide | 3 elements, int64 | 545.6 | 124.6 | 4.38× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 180.0 | 4.39× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,081.0 | 246.0 | 4.39× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,401.6 | 3,049.5 | 4.39× faster |
| full like | 3 elements | 613.5 | 139.5 | 4.40× faster |
| cumsum | 1,024 elements | 4,472.5 | 1,016.5 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.0 | 290.0 | 4.41× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,340.0 | 980.0 | 4.43× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 54,419.0 | 12,279.6 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.6 | 105.8 | 4.47× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| meshgrid | two 3-element vectors | 7,203.6 | 1,610.0 | 4.47× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.1 | 1,060.1 | 4.49× faster |
| Output reuse: prod | 512 × 3, float64 | 4,520.0 | 1,005.0 | 4.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 520.0 | 4.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,210.0 | 935.0 | 4.50× faster |
| repeat | 3 elements | 639.5 | 142.0 | 4.50× faster |
| array split | 3 elements | 3,846.0 | 853.0 | 4.51× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.0 | 510.0 | 4.52× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,520.2 | 6,750.0 | 4.52× faster |
| operator.matmul | 3 elements | 452.5 | 100.0 | 4.53× faster |
| operator.matmul | 1,024 elements | 1,091.5 | 241.0 | 4.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,990.0 | 660.0 | 4.53× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,592.4 | 10,039.1 | 4.54× faster |
| linspace: endpoint=False | 512 samples | 2,885.1 | 630.0 | 4.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 720.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,295.3 | 6,135.0 | 4.61× faster |
| 2D vector cross product | pre-existing rows | 334.3 | 72.3 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,500.0 | 4.64× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 170.0 | 4.65× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,760.3 | 5,935.0 | 4.68× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 160.0 | 4.69× faster |
| split | 3 elements | 4,394.0 | 937.0 | 4.69× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 383.0 | 81.5 | 4.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,570.2 | 5,440.0 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 381.5 | 81.0 | 4.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,760.0 | 1,010.1 | 4.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.1 | 1,010.0 | 4.71× faster |
| interp.unordered | 3 elements | 559.5 | 118.5 | 4.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| 2D vector dot product | pre-existing rows | 363.8 | 76.8 | 4.74× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,220.0 | 890.0 | 4.74× faster |
| interp | 1,024 elements | 3,353.5 | 707.0 | 4.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,685.0 | 355.0 | 4.75× faster |
| argwhere | 1,024 elements | 3,650.7 | 769.0 | 4.75× faster |
| 3D vector dot product | pre-existing rows | 369.5 | 77.8 | 4.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 5,584.5 | 1,169.5 | 4.78× faster |
| Array method: mean | 1,024 elements | 1,558.0 | 326.0 | 4.78× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 310.0 | 4.81× faster |
| dot | 3 elements | 356.8 | 74.0 | 4.82× faster |
| Output reuse: take | 512 × 3, float64 | 2,175.0 | 450.0 | 4.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,695.1 | 970.0 | 4.84× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,560.3 | 5,680.0 | 4.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,570.3 | 5,680.0 | 4.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,400.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| interp | 3 elements | 568.0 | 116.0 | 4.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.1 | 200.0 | 4.90× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,622.5 | 330.0 | 4.92× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,735.2 | 5,640.1 | 4.92× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,315.3 | 6,568.1 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 800.0 | 4.94× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.1 | 340.0 | 4.97× faster |
| prod | 1,024 elements | 2,394.0 | 481.0 | 4.98× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,475.1 | 1,100.0 | 4.98× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,795.2 | 5,180.0 | 4.98× faster |
| isneginf | 1,024 elements | 1,162.0 | 233.0 | 4.99× faster |
| cross | 1,024 × 3 | 16,183.2 | 3,217.3 | 5.03× faster |
| take | 3 elements | 693.5 | 137.5 | 5.04× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 300.0 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,940.2 | 5,410.0 | 5.16× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,725.0 | 1,300.1 | 5.17× faster |
| split | 1,024 elements | 5,654.1 | 1,092.5 | 5.18× faster |
| zeros like: dtype=int | 512 elements | 985.0 | 190.0 | 5.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 190.0 | 5.21× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,110.1 | 980.0 | 5.21× faster |
| rad2deg | 1,024 elements | 1,174.8 | 224.6 | 5.23× faster |
| degrees | 1,024 elements | 1,247.3 | 238.0 | 5.24× faster |
| isclose | 1,024 elements | 10,440.1 | 1,989.5 | 5.25× faster |
| Array method: mean | 3 elements | 1,410.0 | 268.0 | 5.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,239.8 | 1,180.2 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,500.1 | 1,795.0 | 5.29× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 160.0 | 5.31× faster |
| determinant | 32 × 32 | 6,272.7 | 1,171.9 | 5.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,005.0 | 560.0 | 5.37× faster |
| array | 1,024 elements | 19,371.2 | 3,594.6 | 5.39× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,780.0 | 330.0 | 5.39× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,795.2 | 5,140.1 | 5.41× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.1 | 600.0 | 5.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,922.8 | 6,363.1 | 5.49× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 470.0 | 5.49× faster |
| Output reuse: amin | 512 × 3, float64 | 8,960.1 | 1,630.0 | 5.50× faster |
| squared length | 3 elements | 388.6 | 70.5 | 5.51× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| 3D vector squared length | pre-existing rows | 397.5 | 71.9 | 5.53× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,385.1 | 1,320.0 | 5.59× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| 2D vector squared length | pre-existing rows | 397.7 | 71.0 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,795.1 | 320.1 | 5.61× faster |
| diagflat | 32 elements | 2,567.0 | 452.5 | 5.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 480.0 | 5.69× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,786.1 | 1,191.0 | 5.70× faster |
| inner | 3 elements | 561.0 | 98.0 | 5.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,695.0 | 470.0 | 5.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 190.0 | 5.74× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,256.0 | 217.0 | 5.79× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,755.2 | 3,055.0 | 5.81× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,712.6 | 1,150.0 | 5.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.0 | 340.0 | 5.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| ravel multi index | 1,024 elements | 4,060.5 | 677.5 | 5.99× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 30,260.8 | 5,044.5 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| hstack | 3 elements | 919.9 | 152.5 | 6.03× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,395.0 | 230.0 | 6.07× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,010.1 | 1,800.0 | 6.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,252.1 | 203.8 | 6.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,735.0 | 1,740.0 | 6.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 741.0 | 119.5 | 6.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| random.uniform | 3 elements | 1,126.5 | 180.5 | 6.24× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,940.7 | 3,987.5 | 6.25× faster |
| argmax | 3 elements | 773.0 | 123.5 | 6.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,735.1 | 1,705.0 | 6.30× faster |
| isposinf | 1,024 elements | 1,470.0 | 232.0 | 6.34× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,248.5 | 197.0 | 6.34× faster |
| argmin | 3 elements | 776.0 | 122.0 | 6.36× faster |
| isneginf | 3 elements | 820.5 | 127.5 | 6.44× faster |
| ones | 3 elements | 581.9 | 90.4 | 6.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| outer | 3 elements | 1,089.0 | 165.5 | 6.58× faster |
| diagflat | 3 elements | 2,300.0 | 349.0 | 6.59× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| zeros like | 1,024 elements | 972.3 | 146.5 | 6.64× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,925.0 | 290.0 | 6.64× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,730.0 | 260.0 | 6.65× faster |
| ones like | 3 elements | 775.5 | 116.5 | 6.66× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,455.1 | 2,320.0 | 6.66× faster |
| sum | 1,024 elements | 1,133.8 | 169.3 | 6.70× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.1 | 190.0 | 6.71× faster |
| Arguments: unique options | 512 elements | 19,165.2 | 2,850.0 | 6.72× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| unique: return index | 8 elements | 2,885.1 | 425.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 480.0 | 70.5 | 6.81× faster |
| ptp | 3 elements | 1,435.0 | 209.0 | 6.87× faster |
| linspace: dtype=int64 | 8 samples | 3,310.0 | 480.0 | 6.90× faster |
| linspace: dtype=float64 | 8 samples | 2,910.0 | 420.0 | 6.93× faster |
| linspace | 1,024 elements | 3,216.7 | 463.8 | 6.94× faster |
| argsort | 3 elements, non-monotonic | 981.0 | 141.0 | 6.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 250.0 | 6.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,223.5 | 174.0 | 7.03× faster |
| fabs | 1,024 elements | 2,150.5 | 304.0 | 7.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,355.0 | 190.0 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,150.0 | 1,000.0 | 7.15× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,000.0 | 1,800.0 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.5 | 1,050.0 | 7.24× faster |
| tile | 1,024 elements | 2,288.0 | 315.0 | 7.26× faster |
| round | 3 elements | 672.9 | 92.6 | 7.27× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,755.1 | 240.0 | 7.31× faster |
| allclose | 1,024 elements | 12,066.6 | 1,640.5 | 7.36× faster |
| linspace: dtype=bool | 8 samples | 3,095.1 | 420.0 | 7.37× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,550.0 | 1,700.0 | 7.38× faster |
| cumsum | 3 elements | 1,050.0 | 141.5 | 7.42× faster |
| any | 3 elements | 1,213.5 | 162.0 | 7.49× faster |
| searchsorted | 3 elements | 769.0 | 101.0 | 7.61× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 350.0 | 7.63× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,336.0 | 172.5 | 7.74× faster |
| linspace: endpoint=False | 8 samples | 2,480.1 | 320.0 | 7.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| prod | 3 elements | 1,006.5 | 128.5 | 7.83× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 240.0 | 7.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| zeros like | 3 elements | 705.8 | 87.5 | 8.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,500.1 | 1,670.0 | 8.08× faster |
| isposinf | 3 elements | 1,045.5 | 128.5 | 8.14× faster |
| 3D vector squared distance | pre-existing rows | 624.9 | 76.7 | 8.15× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,461.5 | 179.0 | 8.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 900.0 | 8.17× faster |
| indices | 2 × 2 | 1,708.5 | 209.0 | 8.17× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,770.0 | 216.5 | 8.18× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 170.0 | 8.29× faster |
| interp.periodic | 3 elements | 5,689.0 | 680.5 | 8.36× faster |
| 2D vector squared distance | pre-existing rows | 612.0 | 72.9 | 8.40× faster |
| nansum | 1,024 elements, finite/NaN | 4,405.5 | 524.0 | 8.41× faster |
| Arguments: interp period | 8 elements | 5,905.1 | 700.0 | 8.44× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 437.5 | 51.5 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.1 | 380.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.5 | 800.0 | 8.50× faster |
| mean | 1,024 elements | 1,947.0 | 228.5 | 8.52× faster |
| cumprod | 3 elements | 1,003.3 | 117.6 | 8.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| any | 1,024 elements | 1,394.5 | 161.5 | 8.63× faster |
| squared distance | 3 elements | 621.8 | 72.0 | 8.64× faster |
| amax | 3 elements | 916.8 | 105.4 | 8.70× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 455.0 | 52.0 | 8.75× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,557.5 | 176.5 | 8.82× faster |
| std | 1,024 elements | 6,170.6 | 692.5 | 8.91× faster |
| interp.unordered | 1,024 elements | 46,409.4 | 5,182.0 | 8.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,480.0 | 161.5 | 9.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| 2D vector length (norm) | pre-existing rows | 795.5 | 84.8 | 9.38× faster |
| amin | 3 elements | 976.3 | 104.0 | 9.39× faster |
| sum | 3 elements | 997.9 | 106.1 | 9.41× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,355.0 | 250.0 | 9.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,550.5 | 800.0 | 9.44× faster |
| var | 1,024 elements | 6,046.1 | 639.5 | 9.45× faster |
| Output reuse: mean | 8 × 3, float64 | 2,370.0 | 250.0 | 9.48× faster |
| linalg.norm | 3 elements | 763.6 | 80.4 | 9.50× faster |
| roll | 1,024 elements | 4,654.5 | 489.5 | 9.51× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,120.2 | 1,790.1 | 9.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.5 | 700.0 | 9.57× faster |
| Output reuse: any | 512 × 3, float64 | 5,180.1 | 540.0 | 9.59× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,495.0 | 260.0 | 9.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,920.0 | 200.0 | 9.60× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 180.0 | 9.67× faster |
| 3D vector length (norm) | pre-existing rows | 785.1 | 80.6 | 9.74× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,843.1 | 591.0 | 9.89× faster |
| clip | 3 elements | 1,333.3 | 132.8 | 10.04× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,406.0 | 237.0 | 10.15× faster |
| 2D vector distance | pre-existing rows | 1,085.6 | 106.4 | 10.20× faster |
| distance | 3 elements | 1,059.0 | 102.3 | 10.35× faster |
| all | 3 elements | 1,128.0 | 107.9 | 10.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 3D vector distance | pre-existing rows | 1,087.1 | 101.9 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,805.7 | 1,928.0 | 10.79× faster |
| Output reuse: all | 512 × 3, float64 | 5,290.1 | 490.1 | 10.79× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 650.0 | 10.92× faster |
| mean | 3 elements | 1,756.0 | 160.5 | 10.94× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 190.0 | 11.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,550.1 | 770.0 | 11.10× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,815.0 | 159.5 | 11.38× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,290.7 | 1,766.0 | 11.49× faster |
| random.randint | 3 elements | 2,697.5 | 234.5 | 11.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,540.0 | 470.0 | 11.79× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,704.0 | 143.5 | 11.87× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.1 | 230.0 | 11.96× faster |
| Output reuse: var | 8 × 3, float64 | 5,280.0 | 440.0 | 12.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 600.0 | 12.17× faster |
| unique: axis=0, return counts | 512 × 2 | 145,041.2 | 11,550.1 | 12.56× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,928.5 | 150.5 | 12.81× faster |
| normalize | 3 elements | 1,223.8 | 93.1 | 13.15× faster |
| linalg.det | 3 × 3 | 1,538.1 | 116.0 | 13.26× faster |
| determinant | 3 × 3 | 1,538.1 | 116.0 | 13.26× faster |
| unique: axis=0, return index | 512 × 2 | 148,316.2 | 11,080.1 | 13.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,220.1 | 910.0 | 13.43× faster |
| roll | 3 elements | 4,301.0 | 320.0 | 13.44× faster |
| linspace | 3 elements | 2,583.7 | 191.6 | 13.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,470.0 | 400.0 | 13.67× faster |
| Arguments: unique equal nan | 8 elements | 4,960.1 | 360.0 | 13.78× faster |
| 3D vector normalization | pre-existing rows | 1,228.8 | 89.0 | 13.81× faster |
| unique: return counts | 8 elements | 5,280.1 | 380.0 | 13.89× faster |
| 2D vector normalization | pre-existing rows | 1,228.8 | 88.1 | 13.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,961.4 | 11,270.1 | 14.02× faster |
| tile | 3 elements | 1,986.5 | 139.0 | 14.29× faster |
| argwhere | 3 elements | 1,576.6 | 109.1 | 14.45× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,620.0 | 520.0 | 14.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,405.0 | 360.0 | 15.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,720.1 | 370.0 | 15.46× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,900.1 | 510.0 | 15.49× faster |
| Array protocol: contains | 3 int64 elements | 1,019.3 | 64.8 | 15.73× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,285.1 | 590.0 | 15.74× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,621.7 | 12,190.1 | 16.13× faster |
| nanmax | 3 elements, finite/NaN | 1,725.5 | 106.0 | 16.28× faster |
| nanmin | 3 elements, finite/NaN | 1,725.5 | 105.5 | 16.36× faster |
| Arguments: unique options | 8 elements | 8,880.1 | 540.0 | 16.44× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,650.0 | 330.0 | 17.12× faster |
| Arguments: std correction | 8 × 3, float64 | 5,685.1 | 330.0 | 17.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,395.0 | 310.0 | 17.40× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,772.0 | 205.5 | 18.36× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,804.7 | 1,222.0 | 18.66× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,765.5 | 193.0 | 19.51× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,735.0 | 179.0 | 20.87× faster |
| nansum | 3 elements, finite/NaN | 2,484.0 | 111.0 | 22.38× faster |
| unique | 3 elements | 4,900.0 | 199.3 | 24.59× faster |
| isclose | 3 elements | 8,417.1 | 268.5 | 31.35× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,890.2 | 620.0 | 32.08× faster |
| std | 3 elements | 5,143.0 | 151.5 | 33.95× faster |
| unique: axis=0, return index | 8 × 2 | 16,825.2 | 490.0 | 34.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,250.2 | 670.0 | 34.70× faster |
| unique: axis=0, return counts | 8 × 2 | 19,165.1 | 520.0 | 36.86× faster |
| var | 3 elements | 5,069.5 | 127.0 | 39.92× faster |
| allclose | 3 elements | 9,751.6 | 144.5 | 67.49× faster |
| 3D vector cross product | pre-existing rows | 11,506.1 | 95.2 | 120.86× faster |
| cross | 3 elements | 11,067.1 | 90.4 | 122.42× faster |
| Array protocol: repr | 3 int64 elements | 12,954.1 | 104.2 | 124.32× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,222.2 | 163.5 | 129.80× faster |
| coplanar | 4 points | 13,548.6 | 51.5 | 263.08× faster |
| coplanar | 1,024 points | 712,709.1 | 976.5 | 729.86× faster |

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
