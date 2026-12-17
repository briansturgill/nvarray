# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 18:40 MST on **fluffy**

**4330 benchmark measurements** · **2165 NumPy comparisons**

nvarray faster than NumPy: **2118/2165**
Median nvarray vs NumPy: **2.26× faster** · Average nvarray vs NumPy: **3.87× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,807.5 | 43,043.5 | 3.65× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,515.5 | 41,609.0 | 3.32× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,773.0 | 30,963.0 | 2.63× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,594.5 | 29,268.5 | 2.32× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 352.0 | 604.0 | 1.72× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,141.5 | 8,081.5 | 1.57× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,946.5 | 7,602.0 | 1.54× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,387.5 | 8,070.0 | 1.50× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 420.0 | 603.5 | 1.44× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,646.5 | 12,403.0 | 1.43× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 407.0 | 582.0 | 1.43× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,308.0 | 29,821.0 | 1.40× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 417.5 | 583.5 | 1.40× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 332.5 | 418.5 | 1.26× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 329.5 | 414.5 | 1.26× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 332.0 | 411.0 | 1.24× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 335.0 | 414.0 | 1.24× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 345.0 | 416.5 | 1.21× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,083.5 | 13,311.0 | 1.20× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 340.0 | 407.0 | 1.20× slower |
| fmin.different **NumPy wins** | 1,024 elements | 472.0 | 557.0 | 1.18× slower |
| fmin **NumPy wins** | 1,024 elements | 499.5 | 587.5 | 1.18× slower |
| fmax **NumPy wins** | 1,024 elements | 505.5 | 589.0 | 1.17× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 16,045.5 | 18,547.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 11,000.0 | 1.10× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,871.0 | 11,783.0 | 1.08× slower |
| maximum **NumPy wins** | 1,024 elements | 438.6 | 460.5 | 1.05× slower |
| Array method: min **NumPy wins** | 1,024 elements | 481.5 | 496.0 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,705.0 | 5,874.0 | 1.03× slower |
| log1p **NumPy wins** | 1,024 elements | 5,047.5 | 5,161.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,840.0 | 5,965.0 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,741.0 | 5,851.5 | 1.02× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 11,010.0 | 11,200.0 | 1.02× slower |
| minimum **NumPy wins** | 1,024 elements | 457.0 | 464.2 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,741.0 | 5,817.0 | 1.01× slower |
| arccos **NumPy wins** | 1,024 elements | 4,292.2 | 4,348.4 | 1.01× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,700.0 | 1.01× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 6,373.0 | 6,421.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 68.0 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,728.5 | 8,771.5 | 1.00× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,100.0 | 2,110.0 | 1.00× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,808.0 | 5,835.0 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,690.5 | 8,729.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.3 | 56.5 | 1.00× slower |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 3 int64 elements | 56.5 | 56.3 | 1.00× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,808.5 | 5,773.5 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 16,000.0 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,795.5 | 8,708.5 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 4,920.0 | 1.01× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,644.5 | 8,541.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,400.0 | 1.01× faster |
| asarray | 3 elements | 69.0 | 68.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,700.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 12,400.0 | 1.02× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,426.0 | 6,322.5 | 1.02× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,999.0 | 8,847.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,450.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,250.0 | 18,900.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 9,570.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 16,100.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 7,400.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,135.0 | 10,880.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,500.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,400.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 228.0 | 222.1 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,335.0 | 7,140.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.0 | 6,040.0 | 1.03× faster |
| arctan2 | 1,024 elements | 8,421.8 | 8,189.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 6,250.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,700.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 12,600.0 | 1.03× faster |
| argmax | 1,024 elements | 1,104.5 | 1,070.0 | 1.03× faster |
| Array method: max | 1,024 elements | 483.6 | 468.1 | 1.03× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,404.0 | 6,195.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 5,330.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,104.5 | 3,968.5 | 1.03× faster |
| log10 | 1,024 elements | 5,287.5 | 5,111.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,250.0 | 14,700.0 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,385.5 | 6,148.0 | 1.04× faster |
| sinh | 1,024 elements | 6,530.5 | 6,287.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,700.0 | 68,996.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,900.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| arcsinh | 1,024 elements | 6,974.0 | 6,691.5 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,781.0 | 6,499.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,500.0 | 1.04× faster |
| expm1 | 1,024 elements | 3,884.0 | 3,710.0 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 9,290.5 | 8,870.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,400.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 5,510.0 | 1.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 13,300.0 | 12,600.0 | 1.06× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 5,560.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,505.5 | 82,871.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,100.5 | 16,171.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 12,000.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 11,900.0 | 1.06× faster |
| cos | 1,024 elements | 4,432.7 | 4,180.4 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,000.0 | 1.06× faster |
| sin | 1,024 elements | 4,150.0 | 3,891.0 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,283.8 | 1,199.2 | 1.07× faster |
| arctan | 1,024 elements | 3,470.5 | 3,224.0 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| tan | 1,024 elements | 4,419.2 | 4,092.1 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 11,400.0 | 1.09× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 9,191.0 | 8,441.5 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 8,800.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,877.0 | 65,886.5 | 1.09× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,750.0 | 6,159.5 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,850.0 | 1.10× faster |
| sin out | 512 elements | 2,250.0 | 2,050.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 8,800.0 | 1.11× faster |
| Array method: tolist | 3 elements | 147.4 | 133.0 | 1.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 9,120.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 99.5 | 89.3 | 1.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,950.0 | 11,550.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 95,125.0 | 84,533.0 | 1.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.0 | 805.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 10,000.0 | 8,800.0 | 1.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 800.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 8,700.0 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 247.5 | 216.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 174.5 | 152.2 | 1.15× faster |
| divide | 1,024 elements | 486.2 | 423.4 | 1.15× faster |
| true divide | 1,024 elements | 505.9 | 440.4 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,350.0 | 1.15× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,469.0 | 3,009.5 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,839.0 | 50,872.5 | 1.16× faster |
| power | 1,024 elements | 6,814.2 | 5,887.1 | 1.16× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,944.0 | 16,363.0 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 123.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 8,600.0 | 1.16× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,796.5 | 3,261.5 | 1.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| bincount | 1,024 elements | 1,319.5 | 1,127.5 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,700.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 2,600.0 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 800.0 | 1.18× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| pow | 1,024 elements | 7,259.5 | 6,175.6 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,200.0 | 8,650.0 | 1.18× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 390.0 | 1.18× faster |
| logical and | 1,024 elements | 753.2 | 637.7 | 1.18× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,182.0 | 6,923.5 | 1.18× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,510.0 | 11,384.5 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,950.0 | 1.19× faster |
| Array method: transpose | 3 elements | 197.0 | 165.5 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,285.0 | 6,120.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 670.0 | 1.19× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 385.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,935.0 | 4,105.5 | 1.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,004.0 | 4,142.5 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,400.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 200.0 | 165.5 | 1.21× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 380.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 4,360.0 | 1.21× faster |
| log2 | 1,024 elements | 3,677.5 | 3,024.5 | 1.22× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,800.0 | 8,800.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,900.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| right shift | 1,024 elements | 574.3 | 463.3 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,382.9 | 1,114.3 | 1.24× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 385.0 | 1.25× faster |
| Array protocol: reversed | 3 int64 elements | 281.1 | 225.4 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,210.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,500.0 | 1.26× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 390.0 | 1.28× faster |
| ptp | 1,024 elements | 1,612.0 | 1,256.5 | 1.28× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 2,600.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 2,600.0 | 1.29× faster |
| log | 1,024 elements | 3,684.0 | 2,835.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 357.0 | 273.5 | 1.31× faster |
| zeros | 1,024 elements | 203.0 | 155.4 | 1.31× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 48,542.0 | 37,126.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,900.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| sqrt | 1,024 elements | 587.5 | 448.5 | 1.31× faster |
| abs | 1,024 elements | 402.6 | 307.2 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.1 | 1,007.5 | 1.33× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 1,355.0 | 1.33× faster |
| operator.right shift | 1,024 elements | 564.5 | 424.2 | 1.33× faster |
| unique | 1,024 elements | 8,296.2 | 6,224.7 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,550.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| sqrt out | 512 elements | 480.0 | 360.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| random.rand | 1,024 elements | 3,909.5 | 2,922.5 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 6,950.0 | 1.34× faster |
| ceil | 1,024 elements | 380.4 | 284.1 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 970.0 | 1.34× faster |
| divmod | 1,024 elements | 5,210.3 | 3,866.2 | 1.35× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,181.0 | 1,610.5 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| floor | 1,024 elements | 383.4 | 281.4 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,380.0 | 1.36× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 355.5 | 260.5 | 1.36× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,458.5 | 3,999.0 | 1.36× faster |
| isnan | 1,024 elements | 385.5 | 282.0 | 1.37× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 345.5 | 252.5 | 1.37× faster |
| Array method: reshape | 3 elements | 184.2 | 134.4 | 1.37× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 378.5 | 276.0 | 1.37× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.0 | 5,430.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 799.9 | 1.38× faster |
| isinf | 1,024 elements | 395.0 | 287.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 930.0 | 1.38× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,899.0 | 3,559.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| integer negative | 1,024 elements, int64 | 378.7 | 274.3 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| hypot | 1,024 elements | 4,382.2 | 3,167.3 | 1.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,995.0 | 20,200.0 | 1.39× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,985.0 | 20,170.0 | 1.39× faster |
| Column-major output: add | 16 × 8, float64, transposed | 357.5 | 257.5 | 1.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,005.0 | 20,160.0 | 1.39× faster |
| nvarray | 1,024 elements | 209.4 | 150.4 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,230.0 | 9,500.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,150.0 | 1.40× faster |
| empty | 1,024 elements | 147.8 | 105.9 | 1.40× faster |
| isfinite | 1,024 elements | 380.5 | 272.5 | 1.40× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 468.5 | 335.5 | 1.40× faster |
| trunc | 1,024 elements | 425.5 | 304.0 | 1.40× faster |
| exp | 1,024 elements | 3,177.5 | 2,270.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 300.0 | 1.40× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,220.0 | 20,130.0 | 1.40× faster |
| Output reuse: invert | 512 × 3, int64 | 575.0 | 410.0 | 1.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 670.0 | 1.40× faster |
| count nonzero | 1,024 elements | 536.0 | 382.0 | 1.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,600.0 | 20,295.0 | 1.41× faster |
| operator.divmod | 1,024 elements | 1,915.9 | 1,359.5 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,890.0 | 9,850.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| logical xor | 1,024 elements | 861.4 | 609.1 | 1.41× faster |
| Array method: ravel | 1,024 elements | 127.0 | 89.7 | 1.42× faster |
| negative | 1,024 elements | 368.7 | 260.3 | 1.42× faster |
| square | 1,024 elements | 417.5 | 294.5 | 1.42× faster |
| Array method: ravel | 3 elements | 127.4 | 89.8 | 1.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 2,520.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 7,800.0 | 1.42× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 555.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 343.5 | 241.0 | 1.43× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 680.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,850.0 | 7,600.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 560.0 | 1.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,490.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 8,200.0 | 1.43× faster |
| integer operator.negative | 1,024 elements, int64 | 394.1 | 274.7 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,050.0 | 7,700.0 | 1.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,436.5 | 7,263.0 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 695.0 | 480.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,181.7 | 815.4 | 1.45× faster |
| random.seed | seed value | 1,453.0 | 1,002.5 | 1.45× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 1,000.0 | 1.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,280.0 | 20,190.0 | 1.45× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 350.0 | 241.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| nvarray | 3 elements | 129.5 | 89.0 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,400.0 | 1.46× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 369.0 | 253.0 | 1.46× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,283.5 | 4,989.0 | 1.46× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 350.5 | 240.0 | 1.46× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,107.5 | 1,442.5 | 1.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,800.0 | 1.46× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 580.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 2,250.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 715.0 | 1.47× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,810.5 | 5,309.5 | 1.47× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 468,351.3 | 318,336.7 | 1.47× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,795.0 | 9,370.0 | 1.47× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 355.0 | 241.0 | 1.47× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 570.0 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 575.0 | 390.0 | 1.47× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,344.5 | 3,620.5 | 1.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,220.0 | 4,890.0 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| Column-major output: add | 16 × 8, int64, transposed | 376.5 | 254.5 | 1.48× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 580.0 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,800.0 | 1.49× faster |
| absolute | 1,024 elements | 392.9 | 263.2 | 1.49× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 336,946.0 | 225,679.0 | 1.49× faster |
| multiply | 1,024 elements | 425.2 | 284.6 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,835.0 | 3,900.0 | 1.50× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 379.5 | 253.5 | 1.50× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 30,270.0 | 20,215.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 599.9 | 400.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,661.0 | 1,107.0 | 1.50× faster |
| float64 | scalar 3 | 130.5 | 86.5 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,867.7 | 1,897.6 | 1.51× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,467.5 | 3,611.0 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 4,670.0 | 1.52× faster |
| empty | 3 elements | 124.0 | 81.7 | 1.52× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,605.0 | 20,160.0 | 1.52× faster |
| Output reuse: arcsin | 8 × 3, float64 | 395.0 | 260.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,830.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,237.3 | 813.8 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| logical not | 1,024 elements | 673.1 | 440.6 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,899.5 | 10,400.5 | 1.53× faster |
| Output reuse: right shift | 512 × 3, int64 | 795.0 | 520.0 | 1.53× faster |
| sign | 1,024 elements | 750.4 | 490.7 | 1.53× faster |
| rint | 1,024 elements | 418.0 | 273.0 | 1.53× faster |
| float64 | scalar 1,024 | 131.0 | 85.5 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 2,150.0 | 1.53× faster |
| Column-major output: less | 16 × 8, float64, transposed | 366.5 | 238.5 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 1,900.0 | 1,234.5 | 1.54× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 389.0 | 252.5 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,621.0 | 1,051.4 | 1.54× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 378,670.5 | 244,762.5 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,550.0 | 1.55× faster |
| Array method: copy | 1,024 elements | 330.2 | 212.8 | 1.55× faster |
| add | 1,024 elements | 450.3 | 290.1 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 7,400.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,490.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 7,700.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 655.0 | 420.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 8,000.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,115.0 | 3,267.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,650.3 | 1,052.2 | 1.57× faster |
| integer less | 1,024 elements, int64 | 416.9 | 265.7 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 396.7 | 252.4 | 1.57× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,085.0 | 690.0 | 1.57× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| subtract | 1,024 elements | 467.7 | 296.5 | 1.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.9 | 140.4 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,535.0 | 970.0 | 1.58× faster |
| integer remainder | 1,024 elements, int64 | 1,752.3 | 1,107.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 599.9 | 1.58× faster |
| pow | 3 elements | 256.6 | 161.7 | 1.59× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 819.0 | 516.0 | 1.59× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 847.0 | 533.5 | 1.59× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,012.5 | 3,785.5 | 1.59× faster |
| around.decimals | 1,024 elements | 2,319.0 | 1,459.5 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 7,800.0 | 1.59× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 499,134.8 | 313,937.2 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 465.3 | 292.4 | 1.59× faster |
| random.uniform | 1,024 elements | 4,847.5 | 3,043.5 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 5,900.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 400.3 | 250.7 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 799.9 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| iterable | 1,024 elements | 118.5 | 74.0 | 1.60× faster |
| Array method: flatten | 1,024 elements | 356.4 | 222.3 | 1.60× faster |
| zeros | 3 elements | 134.6 | 83.9 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 402.2 | 250.5 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,100.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,325.5 | 1,445.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,900.0 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,450.0 | 900.0 | 1.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 490.0 | 1.61× faster |
| iterable | 3 elements | 118.5 | 73.5 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,450.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,550.0 | 1.61× faster |
| fromiter | 3 elements | 419.5 | 260.0 | 1.61× faster |
| greater | 1,024 elements | 432.3 | 267.6 | 1.62× faster |
| equal | 1,024 elements | 410.9 | 254.0 | 1.62× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 550.0 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 407.5 | 251.8 | 1.62× faster |
| greater equal | 1,024 elements | 410.5 | 253.6 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,060.0 | 1,890.0 | 1.62× faster |
| less | 1,024 elements | 410.7 | 252.4 | 1.63× faster |
| add | 3 elements | 256.7 | 157.5 | 1.63× faster |
| less equal | 1,024 elements | 409.3 | 250.8 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 7,100.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,950.0 | 6,700.0 | 1.63× faster |
| radians | 3 elements | 214.1 | 131.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 6,450.0 | 1.64× faster |
| floor divide | 1,024 elements | 5,049.2 | 3,069.3 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 790.0 | 480.0 | 1.65× faster |
| operator.left shift | 1,024 elements | 530.3 | 321.1 | 1.65× faster |
| left shift | 1,024 elements | 518.5 | 313.9 | 1.65× faster |
| Array method: all | 1,024 elements | 866.6 | 524.6 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| deg2rad | 3 elements | 227.4 | 137.5 | 1.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 730.0 | 1.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 790.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,200.0 | 1.66× faster |
| subtract | 3 elements | 254.7 | 153.5 | 1.66× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,499.5 | 2,108.5 | 1.66× faster |
| integer absolute | 1,024 elements, int64 | 438.6 | 263.9 | 1.66× faster |
| remainder | 1,024 elements | 4,877.1 | 2,932.9 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 418.1 | 251.3 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 422.3 | 253.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 599.9 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 599.9 | 1.67× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,339.8 | 297,470.2 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 6,400.0 | 1.67× faster |
| bitwise xor | 1,024 elements | 471.4 | 281.6 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| bitwise or | 1,024 elements | 475.2 | 283.5 | 1.68× faster |
| power | 3 elements | 259.8 | 154.9 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,500.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 420.4 | 249.2 | 1.69× faster |
| integer operator.add | 1,024 elements, int64 | 484.7 | 287.3 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,950.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| invert | 1,024 elements | 466.0 | 274.6 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| array | 3 elements | 221.1 | 130.0 | 1.70× faster |
| fabs | 3 elements | 236.5 | 139.0 | 1.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,286.0 | 13,097.0 | 1.70× faster |
| integer add | 1,024 elements, int64 | 489.6 | 287.6 | 1.70× faster |
| remainder | 3 elements | 256.6 | 150.7 | 1.70× faster |
| bitwise and | 1,024 elements | 480.7 | 281.5 | 1.71× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 704.0 | 411.5 | 1.71× faster |
| fmin | 3 elements | 281.0 | 164.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,891.0 | 14,506.5 | 1.72× faster |
| bitwise not | 1,024 elements | 446.5 | 260.1 | 1.72× faster |
| integer multiply | 1,024 elements, int64 | 619.2 | 360.3 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 491.2 | 285.8 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,150.0 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 444.9 | 258.5 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.4 | 285.3 | 1.73× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 550.0 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 431.2 | 249.2 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.7 | 280.9 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| square | 3 elements | 234.5 | 135.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 2,100.0 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| vecdot | 1,024 elements | 896.5 | 514.5 | 1.74× faster |
| mod | 1,024 elements | 5,392.5 | 3,090.2 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| Array method: copy | 3 elements | 182.0 | 104.0 | 1.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| Output reuse: log2 | 8 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,045.5 | 2,879.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 440.8 | 251.0 | 1.76× faster |
| concatenate | 1,024 elements | 715.5 | 406.0 | 1.76× faster |
| multiply | 3 elements | 257.1 | 145.8 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 634.0 | 359.4 | 1.76× faster |
| integer operator.less | 1,024 elements, int64 | 441.3 | 250.1 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,857.0 | 6,715.0 | 1.77× faster |
| not equal | 1,024 elements | 445.5 | 252.3 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,260.0 | 710.0 | 1.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 315.0 | 1.78× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,120.0 | 630.0 | 1.78× faster |
| isnan | 3 elements | 238.5 | 134.0 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,647.8 | 1,484.8 | 1.78× faster |
| take | 1,024 elements | 1,392.0 | 780.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| integer operator.invert | 1,024 elements, int64 | 459.3 | 257.0 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 457.2 | 255.6 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| Array method: flatten | 3 elements | 198.9 | 111.0 | 1.79× faster |
| concatenate | 3 elements | 382.0 | 213.0 | 1.79× faster |
| fmax | 3 elements | 280.0 | 156.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 2,200.0 | 1.80× faster |
| logical or | 1,024 elements | 789.8 | 439.7 | 1.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 295.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| bitwise invert | 1,024 elements | 472.1 | 262.0 | 1.80× faster |
| Arguments: take clip | 512 × 3, float64 | 1,875.0 | 1,040.0 | 1.80× faster |
| isinf | 3 elements | 242.5 | 134.5 | 1.80× faster |
| Array method: astype | 3 elements | 240.9 | 133.6 | 1.80× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| mod | 3 elements | 260.2 | 144.0 | 1.81× faster |
| allclose | 128 × 128, strided float64, broadcast column | 47,085.0 | 26,036.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,045.0 | 1,130.0 | 1.81× faster |
| operator.xor | 1,024 elements | 502.5 | 277.3 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| trunc | 3 elements | 256.5 | 141.5 | 1.81× faster |
| rad2deg | 3 elements | 214.9 | 118.4 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| degrees | 3 elements | 227.3 | 124.4 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.9 | 279.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 599.9 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 6,650.0 | 1.83× faster |
| sinh | 3 elements | 262.0 | 142.5 | 1.84× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 310.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 7,000.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| arcsinh | 3 elements | 269.0 | 145.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: trunc | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,050.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 6,450.0 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 193.5 | 104.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,350.0 | 1,800.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| signbit | 1,024 elements | 366.5 | 196.5 | 1.87× faster |
| empty like | 3 elements | 208.0 | 111.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 5,600.0 | 1.87× faster |
| signbit | 3 elements | 237.0 | 127.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 2,350.0 | 1.87× faster |
| 3D vector addition | pre-existing rows | 268.6 | 143.4 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 468.1 | 249.9 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| divide | 3 elements | 249.4 | 132.9 | 1.88× faster |
| isclose | 128 × 128, strided float64, broadcast column | 48,806.0 | 26,007.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.0 | 2,100.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 450.0 | 239.1 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,650.0 | 3,000.0 | 1.88× faster |
| ndim | 1,024 elements | 169.5 | 90.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.2 | 148.0 | 1.89× faster |
| ndim | 3 elements | 168.0 | 89.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| sin out | 8 elements | 340.0 | 180.0 | 1.89× faster |
| true divide | 3 elements | 249.5 | 132.0 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 438.9 | 232.2 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 6,400.0 | 1.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 605.0 | 320.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,844.5 | 6,767.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 265.1 | 139.6 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.4 | 147.1 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| log10 | 3 elements | 248.5 | 130.5 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 265.7 | 139.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 279.1 | 146.3 | 1.91× faster |
| frombuffer.writable | 3 elements | 196.5 | 103.0 | 1.91× faster |
| log1p | 3 elements | 250.0 | 131.0 | 1.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 1,260.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| isfinite | 3 elements | 258.0 | 134.5 | 1.92× faster |
| expm1 | 3 elements | 245.0 | 127.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,300.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,183.5 | 4,241.5 | 1.93× faster |
| linalg.norm | 1,024 elements | 1,200.2 | 621.3 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 150.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,100.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,257.0 | 648.5 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,467.2 | 2,304.4 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.5 | 190.5 | 1.94× faster |
| where(condition): 1d | 8 elements | 330.0 | 170.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 200.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| log2 | 3 elements | 242.0 | 123.5 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 1,493.0 | 760.8 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,495.3 | 761.8 | 1.96× faster |
| integer add | 3 elements, int64 | 239.2 | 121.8 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,920.0 | 3,520.0 | 1.97× faster |
| logical or | 3 elements | 244.6 | 124.2 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,650.0 | 5,900.0 | 1.97× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,800.0 | 15,070.0 | 1.98× faster |
| exp | 3 elements | 241.5 | 122.0 | 1.98× faster |
| arctan | 3 elements | 244.5 | 123.5 | 1.98× faster |
| log | 3 elements | 256.5 | 129.5 | 1.98× faster |
| integer subtract | 3 elements, int64 | 239.9 | 121.1 | 1.98× faster |
| floor divide | 3 elements | 258.8 | 130.6 | 1.98× faster |
| integer divmod | 3 elements, int64 | 555.1 | 280.1 | 1.98× faster |
| integer multiply | 3 elements, int64 | 252.5 | 127.4 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 1,240.4 | 623.5 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 247.0 | 124.0 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 1,520.0 | 761.9 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 5,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,265.0 | 1,624.0 | 2.01× faster |
| right shift | 3 elements | 241.9 | 120.2 | 2.01× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 675.0 | 335.0 | 2.01× faster |
| bitwise xor | 3 elements | 241.6 | 119.9 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,600.0 | 2.02× faster |
| operator.divmod | 3 elements | 564.0 | 279.2 | 2.02× faster |
| unique: return counts | 512 elements | 7,150.0 | 3,530.0 | 2.03× faster |
| column stack | 1,024 elements | 1,755.5 | 865.5 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,307.5 | 1,134.5 | 2.03× faster |
| bitwise and | 3 elements | 243.7 | 119.8 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 4,054.2 | 1,991.8 | 2.04× faster |
| arcsin | 3 elements | 260.0 | 127.5 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| logical xor | 3 elements | 256.2 | 125.4 | 2.04× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,085.0 | 14,230.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,550.0 | 5,650.0 | 2.04× faster |
| copy | 1,024 elements | 506.5 | 247.5 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,892.5 | 923.5 | 2.05× faster |
| arctan2 | 3 elements | 260.3 | 126.8 | 2.05× faster |
| fmin.different | 3 elements | 252.5 | 123.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,750.0 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 259.2 | 125.7 | 2.06× faster |
| integer true divide | 1,024 elements, int64 | 1,287.6 | 623.9 | 2.06× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,850.0 | 3,800.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,750.0 | 2,750.0 | 2.09× faster |
| empty like | 1,024 elements | 235.0 | 112.0 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: negative | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| copy | 3 elements | 325.5 | 155.0 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 261.7 | 124.5 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 580.0 | 2.10× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 948.5 | 450.5 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,400.0 | 2.11× faster |
| isscalar | 1,024 elements | 558.0 | 264.5 | 2.11× faster |
| normalize | 1,024 elements | 1,883.4 | 892.7 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| bitwise or | 3 elements | 242.7 | 114.6 | 2.12× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,491.5 | 704.0 | 2.12× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 420.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 239.6 | 113.0 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,075.0 | 2.12× faster |
| logical and | 3 elements | 246.4 | 116.1 | 2.12× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,110.0 | 520.0 | 2.13× faster |
| Output reuse: floor divide | 8 × 3, float64 | 555.0 | 260.0 | 2.13× faster |
| invert | 3 elements | 214.6 | 100.4 | 2.14× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 488.5 | 228.5 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,700.0 | 3,600.0 | 2.14× faster |
| isscalar | 3 elements | 557.0 | 260.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| hypot | 3 elements | 248.8 | 116.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,385.0 | 15,035.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,050.0 | 2.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| isclose | 128 × 128, strided int64, broadcast column | 47,036.5 | 21,780.5 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 7,400.0 | 2.16× faster |
| integer less | 3 elements, int64 | 243.1 | 112.4 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,400.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| where | 1,024 elements | 1,112.9 | 513.2 | 2.17× faster |
| rint | 3 elements | 236.5 | 109.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,465.0 | 675.0 | 2.17× faster |
| size | 1,024 elements | 209.5 | 96.5 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 242.0 | 111.4 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 6,900.0 | 2.17× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,140.0 | 14,300.0 | 2.18× faster |
| integer greater | 3 elements, int64 | 245.9 | 112.9 | 2.18× faster |
| integer equal | 3 elements, int64 | 241.3 | 110.7 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| left shift | 3 elements | 255.6 | 116.9 | 2.19× faster |
| integer not equal | 3 elements, int64 | 254.5 | 116.3 | 2.19× faster |
| size | 3 elements | 209.0 | 95.5 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 250.7 | 114.3 | 2.19× faster |
| integer operator.multiply | 3 elements, int64 | 262.9 | 119.8 | 2.19× faster |
| logical not | 3 elements | 230.4 | 104.9 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| cos | 3 elements | 231.3 | 104.7 | 2.21× faster |
| tan | 3 elements | 218.5 | 98.9 | 2.21× faster |
| integer negative | 3 elements, int64 | 216.6 | 97.9 | 2.21× faster |
| atleast 2d | 1,024 elements | 374.0 | 169.0 | 2.21× faster |
| less | 3 elements | 249.4 | 112.6 | 2.21× faster |
| ceil | 3 elements | 223.2 | 100.6 | 2.22× faster |
| greater equal | 3 elements | 257.6 | 116.1 | 2.22× faster |
| bitwise invert | 3 elements | 225.7 | 101.7 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,400.0 | 2.22× faster |
| integer operator.subtract | 3 elements, int64 | 270.6 | 121.7 | 2.22× faster |
| integer maximum | 3 elements, int64 | 240.4 | 108.1 | 2.22× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,161.5 | 971.5 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 7,100.0 | 2.23× faster |
| sin | 3 elements | 231.7 | 104.1 | 2.23× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 442.0 | 198.5 | 2.23× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,150.0 | 965.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,750.0 | 2.23× faster |
| equal | 3 elements | 255.9 | 114.8 | 2.23× faster |
| argmin | 1,024 elements | 1,069.5 | 479.0 | 2.23× faster |
| integer power | 3 elements, int64 | 252.9 | 113.2 | 2.23× faster |
| arccos | 3 elements | 218.5 | 97.8 | 2.23× faster |
| bitwise not | 3 elements | 214.5 | 96.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 239.8 | 107.3 | 2.23× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 421.5 | 188.5 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 266.8 | 119.3 | 2.24× faster |
| Array method: max | 3 elements | 377.1 | 168.5 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| integer remainder | 3 elements, int64 | 240.3 | 107.2 | 2.24× faster |
| not equal | 3 elements | 249.5 | 110.9 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| floor | 3 elements | 228.5 | 101.3 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,350.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer less equal | 3 elements, int64 | 253.3 | 111.9 | 2.26× faster |
| integer abs | 3 elements, int64 | 224.1 | 99.0 | 2.26× faster |
| positive | 3 elements | 217.4 | 95.9 | 2.27× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 220.0 | 2.27× faster |
| sqrt | 3 elements | 222.0 | 97.6 | 2.27× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 381.0 | 167.5 | 2.27× faster |
| greater | 3 elements | 258.1 | 113.4 | 2.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 385.8 | 169.2 | 2.28× faster |
| integer minimum | 3 elements, int64 | 240.7 | 105.5 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place right shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 350.0 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 5,450.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| Array method: min | 3 elements | 406.7 | 177.2 | 2.30× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 660.0 | 2.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,890.0 | 820.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| sign | 3 elements | 235.2 | 101.8 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 203.5 | 88.0 | 2.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| less equal | 3 elements | 260.1 | 112.3 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,400.0 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| copysign | 3 elements | 275.5 | 118.5 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 215.0 | 2.33× faster |
| vstack | 1,024 elements | 1,651.5 | 710.0 | 2.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 490.0 | 2.33× faster |
| maximum | 3 elements | 247.1 | 106.2 | 2.33× faster |
| result type | 3 elements | 173.0 | 74.3 | 2.33× faster |
| copysign | 1,024 elements | 772.0 | 331.5 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 439.2 | 188.4 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.less | 3 elements, int64 | 273.3 | 117.0 | 2.34× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,850.0 | 3,360.0 | 2.34× faster |
| Output reuse: fmax | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 412.0 | 175.5 | 2.35× faster |
| integer absolute | 3 elements, int64 | 225.3 | 95.9 | 2.35× faster |
| minimum | 3 elements | 256.9 | 109.2 | 2.35× faster |
| negative | 3 elements | 229.7 | 97.3 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,039.0 | 440.0 | 2.36× faster |
| operator.floordiv | 3 elements | 280.2 | 118.6 | 2.36× faster |
| operator.left shift | 3 elements | 274.3 | 116.0 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 225.1 | 94.9 | 2.37× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.9 | 112.4 | 2.37× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 739.0 | 311.0 | 2.38× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,750.5 | 3,250.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 228.9 | 95.9 | 2.39× faster |
| reshape | 1,024 elements | 533.5 | 223.5 | 2.39× faster |
| integer operator.less equal | 3 elements, int64 | 265.5 | 111.2 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.1 | 112.9 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 999.9 | 2.40× faster |
| column stack | 3 elements | 1,158.5 | 482.5 | 2.40× faster |
| integer operator.power | 3 elements, int64 | 268.5 | 111.8 | 2.40× faster |
| frombuffer | 3 elements | 232.0 | 96.5 | 2.40× faster |
| abs | 3 elements | 218.9 | 91.0 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,130.0 | 885.0 | 2.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.not equal | 3 elements, int64 | 278.3 | 115.3 | 2.41× faster |
| searchsorted | 1,024 elements | 10,069.5 | 4,170.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| frombuffer | 1,024 elements | 233.5 | 96.5 | 2.42× faster |
| integer operator.greater equal | 3 elements, int64 | 266.1 | 109.9 | 2.42× faster |
| atleast 1d | 3 elements | 216.0 | 89.0 | 2.43× faster |
| result type | 1,024 elements | 167.9 | 69.1 | 2.43× faster |
| integer positive | 3 elements, int64 | 223.1 | 91.8 | 2.43× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 557.0 | 229.0 | 2.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 185.0 | 2.43× faster |
| integer operator.greater | 3 elements, int64 | 278.4 | 114.3 | 2.44× faster |
| atleast 2d | 3 elements | 390.5 | 160.0 | 2.44× faster |
| unravel index | 1,024 elements | 1,854.0 | 759.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 777.5 | 318.0 | 2.44× faster |
| unravel index | 3 elements | 532.5 | 217.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| vstack | 3 elements | 1,259.0 | 511.5 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 950.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,200.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,200.0 | 2.48× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,440.0 | 2.48× faster |
| diag | 32 elements | 979.5 | 395.0 | 2.48× faster |
| integer operator.equal | 3 elements, int64 | 275.1 | 110.5 | 2.49× faster |
| amax | 1,024 elements | 1,087.4 | 435.2 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 480.0 | 2.50× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 960.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| bincount | 3 elements | 256.5 | 102.5 | 2.50× faster |
| operator.right shift | 3 elements | 281.1 | 112.0 | 2.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,735.0 | 690.0 | 2.51× faster |
| arange | 3 elements | 287.1 | 114.1 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,410.0 | 2.52× faster |
| absolute | 3 elements | 241.5 | 95.9 | 2.52× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 455.0 | 180.0 | 2.53× faster |
| integer operator.positive | 1,024 elements, int64 | 480.1 | 189.6 | 2.53× faster |
| operator.xor | 3 elements | 285.2 | 112.6 | 2.53× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,968.1 | 40,460.5 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,035.0 | 6,690.0 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 232.5 | 91.2 | 2.55× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 479.0 | 187.5 | 2.55× faster |
| amin | 1,024 elements | 1,040.6 | 406.9 | 2.56× faster |
| integer operator.remainder | 3 elements, int64 | 274.0 | 107.1 | 2.56× faster |
| nanmin | 1,024 elements, finite/NaN | 1,972.5 | 771.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 233.4 | 91.2 | 2.56× faster |
| bool | scalar 1,024 | 192.0 | 75.0 | 2.56× faster |
| Arguments: unique equal nan | 512 elements | 6,890.0 | 2,690.0 | 2.56× faster |
| full | 1,024 elements | 713.5 | 278.5 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 160.0 | 2.56× faster |
| bool | scalar 3 | 193.5 | 75.5 | 2.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 235.8 | 91.5 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 3,900.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| round.decimals | 3 elements | 1,672.0 | 644.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,700.0 | 2.59× faster |
| integer operator.positive | 3 elements, int64 | 240.3 | 92.5 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| Array method: prod | 3 elements | 482.5 | 185.5 | 2.60× faster |
| shape | 1,024 elements | 191.5 | 73.5 | 2.61× faster |
| diag | 3 elements | 749.5 | 287.5 | 2.61× faster |
| shape | 3 elements | 192.0 | 73.5 | 2.61× faster |
| array equal | 1,024 elements | 1,132.0 | 432.0 | 2.62× faster |
| interp.periodic | 1,024 elements | 24,931.0 | 9,500.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| around.decimals | 3 elements | 1,684.0 | 640.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D vector unary plus | pre-existing rows | 241.5 | 91.5 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,245.0 | 470.0 | 2.65× faster |
| array equiv | 1,024 elements | 1,406.0 | 530.5 | 2.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,480.0 | 2.66× faster |
| where(condition): 2d | 512 × 2 | 4,345.0 | 1,630.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise and | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,088.0 | 1,900.0 | 2.68× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,180.0 | 440.0 | 2.68× faster |
| transpose | 16 × 64 | 309.5 | 115.0 | 2.69× faster |
| nonzero | 3 elements | 434.0 | 161.0 | 2.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,030.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,350.0 | 500.0 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 710.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,800.0 | 660.0 | 2.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.0 | 105.5 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,300.0 | 2.73× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 560.0 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,500.0 | 2.73× faster |
| 3D vector negation | pre-existing rows | 236.4 | 86.3 | 2.74× faster |
| eye | 32 × 32 | 1,000.0 | 365.0 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| Array method: any | 3 elements | 766.5 | 279.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 799.9 | 2.75× faster |
| 2D vector negation | pre-existing rows | 236.0 | 85.8 | 2.75× faster |
| reshape | 3 elements | 553.5 | 200.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,450.0 | 2.76× faster |
| transpose | 1 × 3 | 311.0 | 112.5 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 245.7 | 88.7 | 2.77× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 570.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| eye | 2 × 2 | 760.0 | 272.0 | 2.79× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,816.0 | 649.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 999.9 | 2.80× faster |
| diagonal | 32 × 32 | 550.0 | 196.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.0 | 4,400.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| outer | 1,024 elements | 6,784.5 | 2,412.0 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 650.0 | 2.82× faster |
| count nonzero | 3 elements | 234.5 | 83.0 | 2.83× faster |
| ones | 1,024 elements | 772.0 | 273.1 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| diagonal | 1 × 3 | 558.5 | 197.0 | 2.84× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,700.0 | 2.84× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 810.0 | 2.84× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 285.0 | 2.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 640.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,375.0 | 830.0 | 2.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 760.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,050.0 | 4,200.0 | 2.87× faster |
| clip | 1,024 elements | 1,646.4 | 573.0 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| full like | 1,024 elements | 866.0 | 299.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| array equiv | 3 elements | 1,106.5 | 381.5 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 630.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 750.0 | 2.93× faster |
| Array method: sum | 1,024 elements | 537.1 | 181.9 | 2.95× faster |
| random.randint | 1,024 elements | 8,809.0 | 2,982.0 | 2.95× faster |
| squared distance | 1,024 elements | 1,266.9 | 428.8 | 2.95× faster |
| flip | 3 elements | 368.0 | 124.5 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 480.0 | 2.96× faster |
| all | 1,024 elements | 1,310.8 | 442.9 | 2.96× faster |
| flip | 1,024 elements | 370.0 | 125.0 | 2.96× faster |
| array equal | 3 elements | 853.5 | 286.5 | 2.98× faster |
| diff | 1,024 elements | 1,623.5 | 542.0 | 3.00× faster |
| Output reuse: sum | 512 × 3, float64 | 5,095.0 | 1,700.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| squeeze | 1 × 3 | 239.0 | 79.5 | 3.01× faster |
| intp | scalar 3 | 225.5 | 75.0 | 3.01× faster |
| intp | scalar 1,024 | 223.0 | 74.0 | 3.01× faster |
| stack | 1,024 elements | 1,769.9 | 586.4 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,350.0 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.1 | 2,250.0 | 3.02× faster |
| trace | 32 × 32 | 796.5 | 263.0 | 3.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 15,635.0 | 5,125.0 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 950.0 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| int64 | scalar 3 | 225.0 | 73.5 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 730.0 | 3.07× faster |
| int64 | scalar 1,024 | 226.0 | 73.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 250.0 | 3.08× faster |
| sort | 3 elements, non-monotonic | 591.5 | 191.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| Arguments: interp period | 512 elements | 9,690.0 | 3,110.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,500.0 | 2,400.0 | 3.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,345.0 | 750.0 | 3.13× faster |
| Array protocol: iter | 3 int64 elements | 442.4 | 141.3 | 3.13× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 680.0 | 3.13× faster |
| divmod | 3 elements | 554.5 | 177.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 4,900.0 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 15,610.0 | 4,965.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 3,430.0 | 1,090.0 | 3.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,675.0 | 4,970.0 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 437.0 | 138.5 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,740.0 | 4,980.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| frombuffer.offset | 3 elements | 441.0 | 139.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 520.0 | 3.19× faster |
| fliplr | 1,024 elements | 290.5 | 91.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,800.0 | 3.21× faster |
| trace | 1 × 3 | 797.5 | 248.5 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 595.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| cumprod | 1,024 elements | 4,426.8 | 1,377.8 | 3.21× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,373.0 | 18,428.5 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 650.0 | 3.23× faster |
| fliplr | 3 elements | 294.5 | 91.0 | 3.24× faster |
| around | 1,024 elements | 954.5 | 294.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 460.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 18,434.0 | 5,641.3 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| round | 1,024 elements | 841.0 | 256.3 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,150.0 | 4,600.0 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 999.9 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,150.0 | 3.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 650.0 | 3.31× faster |
| Arguments: take clip | 8 × 3, float64 | 795.0 | 240.0 | 3.31× faster |
| Arguments: index range | 8 × 3, float64 | 1,460.0 | 440.0 | 3.32× faster |
| broadcast arrays | 1,024 elements | 980.5 | 294.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 635.0 | 3.34× faster |
| arange | 1,024 elements | 656.3 | 196.4 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,110.0 | 630.5 | 3.35× faster |
| matmul | 1,024 elements | 886.8 | 264.9 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,150.0 | 4,800.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 40,937.5 | 12,141.0 | 3.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 290.0 | 3.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,707.0 | 502.5 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 999.9 | 3.40× faster |
| flatnonzero | 3 elements | 780.5 | 229.0 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 1,380.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 225.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,778.0 | 518.0 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 560.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,590.0 | 750.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| positive | 1,024 elements | 637.8 | 184.6 | 3.46× faster |
| Array method: any | 1,024 elements | 963.5 | 278.5 | 3.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| identity | 32 × 32 | 1,426.5 | 410.0 | 3.48× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| 2D vector addition | indexed row, tuple as right operand | 504.1 | 144.5 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.2 | 145.6 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 805.0 | 230.0 | 3.50× faster |
| moveaxis | 16 × 64 | 2,032.0 | 580.5 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 799.9 | 3.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 245.0 | 3.51× faster |
| random.rand | 3 elements | 473.5 | 134.0 | 3.53× faster |
| Array method: sum | 3 elements | 376.7 | 106.5 | 3.54× faster |
| linspace: dtype=int64 | 512 samples | 4,210.0 | 1,190.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,585.0 | 1,570.0 | 3.56× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 2,060.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,785.0 | 500.0 | 3.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 630.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 8,417.5 | 2,349.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 610.0 | 3.59× faster |
| matmul | 3 elements | 476.1 | 132.6 | 3.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| broadcast arrays | 3 elements | 1,035.0 | 287.5 | 3.60× faster |
| nonzero | 1,024 elements | 2,427.5 | 674.0 | 3.60× faster |
| diff | 3 elements | 1,397.0 | 387.5 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,080.0 | 1,400.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 502.9 | 138.3 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| operator.matmul | 1,024 elements | 920.0 | 253.0 | 3.64× faster |
| moveaxis | 1 × 3 | 2,111.5 | 580.5 | 3.64× faster |
| ones like | 1,024 elements | 1,030.0 | 283.0 | 3.64× faster |
| vecdot | 3 elements | 431.5 | 118.5 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,080.0 | 1,390.0 | 3.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| fromiter | 1,024 elements | 13,459.5 | 3,664.5 | 3.67× faster |
| Output reuse: mean | 512 × 3, float64 | 6,295.0 | 1,710.0 | 3.68× faster |
| Array method: all | 3 elements | 639.2 | 173.5 | 3.68× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 995.0 | 270.0 | 3.69× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 826.5 | 224.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 866.5 | 234.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.0 | 137.3 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 550.0 | 3.71× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,115.0 | 300.0 | 3.72× faster |
| stack | 3 elements | 1,339.6 | 360.1 | 3.72× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,040.0 | 2,430.0 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 900.0 | 3.72× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,675.0 | 450.0 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 512.3 | 137.3 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.7 | 139.8 | 3.74× faster |
| ix  | 1,024 elements | 1,750.3 | 468.1 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| where | 3 elements | 477.9 | 127.3 | 3.75× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,883.5 | 1,298.0 | 3.76× faster |
| radians | 1,024 elements | 1,184.6 | 314.6 | 3.77× faster |
| flatnonzero | 1,024 elements | 2,805.0 | 744.5 | 3.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 560.0 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.1 | 138.4 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,150.0 | 3.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,740.0 | 460.0 | 3.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,705.0 | 715.0 | 3.78× faster |
| ix  | 3 elements | 1,685.8 | 444.6 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 520.1 | 136.7 | 3.80× faster |
| distance | 1,024 elements | 1,763.1 | 462.7 | 3.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.8 | 115.9 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,150.0 | 3.83× faster |
| hstack | 1,024 elements | 1,354.9 | 354.0 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 428.0 | 111.7 | 3.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.7 | 137.9 | 3.84× faster |
| 2D vector addition | existing row, tuple as right operand | 427.9 | 111.3 | 3.84× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,926.5 | 3,621.5 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 430.9 | 111.9 | 3.85× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 454.5 | 118.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.5 | 111.0 | 3.86× faster |
| ravel multi index | 3 elements | 661.0 | 171.0 | 3.87× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 750.0 | 3.87× faster |
| linspace: retstep=True | 512 samples | 3,250.0 | 840.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 528.9 | 136.1 | 3.89× faster |
| deg2rad | 1,024 elements | 1,201.0 | 309.0 | 3.89× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 920.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,100.0 | 3.91× faster |
| integer operator.matmul | 3 elements, int64 | 458.6 | 117.0 | 3.92× faster |
| broadcast shapes | 3 elements | 956.0 | 243.5 | 3.93× faster |
| dot | 1,024 elements | 802.6 | 204.3 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| integer true divide | 3 elements, int64 | 523.8 | 133.2 | 3.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 150.0 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.2 | 111.6 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.0 | 113.2 | 3.94× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,150.0 | 3.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.1 | 113.0 | 3.97× faster |
| broadcast shapes | 1,024 elements | 970.5 | 244.0 | 3.98× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 955.0 | 240.0 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 544.7 | 136.8 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 548.4 | 137.4 | 3.99× faster |
| rollaxis | 16 × 64 | 505.0 | 126.5 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.0 | 112.2 | 3.99× faster |
| rollaxis | 1 × 3 | 505.5 | 126.5 | 4.00× faster |
| identity | 2 × 2 | 1,183.0 | 296.0 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 548.0 | 137.1 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as left operand | 454.8 | 113.3 | 4.01× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 872.5 | 216.5 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 555.8 | 137.9 | 4.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,100.0 | 4.05× faster |
| squared length | 1,024 elements | 870.8 | 215.2 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,000.0 | 4.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,825.0 | 450.0 | 4.06× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 421.6 | 103.7 | 4.07× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,762.5 | 433.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 563.8 | 138.4 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 456.8 | 112.1 | 4.07× faster |
| Output reuse: var | 512 × 3, float64 | 15,015.0 | 3,680.0 | 4.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 564.5 | 138.2 | 4.08× faster |
| repeat | 1,024 elements | 1,868.0 | 457.0 | 4.09× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,545.0 | 3,064.5 | 4.09× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,616.0 | 14,793.0 | 4.10× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,448.5 | 4,256.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.0 | 1,730.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 439.4 | 106.7 | 4.12× faster |
| inner | 1,024 elements | 1,086.5 | 263.0 | 4.13× faster |
| integer divide | 3 elements, int64 | 520.9 | 126.0 | 4.13× faster |
| expand dims | 1,024 elements | 1,250.0 | 302.0 | 4.14× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,807.5 | 5,241.4 | 4.16× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 685.0 | 4.18× faster |
| 3D vector addition | existing row, tuple as right operand | 448.1 | 107.3 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| full | 3 elements | 482.0 | 115.0 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,897.5 | 12,351.0 | 4.20× faster |
| expand dims | 3 elements | 1,201.0 | 285.5 | 4.21× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 437.7 | 104.0 | 4.21× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,280.0 | 6,915.0 | 4.23× faster |
| 2D vector addition | existing row, tuple as left operand | 451.5 | 106.6 | 4.24× faster |
| broadcast to | 3 elements | 1,700.5 | 400.5 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 799.9 | 4.25× faster |
| Array protocol: iter | 1,024 int64 elements | 22,038.0 | 5,181.9 | 4.25× faster |
| interp.unordered | 3 elements | 561.5 | 131.5 | 4.27× faster |
| Arguments: var correction | 512 × 3, float64 | 15,075.0 | 3,530.0 | 4.27× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,300.0 | 6,860.0 | 4.27× faster |
| indices | 32 × 32 | 2,484.0 | 581.0 | 4.28× faster |
| full like | 3 elements | 603.5 | 140.5 | 4.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,995.0 | 930.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| array split | 3 elements | 3,881.0 | 900.0 | 4.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,365.0 | 3,560.0 | 4.32× faster |
| broadcast to | 1,024 elements | 1,746.0 | 404.5 | 4.32× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,130.0 | 3,495.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,726.5 | 6,374.5 | 4.35× faster |
| cumsum | 1,024 elements | 4,438.0 | 1,017.0 | 4.36× faster |
| interp | 3 elements | 561.5 | 128.5 | 4.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,000.0 | 1,600.0 | 4.38× faster |
| array split | 1,024 elements | 4,428.5 | 1,011.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,857.0 | 10,407.5 | 4.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 290.0 | 4.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,650.0 | 600.0 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 985.0 | 4.43× faster |
| unique: return index | 512 elements | 8,595.0 | 1,940.0 | 4.43× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,285.0 | 290.0 | 4.43× faster |
| inner | 3 elements | 485.5 | 109.5 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,100.0 | 4.45× faster |
| repeat | 3 elements | 639.5 | 143.0 | 4.47× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,405.0 | 5,870.0 | 4.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,510.0 | 780.0 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 540.0 | 119.8 | 4.51× faster |
| operator.matmul | 3 elements | 451.0 | 100.0 | 4.51× faster |
| split | 1,024 elements | 4,954.5 | 1,095.0 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 950.0 | 4.54× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 660.0 | 4.55× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 220.0 | 4.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 630.0 | 4.56× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 520.0 | 4.58× faster |
| meshgrid | two 3-element vectors | 7,372.0 | 1,610.0 | 4.58× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 510.0 | 4.59× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,850.0 | 4.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 1,030.0 | 4.59× faster |
| Output reuse: stack | 512 × 3, float64 | 4,700.0 | 1,020.0 | 4.61× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 180.0 | 4.61× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 320.0 | 4.62× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,030.0 | 870.0 | 4.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,270.0 | 5,870.0 | 4.65× faster |
| Output reuse: round | 8 × 3, float64 | 745.0 | 160.0 | 4.66× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,010.0 | 4.70× faster |
| argwhere | 1,024 elements | 3,649.7 | 775.4 | 4.71× faster |
| 2D vector cross product | pre-existing rows | 354.6 | 75.3 | 4.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,760.0 | 1,010.0 | 4.71× faster |
| split | 3 elements | 4,407.0 | 932.0 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,450.0 | 4.73× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,453.0 | 3,263.5 | 4.74× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,603.0 | 338.0 | 4.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 1,160.0 | 4.76× faster |
| 2D vector dot product | pre-existing rows | 370.3 | 77.2 | 4.80× faster |
| 3D vector dot product | pre-existing rows | 363.6 | 75.7 | 4.80× faster |
| Output reuse: take | 512 × 3, float64 | 2,070.0 | 430.0 | 4.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Array method: mean | 1,024 elements | 1,637.0 | 336.0 | 4.87× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,400.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 412.0 | 84.5 | 4.88× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 340.0 | 4.94× faster |
| dot | 3 elements | 363.8 | 73.4 | 4.96× faster |
| isneginf | 1,024 elements | 1,163.0 | 233.5 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,790.0 | 5.04× faster |
| degrees | 1,024 elements | 1,199.0 | 237.3 | 5.05× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 330.0 | 5.09× faster |
| prod | 1,024 elements | 2,262.0 | 444.0 | 5.09× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,657.0 | 6,592.0 | 5.11× faster |
| array | 1,024 elements | 19,779.0 | 3,846.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 415.5 | 80.0 | 5.19× faster |
| zeros like: dtype=int | 512 elements | 1,040.0 | 200.0 | 5.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,995.0 | 5,950.0 | 5.21× faster |
| interp | 1,024 elements | 3,351.5 | 643.0 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,730.0 | 330.0 | 5.24× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,196.5 | 1,179.5 | 5.25× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,198.5 | 227.5 | 5.27× faster |
| mean method: out | 512 × 4 × 3, float64 | 31,545.0 | 5,980.0 | 5.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 570.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,650.0 | 500.0 | 5.30× faster |
| determinant | 32 × 32 | 6,275.5 | 1,177.5 | 5.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 30,275.0 | 5,675.0 | 5.33× faster |
| linalg.det | 32 × 32 | 6,281.9 | 1,176.9 | 5.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| take | 3 elements | 712.5 | 133.0 | 5.36× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,265.0 | 5,635.0 | 5.37× faster |
| Array method: mean | 3 elements | 1,458.5 | 271.5 | 5.37× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 290.0 | 5.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 320.0 | 5.44× faster |
| rad2deg | 1,024 elements | 1,234.9 | 226.6 | 5.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,125.0 | 940.0 | 5.45× faster |
| Array protocol: contains | 1,024 int64 elements | 1,173.4 | 214.3 | 5.48× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 36,840.5 | 6,686.0 | 5.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 30,040.0 | 5,450.0 | 5.51× faster |
| cross | 1,024 × 3 | 17,172.0 | 3,100.4 | 5.54× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 30,190.0 | 5,450.0 | 5.54× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,689.5 | 1,206.5 | 5.54× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 340.0 | 5.62× faster |
| squared length | 3 elements | 397.2 | 70.7 | 5.62× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,265.0 | 580.0 | 5.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,935.0 | 5,140.0 | 5.63× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,975.0 | 5,140.0 | 5.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 225.0 | 5.64× faster |
| Output reuse: prod | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 150.0 | 5.67× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,795.0 | 490.0 | 5.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| Arguments: unique options | 512 elements | 17,640.0 | 3,020.0 | 5.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 470.0 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,815.0 | 2,870.0 | 5.86× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 440.0 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,796.5 | 642.0 | 5.91× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,394.0 | 4,794.0 | 5.92× faster |
| 2D vector squared length | pre-existing rows | 414.2 | 69.7 | 5.94× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,254.0 | 1,215.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| diagflat | 32 elements | 2,894.5 | 482.0 | 6.01× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,090.0 | 180.0 | 6.06× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,244.5 | 204.0 | 6.10× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,410.0 | 1,700.0 | 6.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,675.0 | 1,250.0 | 6.14× faster |
| zeros like | 1,024 elements | 928.0 | 151.1 | 6.14× faster |
| isclose | 1,024 elements | 10,857.5 | 1,767.0 | 6.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,695.0 | 1,740.0 | 6.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,720.0 | 1,730.0 | 6.20× faster |
| argmax | 3 elements | 818.0 | 132.0 | 6.20× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,365.0 | 220.0 | 6.20× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,139.5 | 183.5 | 6.21× faster |
| around | 3 elements | 772.5 | 124.0 | 6.23× faster |
| isposinf | 1,024 elements | 1,468.5 | 234.0 | 6.28× faster |
| 3D vector squared length | pre-existing rows | 445.9 | 70.6 | 6.32× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,460.0 | 2,430.0 | 6.36× faster |
| hstack | 3 elements | 928.0 | 145.8 | 6.36× faster |
| ones | 3 elements | 548.1 | 85.7 | 6.40× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,645.5 | 4,164.0 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,890.0 | 295.0 | 6.41× faster |
| linspace | 1,024 elements | 3,196.5 | 495.3 | 6.45× faster |
| random.uniform | 3 elements | 1,146.5 | 177.0 | 6.48× faster |
| outer | 3 elements | 1,135.0 | 175.0 | 6.49× faster |
| diagflat | 3 elements | 2,282.5 | 351.0 | 6.50× faster |
| isneginf | 3 elements | 841.5 | 129.0 | 6.52× faster |
| argsort | 3 elements, non-monotonic | 881.5 | 134.5 | 6.55× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| sum | 1,024 elements | 1,172.3 | 178.4 | 6.57× faster |
| ones like | 3 elements | 777.5 | 117.5 | 6.62× faster |
| searchsorted | 3 elements | 673.5 | 101.5 | 6.64× faster |
| argmin | 3 elements | 830.0 | 125.0 | 6.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| linspace: dtype=int64 | 8 samples | 3,465.0 | 510.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| ptp | 3 elements | 1,391.0 | 203.0 | 6.85× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 487.5 | 70.5 | 6.91× faster |
| unique: return index | 8 elements | 2,770.0 | 400.0 | 6.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,870.0 | 270.0 | 6.93× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| tile | 1,024 elements | 2,384.5 | 338.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,750.0 | 1,800.0 | 7.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| fabs | 1,024 elements | 2,163.5 | 303.5 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=float64 | 8 samples | 3,030.0 | 420.0 | 7.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 1,000.0 | 7.25× faster |
| cumsum | 3 elements | 1,079.0 | 148.5 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| round | 3 elements | 670.5 | 91.4 | 7.34× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,700.0 | 7.35× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| any | 3 elements | 1,219.5 | 163.0 | 7.48× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 140.0 | 7.50× faster |
| linspace: endpoint=False | 8 samples | 2,570.0 | 340.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| allclose | 1,024 elements | 13,116.0 | 1,717.0 | 7.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,326.5 | 173.0 | 7.67× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 360.0 | 7.78× faster |
| zeros like | 3 elements | 685.9 | 87.9 | 7.80× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,401.0 | 179.5 | 7.81× faster |
| linspace: dtype=bool | 8 samples | 3,280.0 | 420.0 | 7.81× faster |
| prod | 3 elements | 964.0 | 122.5 | 7.87× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,895.0 | 240.0 | 7.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,195.0 | 1,785.0 | 7.95× faster |
| isposinf | 3 elements | 1,027.0 | 129.0 | 7.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| any | 1,024 elements | 1,427.5 | 176.0 | 8.11× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,090.0 | 380.0 | 8.13× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,385.0 | 170.0 | 8.15× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,741.0 | 213.0 | 8.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 900.0 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 850.0 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: interp period | 8 elements | 5,940.0 | 715.0 | 8.31× faster |
| indices | 2 × 2 | 1,846.5 | 220.5 | 8.37× faster |
| interp.periodic | 3 elements | 5,875.0 | 697.0 | 8.43× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 440.0 | 52.0 | 8.46× faster |
| nansum | 1,024 elements, finite/NaN | 4,701.5 | 555.0 | 8.47× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 215.0 | 8.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 850.0 | 8.59× faster |
| squared distance | 3 elements | 629.2 | 73.0 | 8.62× faster |
| cumprod | 3 elements | 983.5 | 113.9 | 8.63× faster |
| amax | 3 elements | 924.9 | 107.1 | 8.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| var | 1,024 elements | 5,708.0 | 650.5 | 8.77× faster |
| mean | 1,024 elements | 1,905.5 | 216.5 | 8.80× faster |
| sum | 3 elements | 990.0 | 111.8 | 8.86× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,501.5 | 169.0 | 8.88× faster |
| amin | 3 elements | 970.3 | 108.2 | 8.97× faster |
| roll | 1,024 elements | 4,844.0 | 540.0 | 8.97× faster |
| 2D vector squared distance | pre-existing rows | 655.0 | 72.8 | 9.00× faster |
| std | 1,024 elements | 6,082.5 | 673.0 | 9.04× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,240.0 | 1,795.0 | 9.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,541.5 | 169.0 | 9.12× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 475.0 | 52.0 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector squared distance | pre-existing rows | 668.9 | 72.5 | 9.23× faster |
| 2D vector length (norm) | pre-existing rows | 766.8 | 82.4 | 9.31× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 520.0 | 9.42× faster |
| linalg.norm | 3 elements | 757.6 | 79.4 | 9.54× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 190.0 | 9.58× faster |
| 3D vector length (norm) | pre-existing rows | 772.1 | 79.9 | 9.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 3D vector distance | pre-existing rows | 1,089.8 | 112.1 | 9.72× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 180.0 | 9.78× faster |
| Output reuse: mean | 8 × 3, float64 | 2,380.0 | 240.0 | 9.92× faster |
| clip | 3 elements | 1,359.0 | 135.3 | 10.04× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,517.0 | 248.5 | 10.13× faster |
| 2D vector distance | pre-existing rows | 1,089.1 | 107.5 | 10.13× faster |
| distance | 3 elements | 1,060.0 | 104.3 | 10.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| interp.unordered | 1,024 elements | 47,978.5 | 4,673.5 | 10.27× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,985.0 | 582.0 | 10.28× faster |
| all | 3 elements | 1,147.9 | 110.2 | 10.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,846.5 | 1,890.0 | 10.50× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 475.0 | 10.57× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 600.0 | 10.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,435.0 | 780.0 | 10.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| mean | 3 elements | 1,658.0 | 152.0 | 10.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,750.0 | 159.0 | 11.01× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 650.0 | 11.08× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,664.0 | 145.0 | 11.48× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,369.5 | 1,658.0 | 11.68× faster |
| Output reuse: var | 8 × 3, float64 | 5,280.0 | 450.0 | 11.73× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: std | 8 × 3, float64 | 5,555.0 | 460.0 | 12.08× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,800.0 | 230.0 | 12.17× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,981.0 | 159.5 | 12.42× faster |
| random.randint | 3 elements | 2,804.5 | 224.0 | 12.52× faster |
| linalg.det | 3 × 3 | 1,551.9 | 121.0 | 12.83× faster |
| unique: axis=0, return counts | 512 × 2 | 140,940.0 | 10,960.0 | 12.86× faster |
| 3D vector normalization | pre-existing rows | 1,177.3 | 91.5 | 12.87× faster |
| linspace | 3 elements | 2,467.9 | 189.0 | 13.06× faster |
| normalize | 3 elements | 1,224.5 | 93.4 | 13.11× faster |
| 2D vector normalization | pre-existing rows | 1,175.8 | 89.6 | 13.12× faster |
| determinant | 3 × 3 | 1,563.2 | 116.5 | 13.42× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,225.0 | 910.0 | 13.43× faster |
| roll | 3 elements | 4,494.5 | 333.5 | 13.48× faster |
| unique: axis=0, return index | 512 × 2 | 144,470.0 | 10,510.0 | 13.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,380.0 | 11,240.0 | 13.91× faster |
| Arguments: unique equal nan | 8 elements | 4,965.0 | 355.0 | 13.99× faster |
| unique: return counts | 8 elements | 5,050.0 | 360.0 | 14.03× faster |
| argwhere | 3 elements | 1,551.2 | 108.9 | 14.24× faster |
| tile | 3 elements | 2,103.5 | 147.5 | 14.26× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,465.0 | 370.0 | 14.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,810.0 | 520.0 | 15.02× faster |
| Array protocol: contains | 3 int64 elements | 1,012.8 | 64.8 | 15.63× faster |
| nanmax | 3 elements, finite/NaN | 1,748.5 | 111.5 | 15.68× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,405.5 | 854.5 | 15.69× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,810.0 | 560.0 | 15.73× faster |
| nanmin | 3 elements, finite/NaN | 1,743.5 | 110.5 | 15.78× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,725.0 | 360.0 | 15.90× faster |
| Arguments: var correction | 8 × 3, float64 | 5,775.0 | 360.0 | 16.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,350.0 | 11,940.0 | 16.19× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 340.0 | 16.53× faster |
| Arguments: unique options | 8 elements | 8,880.0 | 530.0 | 16.75× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,995.0 | 1,425.0 | 16.84× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,940.0 | 530.0 | 16.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,380.0 | 310.0 | 17.35× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,880.5 | 165.0 | 17.46× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,840.5 | 667.0 | 17.75× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,746.0 | 209.0 | 17.92× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,964.0 | 205.5 | 19.29× faster |
| Arguments: std correction | 8 × 3, float64 | 7,110.0 | 350.0 | 20.31× faster |
| nansum | 3 elements, finite/NaN | 2,304.0 | 111.5 | 20.66× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,751.5 | 566.5 | 20.74× faster |
| unique | 3 elements | 5,000.0 | 209.5 | 23.87× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,400.0 | 660.0 | 29.39× faster |
| isclose | 3 elements | 8,625.5 | 277.0 | 31.14× faster |
| unique: axis=0, return index | 8 × 2 | 15,900.0 | 465.0 | 34.19× faster |
| std | 3 elements | 5,231.0 | 151.5 | 34.53× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,840.0 | 620.0 | 35.23× faster |
| unique: axis=0, return counts | 8 × 2 | 19,100.0 | 500.0 | 38.20× faster |
| var | 3 elements | 4,894.5 | 115.5 | 42.38× faster |
| allclose | 3 elements | 9,929.0 | 151.0 | 65.75× faster |
| cross | 3 elements | 11,694.0 | 95.6 | 122.32× faster |
| 3D vector cross product | pre-existing rows | 11,597.0 | 94.3 | 122.98× faster |
| Array protocol: repr | 3 int64 elements | 13,628.0 | 109.5 | 124.46× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,506.0 | 175.0 | 128.61× faster |
| coplanar | 4 points | 14,638.5 | 53.0 | 276.20× faster |
| coplanar | 1,024 points | 713,780.9 | 977.5 | 730.21× faster |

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
