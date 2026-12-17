# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 19:29 MST on **fluffy**

**4406 benchmark measurements** · **2203 NumPy comparisons**

nvarray faster than NumPy: **2146/2203**
Median nvarray vs NumPy: **2.21× faster** · Average nvarray vs NumPy: **3.78× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,805.0 | 43,149.0 | 3.66× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,794.0 | 34,172.5 | 2.90× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,077.0 | 28,519.0 | 2.57× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,282.5 | 5,814.0 | 2.55× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,468.0 | 33,767.5 | 2.33× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 15,379.5 | 34,613.5 | 2.25× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,101.0 | 8,071.0 | 1.58× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 416.5 | 630.5 | 1.51× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,258.5 | 7,506.0 | 1.43× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,356.0 | 7,610.5 | 1.42× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 400.5 | 567.5 | 1.42× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 427.0 | 600.0 | 1.41× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,689.0 | 12,051.5 | 1.39× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 418.5 | 578.5 | 1.38× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,900.0 | 14,614.0 | 1.34× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 337.5 | 422.5 | 1.25× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 355.0 | 439.0 | 1.24× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 334.0 | 412.5 | 1.24× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,601.0 | 18,968.0 | 1.22× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,431.5 | 15,105.0 | 1.22× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 330.0 | 400.5 | 1.21× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 349.5 | 422.5 | 1.21× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 548.0 | 660.5 | 1.21× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 351.0 | 422.5 | 1.20× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 11,093.0 | 12,845.0 | 1.16× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,142.5 | 203,839.5 | 1.15× slower |
| fmin.different **NumPy wins** | 1,024 elements | 482.0 | 552.5 | 1.15× slower |
| fmin **NumPy wins** | 1,024 elements | 515.0 | 588.0 | 1.14× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,494.5 | 24,430.5 | 1.14× slower |
| fmax **NumPy wins** | 1,024 elements | 495.5 | 562.5 | 1.14× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,283.5 | 25,158.5 | 1.13× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,723.5 | 11,937.0 | 1.11× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,771.0 | 16,018.5 | 1.08× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 15,046.5 | 16,237.5 | 1.08× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,197.0 | 1,268.5 | 1.06× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,221.5 | 188,253.0 | 1.05× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 220,968.0 | 230,588.0 | 1.04× slower |
| maximum **NumPy wins** | 1,024 elements | 430.4 | 448.1 | 1.04× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,087.5 | 7,355.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,597.0 | 23,274.5 | 1.03× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,696.5 | 5,837.5 | 1.02× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,830.0 | 5,970.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 67.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| divide **NumPy wins** | 1,024 elements | 453.2 | 462.3 | 1.02× slower |
| Array method: min **NumPy wins** | 1,024 elements | 481.4 | 489.6 | 1.02× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,771.5 | 5,846.0 | 1.01× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 11,025.0 | 11,130.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 67.5 | 1.01× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 6,055.5 | 6,096.0 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 6,041.0 | 6,075.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.2 | 56.3 | 1.00× slower |
| minimum **NumPy wins** | 1,024 elements | 455.6 | 456.0 | 1.00× slower |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,900.0 | 8,900.0 | same speed |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 860.0 | same speed |
| true divide | 1,024 elements | 456.8 | 456.2 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 16,000.0 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,809.0 | 5,763.0 | 1.01× faster |
| argmax | 1,024 elements | 1,135.5 | 1,126.0 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,733.5 | 8,654.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 19,800.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 12,550.0 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 11,750.0 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,717.0 | 8,604.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,850.0 | 1.02× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,767.0 | 8,632.0 | 1.02× faster |
| cos | 1,024 elements | 4,254.5 | 4,186.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,850.0 | 21,500.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,500.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 9,570.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 16,100.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,525.0 | 10,330.0 | 1.02× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,058.5 | 25,548.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 19,900.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,400.1 | 1.02× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 480.0 | 1.02× faster |
| sin | 1,024 elements | 3,951.1 | 3,869.3 | 1.02× faster |
| arctan2 | 1,024 elements | 8,395.0 | 8,221.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 7,410.0 | 1.02× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 450.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,900.0 | 1.02× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 208,678.5 | 203,991.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 21,700.0 | 1.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 840.0 | 1.02× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,206.3 | 1,177.1 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,300.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,800.0 | 1.03× faster |
| Array method: tolist | 3 elements | 129.2 | 125.8 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,355.0 | 7,160.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 6,040.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 6,250.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| log1p | 1,024 elements | 4,975.5 | 4,832.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 12,600.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,200.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 4,800.0 | 1.03× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,899.5 | 8,610.5 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,712.0 | 82,853.0 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,349.0 | 6,135.0 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,369.0 | 6,151.5 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 5,330.0 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,659.0 | 8,357.5 | 1.04× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,363.0 | 6,138.5 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,700.0 | 1.04× faster |
| sinh | 1,024 elements | 6,477.5 | 6,244.0 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,364.5 | 6,133.5 | 1.04× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,695.5 | 8,372.5 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,375.0 | 6,135.0 | 1.04× faster |
| log10 | 1,024 elements | 5,294.5 | 5,094.5 | 1.04× faster |
| Array method: max | 1,024 elements | 476.5 | 458.4 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 11,700.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,500.0 | 1.04× faster |
| arcsinh | 1,024 elements | 6,948.0 | 6,654.5 | 1.04× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 450.0 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,713.0 | 8,331.0 | 1.05× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,433.0 | 6,139.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 5,520.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,800.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,400.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,446.5 | 4,215.0 | 1.05× faster |
| arctan | 1,024 elements | 3,439.5 | 3,259.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,009.5 | 15,161.0 | 1.06× faster |
| arccos | 1,024 elements | 4,611.1 | 4,356.1 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,062.5 | 69,704.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 12,000.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,750.0 | 11,950.0 | 1.07× faster |
| tan | 1,024 elements | 4,612.1 | 4,317.4 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,600.0 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 8,500.0 | 1.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 8,499.9 | 1.07× faster |
| expm1 | 1,024 elements | 4,106.0 | 3,834.0 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 8,400.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 222.1 | 207.1 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.1 | 1.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,960.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: reshape | 1,024 elements | 167.8 | 155.3 | 1.08× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 425.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 10,800.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,800.0 | 1.08× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,479.0 | 3,204.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 101.0 | 92.8 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 9,000.0 | 1.09× faster |
| power | 1,024 elements | 6,799.3 | 6,193.2 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 5,605.0 | 1.10× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,783.5 | 17,886.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,705.5 | 3,311.5 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,250.0 | 6,450.0 | 1.12× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: transpose | 3 elements | 187.5 | 166.5 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,650.0 | 1.13× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,322.5 | 6,419.0 | 1.14× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,470.5 | 180,683.5 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,050.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| sin out | 512 elements | 2,360.0 | 2,060.0 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,716.0 | 51,219.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,700.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,097.5 | 64,433.5 | 1.15× faster |
| Output reuse: sqrt | 512 × 3, float64 | 795.0 | 690.0 | 1.15× faster |
| Arguments: bincount weights | 512 elements | 945.0 | 820.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,373.0 | 1,190.1 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,064.0 | 22,552.5 | 1.16× faster |
| bincount | 1,024 elements | 1,320.0 | 1,142.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 190.0 | 164.0 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 8,100.0 | 1.16× faster |
| pow | 1,024 elements | 6,806.5 | 5,862.8 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 277.5 | 238.7 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 8,690.0 | 1.17× faster |
| sqrt out | 512 elements | 480.0 | 410.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,100.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,100.0 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,700.0 | 1.19× faster |
| logical and | 1,024 elements | 780.0 | 655.7 | 1.19× faster |
| Output reuse: rint | 512 × 3, float64 | 465.0 | 390.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 246.0 | 206.0 | 1.19× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,479.0 | 11,252.5 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 4,000.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 390.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 4,370.0 | 1.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,975.5 | 4,116.5 | 1.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 8,100.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,725.0 | 81,297.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,969.5 | 4,078.0 | 1.22× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,171.0 | 6,689.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,700.0 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 153.5 | 125.5 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| zeros | 1,024 elements | 202.5 | 164.5 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| in-place power | 1,024 elements | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,220.0 | 1.25× faster |
| log2 | 1,024 elements | 3,690.5 | 2,941.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 365.0 | 1.26× faster |
| Array method: ravel | 3 elements | 119.9 | 95.1 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,300.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 119.8 | 95.0 | 1.26× faster |
| sqrt | 1,024 elements | 577.3 | 457.2 | 1.26× faster |
| right shift | 1,024 elements | 549.2 | 433.7 | 1.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 4,100.0 | 1.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 4,100.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,690.0 | 20,235.1 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,710.0 | 20,215.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,585.0 | 1.29× faster |
| ptp | 1,024 elements | 1,618.0 | 1,257.5 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 340.0 | 1.29× faster |
| unique | 1,024 elements | 8,230.0 | 6,355.7 | 1.29× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,694.0 | 3,617.5 | 1.30× faster |
| log | 1,024 elements | 3,692.5 | 2,840.5 | 1.30× faster |
| operator.right shift | 1,024 elements | 562.5 | 432.7 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,085.0 | 3,905.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,450.0 | 1.31× faster |
| floor | 1,024 elements | 362.8 | 277.4 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,410.0 | 20,190.0 | 1.31× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 323,335.1 | 247,169.6 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,480.0 | 20,175.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,550.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,200.0 | 1.32× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 970.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,400.0 | 1.32× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,225.0 | 1,680.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.5 | 1,013.6 | 1.33× faster |
| hypot | 1,024 elements | 4,259.0 | 3,208.8 | 1.33× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 48,296.0 | 36,372.0 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 970.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 8,450.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| empty | 1,024 elements | 148.7 | 111.5 | 1.33× faster |
| exp | 1,024 elements | 3,412.0 | 2,554.0 | 1.34× faster |
| nvarray | 3 elements | 129.4 | 96.8 | 1.34× faster |
| random.rand | 1,024 elements | 3,854.0 | 2,879.5 | 1.34× faster |
| integer negative | 1,024 elements, int64 | 364.8 | 272.5 | 1.34× faster |
| abs | 1,024 elements | 390.7 | 291.6 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,750.0 | 2,050.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,800.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,635.0 | 21,310.0 | 1.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,450.0 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,400.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| ceil | 1,024 elements | 375.4 | 277.4 | 1.35× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 310.0 | 1.35× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 280.0 | 1.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 351.5 | 257.5 | 1.37× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 670.0 | 490.0 | 1.37× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 353.0 | 258.0 | 1.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,660.0 | 20,210.1 | 1.37× faster |
| Array method: reshape | 3 elements | 175.6 | 127.9 | 1.37× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,406.5 | 1,752.5 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| negative | 1,024 elements | 373.2 | 271.1 | 1.38× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 840.0 | 610.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| isinf | 1,024 elements | 395.0 | 286.5 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 650.0 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 2,590.0 | 1.39× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 245.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,030.0 | 9,370.0 | 1.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,170.0 | 20,250.0 | 1.39× faster |
| Column-major output: add | 16 × 8, float64, transposed | 360.0 | 258.5 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,095.0 | 9,385.0 | 1.40× faster |
| count nonzero | 1,024 elements | 505.5 | 362.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 699.9 | 500.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 400.0 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,717.8 | 1,936.4 | 1.40× faster |
| nvarray | 1,024 elements | 203.4 | 144.9 | 1.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 740.0 | 1.41× faster |
| add | 1,024 elements | 439.9 | 312.6 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| trunc | 1,024 elements | 428.5 | 303.5 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 8,000.0 | 1.41× faster |
| isnan | 1,024 elements | 398.0 | 281.5 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,050.0 | 1.41× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 8,100.0 | 1.42× faster |
| Output reuse: clip | 512 × 3, float64 | 1,870.0 | 1,315.0 | 1.42× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 675.0 | 1.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 660.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 8,000.0 | 1.43× faster |
| isfinite | 1,024 elements | 388.5 | 272.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,094.5 | 1,461.0 | 1.43× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 341.0 | 237.5 | 1.44× faster |
| empty | 3 elements | 123.5 | 86.0 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,512.0 | 7,318.5 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,181.1 | 822.1 | 1.44× faster |
| multiply | 1,024 elements | 449.1 | 311.6 | 1.44× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 344.5 | 239.0 | 1.44× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 345.5 | 239.5 | 1.44× faster |
| integer operator.negative | 1,024 elements, int64 | 384.9 | 266.7 | 1.44× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 344.0 | 238.0 | 1.45× faster |
| zeros | 3 elements | 129.1 | 89.1 | 1.45× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 343.5 | 237.0 | 1.45× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,577.0 | 1,086.5 | 1.45× faster |
| Column-major output: less | 16 × 8, float64, transposed | 347.0 | 239.0 | 1.45× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 460,989.1 | 317,184.6 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 550.0 | 1.45× faster |
| logical xor | 1,024 elements | 901.9 | 619.7 | 1.46× faster |
| subtract | 1,024 elements | 431.0 | 296.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,300.0 | 1.46× faster |
| integer greater | 1,024 elements, int64 | 399.4 | 274.1 | 1.46× faster |
| Column-major output: add | 16 × 8, int64, transposed | 355.5 | 243.5 | 1.46× faster |
| Output reuse: arctan | 8 × 3, float64 | 365.0 | 250.0 | 1.46× faster |
| absolute | 1,024 elements | 389.8 | 266.8 | 1.46× faster |
| Array method: astype | 1,024 elements | 450.0 | 307.3 | 1.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 730.0 | 1.47× faster |
| logical not | 1,024 elements | 674.4 | 458.8 | 1.47× faster |
| equal | 1,024 elements | 401.9 | 272.8 | 1.47× faster |
| square | 1,024 elements | 433.5 | 294.0 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,215.3 | 823.7 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 358.0 | 242.0 | 1.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,980.0 | 9,445.0 | 1.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 560.0 | 1.48× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 364.0 | 245.5 | 1.48× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 580.0 | 1.48× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 361.0 | 243.0 | 1.49× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 410.0 | 1.49× faster |
| greater | 1,024 elements | 408.7 | 274.4 | 1.49× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 495.5 | 332.0 | 1.49× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 848.0 | 568.0 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 435.0 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,855.0 | 3,910.0 | 1.50× faster |
| integer remainder | 1,024 elements, int64 | 1,715.6 | 1,145.5 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,908.4 | 1,273.3 | 1.50× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,491.5 | 3,663.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| divmod | 1,024 elements | 5,451.1 | 3,634.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 2,022.3 | 1,347.5 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,325.0 | 1.50× faster |
| integer mod | 1,024 elements, int64 | 1,633.3 | 1,085.5 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,860.0 | 5,200.0 | 1.51× faster |
| integer less equal | 1,024 elements, int64 | 396.6 | 261.8 | 1.51× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 224.5 | 148.0 | 1.52× faster |
| array | 3 elements | 216.2 | 142.5 | 1.52× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,296.0 | 3,490.5 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,740.0 | 20,215.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,835.0 | 3,830.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 7,800.0 | 1.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,920.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 810.0 | 1.53× faster |
| mod | 3 elements | 261.2 | 170.4 | 1.53× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 4,650.0 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 459.5 | 299.3 | 1.54× faster |
| integer less | 1,024 elements, int64 | 400.0 | 260.5 | 1.54× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,840.0 | 4,450.0 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| less | 1,024 elements | 402.9 | 261.3 | 1.54× faster |
| subtract | 3 elements | 242.6 | 157.2 | 1.54× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 369.0 | 239.0 | 1.54× faster |
| multiply | 3 elements | 246.7 | 159.7 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,050.0 | 7,800.0 | 1.54× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 376,459.1 | 243,428.6 | 1.55× faster |
| remainder | 3 elements | 250.4 | 161.3 | 1.55× faster |
| radians | 3 elements | 213.7 | 137.6 | 1.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 855.0 | 550.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,300.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 405.5 | 260.6 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 7,900.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,500.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,600.1 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| greater equal | 1,024 elements | 407.6 | 261.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| pow | 3 elements | 257.4 | 164.7 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| power | 3 elements | 258.8 | 165.3 | 1.57× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 555.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 699.9 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 699.9 | 1.57× faster |
| sign | 1,024 elements | 736.1 | 468.3 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 408.1 | 259.6 | 1.57× faster |
| Array protocol: unpickle | 3 int64 elements | 2,435.2 | 1,543.5 | 1.58× faster |
| less equal | 1,024 elements | 411.3 | 260.5 | 1.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,850.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 6,900.0 | 1.58× faster |
| rint | 1,024 elements | 452.0 | 286.0 | 1.58× faster |
| integer add | 1,024 elements, int64 | 477.6 | 302.1 | 1.58× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,389.0 | 10,366.5 | 1.58× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 240.0 | 1.58× faster |
| squared length | 16,384 values, stepped bool | 5,164.5 | 3,259.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,300.0 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 417.0 | 262.6 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| random.seed | seed value | 1,549.5 | 973.5 | 1.59× faster |
| iterable | 3 elements | 115.5 | 72.5 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,900.0 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 970.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 799.9 | 500.0 | 1.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,217.5 | 1,385.5 | 1.60× faster |
| operator.xor | 1,024 elements | 485.4 | 303.0 | 1.60× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 483,913.6 | 301,974.1 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 6,300.0 | 1.60× faster |
| integer multiply | 1,024 elements, int64 | 607.0 | 378.5 | 1.60× faster |
| iterable | 1,024 elements | 118.0 | 73.5 | 1.61× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 867.0 | 540.0 | 1.61× faster |
| left shift | 1,024 elements | 533.3 | 332.0 | 1.61× faster |
| invert | 1,024 elements | 461.5 | 287.2 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 313.4 | 194.3 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| add | 3 elements | 261.3 | 161.1 | 1.62× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,731.8 | 1,067.5 | 1.62× faster |
| round.decimals | 1,024 elements | 2,256.5 | 1,390.0 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,066.0 | 3,736.5 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,740.0 | 1.63× faster |
| remainder | 1,024 elements | 4,906.4 | 3,007.4 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 424.1 | 259.8 | 1.63× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 490.0 | 1.63× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 735.0 | 1.63× faster |
| deg2rad | 3 elements | 223.2 | 136.5 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 440.1 | 268.2 | 1.64× faster |
| integer operator.add | 1,024 elements, int64 | 485.1 | 295.6 | 1.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 445.7 | 271.0 | 1.64× faster |
| Array method: copy | 3 elements | 178.3 | 108.3 | 1.65× faster |
| Array method: all | 1,024 elements | 825.4 | 501.3 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| trunc | 3 elements | 235.0 | 142.5 | 1.65× faster |
| integer abs | 1,024 elements, int64 | 464.0 | 281.3 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,900.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,900.0 | 1.65× faster |
| bitwise not | 1,024 elements | 449.9 | 272.1 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| random.uniform | 1,024 elements | 4,865.5 | 2,939.5 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,200.0 | 1.66× faster |
| integer operator.invert | 1,024 elements, int64 | 466.4 | 280.4 | 1.66× faster |
| operator.left shift | 1,024 elements | 527.5 | 316.8 | 1.67× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.8 | 158.4 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 599.9 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 264.3 | 158.1 | 1.67× faster |
| bitwise invert | 1,024 elements | 454.1 | 271.3 | 1.67× faster |
| Array method: flatten | 1,024 elements | 325.9 | 194.5 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| fabs | 3 elements | 236.5 | 141.0 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,550.0 | 1.68× faster |
| 2D vector addition | pre-existing rows | 264.7 | 157.8 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 456.0 | 271.8 | 1.68× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,350.0 | 1,400.0 | 1.68× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 500.0 | 1.68× faster |
| 3D vector subtraction | pre-existing rows | 264.7 | 157.4 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| bitwise and | 1,024 elements | 515.3 | 306.3 | 1.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 1,430.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,396.5 | 13,221.5 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 720.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,300.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| floor divide | 1,024 elements | 5,078.8 | 2,989.2 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 462.9 | 272.2 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Array method: flatten | 3 elements | 184.3 | 107.9 | 1.71× faster |
| mod | 1,024 elements | 5,148.5 | 3,006.8 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 634.1 | 370.2 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 699.9 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 2,300.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| not equal | 1,024 elements | 450.8 | 261.8 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,800.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,120.0 | 1.72× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,031.0 | 3,499.0 | 1.72× faster |
| vecdot | 1,024 elements | 851.5 | 494.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 516.5 | 298.9 | 1.73× faster |
| take | 1,024 elements | 1,444.5 | 834.5 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| 3D vector addition | pre-existing rows | 264.1 | 152.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 2,100.0 | 1.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 263.3 | 151.2 | 1.74× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 350.0 | 1.74× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 454.2 | 259.2 | 1.75× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 729.0 | 416.0 | 1.75× faster |
| bitwise or | 1,024 elements | 510.2 | 290.7 | 1.76× faster |
| integer operator.absolute | 1,024 elements, int64 | 462.8 | 263.5 | 1.76× faster |
| isclose | 128 × 128, strided float64, broadcast column | 45,474.0 | 25,890.5 | 1.76× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,250.1 | 1,280.0 | 1.76× faster |
| square | 3 elements | 236.5 | 134.5 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 439.6 | 249.9 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| logical or | 1,024 elements | 748.3 | 423.2 | 1.77× faster |
| degrees | 3 elements | 226.2 | 127.9 | 1.77× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 515.1 | 291.2 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,547.0 | 2,004.0 | 1.77× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,050.0 | 1.77× faster |
| rad2deg | 3 elements | 214.7 | 121.2 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| fmax | 3 elements | 265.0 | 149.0 | 1.78× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 503,096.6 | 282,816.6 | 1.78× faster |
| count nonzero | 16,384 values, packed bool | 818.0 | 459.0 | 1.78× faster |
| fmin | 3 elements | 283.0 | 158.5 | 1.79× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 521.8 | 292.2 | 1.79× faster |
| fromiter | 3 elements | 436.5 | 244.0 | 1.79× faster |
| operator.divmod | 3 elements | 576.2 | 320.3 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,455.6 | 2,476.3 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 899.9 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,717.5 | 6,507.5 | 1.80× faster |
| allclose | 128 × 128, strided float64, broadcast column | 46,729.0 | 25,940.5 | 1.80× faster |
| empty like | 3 elements | 205.5 | 114.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,050.0 | 1.80× faster |
| floor divide | 3 elements | 261.9 | 145.1 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 6,800.0 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 6,800.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,133.0 | 4,480.5 | 1.82× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,011.5 | 2,757.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,750.0 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,550.0 | 6,900.0 | 1.82× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 26,603.0 | 14,613.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| frombuffer.writable | 3 elements | 183.5 | 100.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 6,900.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 405.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.1 | 260.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 6,000.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 599.9 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 447.3 | 243.7 | 1.84× faster |
| true divide | 3 elements | 235.7 | 128.4 | 1.84× faster |
| integer multiply | 3 elements, int64 | 251.5 | 136.9 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,550.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 2,200.0 | 1.84× faster |
| divide | 3 elements | 239.9 | 130.3 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,700.0 | 1.84× faster |
| Output reuse: abs | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| isfinite | 3 elements | 243.5 | 132.0 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| log10 | 3 elements | 243.0 | 131.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,400.0 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| frombuffer.writable | 1,024 elements | 185.5 | 100.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| ndim | 3 elements | 169.0 | 91.0 | 1.86× faster |
| ndim | 1,024 elements | 169.0 | 91.0 | 1.86× faster |
| integer subtract | 3 elements, int64 | 255.0 | 137.1 | 1.86× faster |
| bitwise xor | 3 elements | 241.5 | 129.8 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 220.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| isinf | 3 elements | 240.0 | 128.5 | 1.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 540.0 | 289.0 | 1.87× faster |
| concatenate | 1,024 elements | 737.5 | 394.5 | 1.87× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| signbit | 3 elements | 235.5 | 125.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,750.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| integer divmod | 3 elements, int64 | 544.9 | 288.9 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 3,150.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| logical or | 3 elements | 248.7 | 131.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,850.0 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 650.0 | 1.89× faster |
| signbit | 1,024 elements | 372.0 | 196.5 | 1.89× faster |
| expm1 | 3 elements | 251.0 | 132.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,950.0 | 1.90× faster |
| logical xor | 3 elements | 249.9 | 131.6 | 1.90× faster |
| integer add | 3 elements, int64 | 253.9 | 133.7 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| arcsinh | 3 elements | 293.0 | 154.0 | 1.90× faster |
| exp | 3 elements | 247.5 | 130.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 315.0 | 1.90× faster |
| arctan | 3 elements | 238.5 | 125.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| integer divide | 1,024 elements, int64 | 1,212.5 | 634.8 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,700.0 | 1.91× faster |
| isnan | 3 elements | 250.5 | 131.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 250.0 | 1.92× faster |
| log1p | 3 elements | 246.0 | 128.0 | 1.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,900.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| arctan2 | 3 elements | 269.5 | 139.6 | 1.93× faster |
| concatenate | 3 elements | 407.5 | 211.0 | 1.93× faster |
| 2D vector component-wise division | pre-existing rows | 258.5 | 133.6 | 1.93× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Array method: astype | 3 elements | 226.7 | 117.1 | 1.94× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 315.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| arcsin | 3 elements | 260.0 | 134.0 | 1.94× faster |
| integer power | 1,024 elements, int64 | 1,507.5 | 776.9 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,235.9 | 636.9 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,692.5 | 6,523.5 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,800.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 246.5 | 126.5 | 1.95× faster |
| unique: return counts | 512 elements | 7,520.0 | 3,850.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,594.7 | 815.5 | 1.96× faster |
| log2 | 3 elements | 242.0 | 123.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,800.0 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.5 | 190.5 | 1.97× faster |
| Output reuse: signbit | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,700.0 | 1.97× faster |
| sinh | 3 elements | 271.0 | 137.5 | 1.97× faster |
| log | 3 elements | 241.5 | 122.5 | 1.97× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 415.0 | 210.0 | 1.98× faster |
| linalg.norm | 1,024 elements | 1,180.2 | 597.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,500.0 | 1.98× faster |
| logical and | 3 elements | 261.3 | 131.8 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,850.0 | 1.98× faster |
| arccos | 3 elements | 220.9 | 111.4 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,251.8 | 630.6 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 240.8 | 121.3 | 1.99× faster |
| normalize | 1,024 elements | 1,860.8 | 935.2 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,965.8 | 1,991.4 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,550.0 | 2.00× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 510.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| integer pow | 3 elements, int64 | 251.6 | 125.7 | 2.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,715.0 | 14,345.0 | 2.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 725.0 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,560.3 | 773.8 | 2.02× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 470.0 | 2.02× faster |
| ceil | 3 elements | 216.5 | 107.0 | 2.02× faster |
| integer power | 3 elements, int64 | 256.0 | 126.3 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,600.0 | 2.03× faster |
| logical not | 3 elements | 226.4 | 111.4 | 2.03× faster |
| fmin.different | 3 elements | 250.5 | 123.0 | 2.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,885.0 | 3,370.0 | 2.04× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,225.0 | 14,280.1 | 2.05× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,497.0 | 1,707.5 | 2.05× faster |
| integer less | 3 elements, int64 | 254.5 | 124.2 | 2.05× faster |
| hypot | 3 elements | 245.8 | 119.9 | 2.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,805.0 | 880.0 | 2.05× faster |
| column stack | 1,024 elements | 1,727.5 | 842.0 | 2.05× faster |
| integer less equal | 3 elements, int64 | 241.7 | 117.8 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,900.0 | 2.05× faster |
| tan | 3 elements | 218.6 | 106.4 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 272.3 | 132.5 | 2.06× faster |
| sign | 3 elements | 221.2 | 107.5 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| left shift | 3 elements | 243.5 | 118.0 | 2.06× faster |
| integer not equal | 3 elements, int64 | 243.5 | 118.0 | 2.06× faster |
| sin | 3 elements | 219.5 | 106.3 | 2.06× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 497.0 | 240.0 | 2.07× faster |
| copy | 3 elements | 319.0 | 154.0 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 265.4 | 128.1 | 2.07× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,195.0 | 15,035.0 | 2.07× faster |
| equal | 3 elements | 261.3 | 125.9 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 256.8 | 123.6 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| integer operator.add | 3 elements, int64 | 268.9 | 128.9 | 2.09× faster |
| bitwise or | 3 elements | 255.8 | 122.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| greater equal | 3 elements | 260.3 | 124.3 | 2.09× faster |
| floor | 3 elements | 226.6 | 108.2 | 2.09× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 530.0 | 2.09× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,502.0 | 1,194.5 | 2.09× faster |
| empty like | 1,024 elements | 236.0 | 112.5 | 2.10× faster |
| where | 1,024 elements | 1,069.0 | 509.1 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| right shift | 3 elements | 252.2 | 119.8 | 2.11× faster |
| greater | 3 elements | 248.5 | 117.9 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,200.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,200.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| integer equal | 3 elements, int64 | 253.0 | 119.5 | 2.12× faster |
| cos | 3 elements | 220.7 | 104.2 | 2.12× faster |
| less equal | 3 elements | 251.3 | 118.6 | 2.12× faster |
| integer mod | 3 elements, int64 | 243.7 | 114.9 | 2.12× faster |
| integer remainder | 3 elements, int64 | 243.0 | 114.4 | 2.12× faster |
| in-place left shift | 3 elements | 850.0 | 400.0 | 2.12× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 693.0 | 326.0 | 2.13× faster |
| integer operator.subtract | 3 elements, int64 | 271.4 | 127.6 | 2.13× faster |
| invert | 3 elements | 219.1 | 102.8 | 2.13× faster |
| isscalar | 1,024 elements | 563.5 | 264.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 5,900.0 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 7,300.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 893.5 | 416.5 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 385.2 | 179.3 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 260.4 | 120.9 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 426.5 | 198.0 | 2.15× faster |
| integer minimum | 3 elements, int64 | 241.7 | 112.2 | 2.15× faster |
| isscalar | 3 elements | 557.5 | 258.5 | 2.16× faster |
| copy | 1,024 elements | 526.5 | 244.0 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 6,900.0 | 2.16× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,443.0 | 7,141.0 | 2.16× faster |
| bitwise not | 3 elements | 220.0 | 101.7 | 2.16× faster |
| bitwise and | 3 elements | 274.9 | 126.9 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| operator.floordiv | 3 elements | 276.3 | 127.3 | 2.17× faster |
| less | 3 elements | 261.6 | 120.5 | 2.17× faster |
| minimum | 3 elements | 244.1 | 112.4 | 2.17× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,534.5 | 706.5 | 2.17× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,789.5 | 21,541.0 | 2.17× faster |
| squared length | 16,384 values, packed bool | 819.5 | 377.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,600.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,400.0 | 2.18× faster |
| rint | 3 elements | 248.5 | 114.0 | 2.18× faster |
| 2D vector absolute value | pre-existing rows | 218.7 | 99.8 | 2.19× faster |
| size | 3 elements | 206.0 | 94.0 | 2.19× faster |
| integer greater | 3 elements, int64 | 255.8 | 116.7 | 2.19× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 993.0 | 453.0 | 2.19× faster |
| integer negative | 3 elements, int64 | 223.4 | 101.9 | 2.19× faster |
| frombuffer.offset | 3 elements | 415.5 | 189.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| not equal | 3 elements | 259.9 | 118.0 | 2.20× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,610.0 | 730.0 | 2.21× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,550.0 | 14,300.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,300.0 | 2.21× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 409.5 | 185.5 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 5,700.0 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.4 | 125.1 | 2.22× faster |
| integer absolute | 3 elements, int64 | 219.4 | 98.9 | 2.22× faster |
| 3D vector absolute value | pre-existing rows | 220.8 | 99.5 | 2.22× faster |
| operator.right shift | 3 elements | 266.3 | 120.0 | 2.22× faster |
| reshape | 1,024 elements | 540.5 | 243.5 | 2.22× faster |
| abs | 3 elements | 220.6 | 99.3 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| operator.xor | 3 elements | 269.1 | 120.9 | 2.23× faster |
| size | 1,024 elements | 206.0 | 92.5 | 2.23× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,099.0 | 942.0 | 2.23× faster |
| integer abs | 3 elements, int64 | 220.8 | 99.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 436.0 | 194.5 | 2.24× faster |
| integer maximum | 3 elements, int64 | 251.5 | 112.1 | 2.24× faster |
| sqrt | 3 elements | 220.7 | 98.3 | 2.25× faster |
| positive | 3 elements | 216.7 | 96.4 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.8 | 125.3 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 885.0 | 2.26× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 275.5 | 121.7 | 2.26× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,310.1 | 3,225.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| bitwise invert | 3 elements | 232.7 | 102.1 | 2.28× faster |
| copysign | 3 elements | 272.5 | 119.5 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 274.8 | 120.4 | 2.28× faster |
| negative | 3 elements | 229.4 | 100.3 | 2.29× faster |
| atleast 1d | 1,024 elements | 202.5 | 88.5 | 2.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 920.0 | 2.29× faster |
| arange | 3 elements | 268.2 | 116.8 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 266.0 | 115.8 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,300.0 | 2.30× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 403.0 | 175.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 442.0 | 191.9 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 267.3 | 115.9 | 2.31× faster |
| integer operator.negative | 3 elements, int64 | 239.7 | 103.9 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| column stack | 3 elements | 1,125.0 | 487.5 | 2.31× faster |
| maximum | 3 elements | 260.1 | 112.7 | 2.31× faster |
| atleast 1d | 3 elements | 203.5 | 88.0 | 2.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| result type | 1,024 elements | 167.7 | 72.4 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,025.0 | 440.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.0 | 450.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.5 | 1,200.0 | 2.33× faster |
| integer positive | 3 elements, int64 | 230.5 | 98.7 | 2.34× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 387.5 | 165.0 | 2.35× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,656.5 | 3,253.5 | 2.35× faster |
| 3D vector unary plus | pre-existing rows | 233.7 | 99.2 | 2.36× faster |
| absolute | 3 elements | 233.5 | 99.0 | 2.36× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 728.0 | 308.5 | 2.36× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,595.0 | 675.0 | 2.36× faster |
| operator.left shift | 3 elements | 281.3 | 118.9 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.less | 3 elements, int64 | 276.2 | 116.5 | 2.37× faster |
| bincount | 3 elements | 263.5 | 111.0 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| frombuffer | 3 elements | 219.0 | 92.0 | 2.38× faster |
| integer operator.not equal | 3 elements, int64 | 278.5 | 116.8 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,247.0 | 1,361.5 | 2.38× faster |
| integer operator.invert | 3 elements, int64 | 238.1 | 99.8 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 335.0 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| reshape | 3 elements | 530.5 | 222.0 | 2.39× faster |
| atleast 2d | 1,024 elements | 380.0 | 159.0 | 2.39× faster |
| frombuffer | 1,024 elements | 219.0 | 91.5 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,950.0 | 1,650.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: fmin | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 499.9 | 2.40× faster |
| copysign | 1,024 elements | 797.0 | 331.5 | 2.40× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 579.0 | 240.5 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 278.8 | 115.7 | 2.41× faster |
| atleast 2d | 3 elements | 384.5 | 159.5 | 2.41× faster |
| vstack | 1,024 elements | 1,701.0 | 705.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,000.0 | 2.41× faster |
| result type | 3 elements | 166.3 | 68.9 | 2.41× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 986.0 | 408.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: unique equal nan | 512 elements | 6,960.0 | 2,870.0 | 2.43× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 470.0 | 2.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Array method: min | 3 elements | 367.8 | 150.8 | 2.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 705.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,460.0 | 2.45× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 715.0 | 2.45× faster |
| diag | 32 elements | 970.0 | 396.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 4,100.0 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,550.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,690.5 | 3,952.5 | 2.45× faster |
| Array method: max | 3 elements | 369.4 | 150.5 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| Array method: prod | 3 elements | 448.0 | 182.0 | 2.46× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,448.5 | 5,852.5 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 790.0 | 318.5 | 2.48× faster |
| 2D vector unary plus | pre-existing rows | 244.9 | 98.7 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 474.9 | 190.9 | 2.49× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,420.0 | 970.0 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 238.8 | 95.7 | 2.50× faster |
| nanmax | 1,024 elements, finite/NaN | 1,937.0 | 775.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 999.9 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 799.9 | 2.50× faster |
| unravel index | 3 elements | 557.0 | 222.5 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 239.6 | 95.5 | 2.51× faster |
| amin | 1,024 elements | 1,041.2 | 414.2 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 330.0 | 2.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,945.0 | 770.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,065.0 | 420.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| argmin | 1,024 elements | 1,187.5 | 467.0 | 2.54× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,997.0 | 1,963.5 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| vstack | 3 elements | 1,243.0 | 488.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D vector negation | pre-existing rows | 238.4 | 93.0 | 2.56× faster |
| nanmin | 1,024 elements, finite/NaN | 1,929.0 | 752.0 | 2.57× faster |
| unravel index | 1,024 elements | 1,914.0 | 745.0 | 2.57× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,670.0 | 650.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: round | 512 × 3, float64 | 1,005.0 | 390.0 | 2.58× faster |
| bool | scalar 3 | 183.0 | 71.0 | 2.58× faster |
| diag | 3 elements | 745.0 | 288.5 | 2.58× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,440.0 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 4,105.0 | 1,580.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| round.decimals | 3 elements | 1,618.5 | 622.5 | 2.60× faster |
| around.decimals | 3 elements | 1,701.5 | 654.0 | 2.60× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,386.5 | 38,795.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,700.0 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| amax | 1,024 elements | 1,079.9 | 411.2 | 2.63× faster |
| diagonal | 1 × 3 | 491.5 | 187.0 | 2.63× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| shape | 3 elements | 195.0 | 74.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| bool | scalar 1,024 | 188.5 | 71.5 | 2.64× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 500.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| shape | 1,024 elements | 194.5 | 73.5 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,045.0 | 2.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 810.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,350.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 450.0 | 2.67× faster |
| divmod | 3 elements | 561.1 | 210.4 | 2.67× faster |
| 3D vector negation | pre-existing rows | 247.7 | 92.8 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,065.0 | 6,390.0 | 2.67× faster |
| full | 1,024 elements | 748.0 | 280.0 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 845.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,700.0 | 2.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| nonzero | 3 elements | 414.5 | 154.5 | 2.68× faster |
| interp.periodic | 1,024 elements | 26,150.0 | 9,746.0 | 2.68× faster |
| array equiv | 1,024 elements | 1,352.5 | 503.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| eye | 32 × 32 | 1,002.5 | 371.0 | 2.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,600.0 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,950.0 | 715.0 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 710.0 | 2.73× faster |
| eye | 2 × 2 | 743.5 | 272.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 420.0 | 2.74× faster |
| ones | 1,024 elements | 781.4 | 285.3 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,500.0 | 2.74× faster |
| diagonal | 32 × 32 | 512.5 | 187.0 | 2.74× faster |
| Output reuse: sum | 512 × 3, float64 | 4,715.0 | 1,720.0 | 2.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,250.0 | 4,800.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,600.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 297.5 | 107.5 | 2.77× faster |
| stack | 1,024 elements | 1,742.1 | 629.4 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| array equal | 1,024 elements | 1,141.0 | 410.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,731.5 | 6,006.0 | 2.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 165.0 | 2.79× faster |
| Array method: any | 3 elements | 723.5 | 259.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,150.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 405.0 | 145.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 750.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,305.0 | 820.0 | 2.81× faster |
| outer | 1,024 elements | 6,464.5 | 2,299.5 | 2.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| array equiv | 3 elements | 1,049.5 | 372.5 | 2.82× faster |
| transpose | 1 × 3 | 317.5 | 112.5 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,179.5 | 6,066.5 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| clip | 1,024 elements | 1,740.5 | 611.6 | 2.85× faster |
| count nonzero | 3 elements | 222.0 | 78.0 | 2.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 165.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,130.0 | 1,440.0 | 2.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 630.0 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| squared distance | 1,024 elements | 1,330.1 | 462.4 | 2.88× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,659.5 | 576.5 | 2.88× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 580.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,250.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| sort | 3 elements, non-monotonic | 598.5 | 206.0 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 485.0 | 2.91× faster |
| full like | 1,024 elements | 875.5 | 300.5 | 2.91× faster |
| stack | 3 elements | 1,297.6 | 445.1 | 2.92× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,100.0 | 720.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,800.0 | 2.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 770.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| random.randint | 1,024 elements | 8,826.5 | 3,012.5 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| flip | 3 elements | 370.5 | 126.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 950.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 950.0 | 2.95× faster |
| flip | 1,024 elements | 371.5 | 126.0 | 2.95× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,264.0 | 1,105.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 2,400.0 | 2.96× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,083.5 | 1,040.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 290.0 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,970.0 | 5,030.0 | 2.98× faster |
| intp | scalar 3 | 211.5 | 71.0 | 2.98× faster |
| all | 1,024 elements | 1,329.8 | 446.1 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,600.0 | 2.99× faster |
| Output reuse: std | 512 × 3, float64 | 14,795.0 | 4,950.0 | 2.99× faster |
| Arguments: std correction | 512 × 3, float64 | 14,885.0 | 4,975.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 699.9 | 3.00× faster |
| arange | 1,024 elements | 620.4 | 206.6 | 3.00× faster |
| Array method: sum | 1,024 elements | 523.0 | 174.0 | 3.01× faster |
| Array protocol: iter | 3 int64 elements | 444.6 | 147.7 | 3.01× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,090.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| intp | scalar 1,024 | 214.0 | 70.5 | 3.04× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 270.0 | 3.04× faster |
| int64 | scalar 1,024 | 213.5 | 70.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,300.0 | 3,700.0 | 3.05× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 135.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,000.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 5,000.0 | 3.06× faster |
| Arguments: interp period | 512 elements | 9,870.1 | 3,220.0 | 3.07× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,684.5 | 549.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| trace | 32 × 32 | 766.5 | 249.0 | 3.08× faster |
| Arguments: index range | 8 × 3, float64 | 1,510.0 | 490.0 | 3.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,450.0 | 795.0 | 3.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 590.0 | 3.08× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,710.5 | 553.5 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| squeeze | 1 × 3 | 246.5 | 79.5 | 3.10× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,119.5 | 19,034.5 | 3.11× faster |
| array equal | 3 elements | 847.0 | 272.5 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| diff | 1,024 elements | 1,664.5 | 534.0 | 3.12× faster |
| trace | 1 × 3 | 747.0 | 239.5 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,965.0 | 4,755.0 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 4,700.0 | 3.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| int64 | scalar 3 | 219.5 | 69.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.0 | 159.8 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| positive | 1,024 elements | 613.0 | 192.6 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,950.0 | 5,000.0 | 3.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 310.0 | 3.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 2,300.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,050.0 | 2,200.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,925.0 | 600.0 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,060.0 | 330.0 | 3.21× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.9 | 158.4 | 3.21× faster |
| around | 1,024 elements | 903.5 | 281.0 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 516.0 | 160.2 | 3.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| ix  | 3 elements | 1,654.8 | 512.7 | 3.23× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.0 | 158.4 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,200.0 | 680.0 | 3.24× faster |
| fliplr | 1,024 elements | 295.0 | 91.0 | 3.24× faster |
| round | 1,024 elements | 863.1 | 265.9 | 3.25× faster |
| matmul | 3 elements | 462.0 | 142.2 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,495.0 | 460.0 | 3.25× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| matmul | 1,024 elements | 887.8 | 272.6 | 3.26× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,062.0 | 633.0 | 3.26× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.7 | 161.3 | 3.26× faster |
| fliplr | 3 elements | 300.5 | 92.0 | 3.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.3 | 163.9 | 3.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 900.0 | 3.28× faster |
| transpose | 16 × 64 | 389.0 | 118.5 | 3.28× faster |
| squared length | 128 values, stepped bool | 220.0 | 67.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 745.0 | 3.30× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| broadcast arrays | 3 elements | 982.5 | 297.0 | 3.31× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.7 | 160.8 | 3.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 539.9 | 162.3 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 330.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 536.6 | 160.5 | 3.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 640.0 | 3.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 620.0 | 3.35× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,070.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| random.rand | 3 elements | 433.0 | 128.5 | 3.37× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.5 | 151.9 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| broadcast arrays | 1,024 elements | 979.5 | 290.0 | 3.38× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,650.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 260.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,150.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,479.0 | 1,319.7 | 3.39× faster |
| diff | 3 elements | 1,359.5 | 400.5 | 3.39× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,716.5 | 505.5 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,912.5 | 5,252.0 | 3.41× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,170.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| ix  | 1,024 elements | 1,745.8 | 510.2 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 549.1 | 160.3 | 3.43× faster |
| Array protocol: repr | 1,024 int64 elements | 18,496.0 | 5,397.6 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,885.0 | 550.0 | 3.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,050.0 | 3.43× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 230.0 | 3.43× faster |
| Array method: any | 1,024 elements | 895.0 | 260.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| distance | 1,024 elements | 1,743.4 | 505.9 | 3.45× faster |
| Array method: sum | 3 elements | 362.0 | 105.0 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 550.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,713.5 | 495.5 | 3.46× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 260.0 | 3.46× faster |
| flatnonzero | 3 elements | 761.5 | 218.5 | 3.49× faster |
| moveaxis | 16 × 64 | 2,141.5 | 614.0 | 3.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 590.0 | 3.49× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 295.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 599.9 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 534.8 | 152.7 | 3.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,340.0 | 3.51× faster |
| count nonzero | 128 values, packed bool | 194.5 | 55.0 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,250.0 | 1,200.0 | 3.54× faster |
| moveaxis | 1 × 3 | 2,178.0 | 614.5 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.9 | 120.6 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,685.0 | 470.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| integer operator.matmul | 3 elements, int64 | 450.9 | 125.2 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 525.1 | 145.7 | 3.60× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.7 | 152.2 | 3.61× faster |
| nonzero | 1,024 elements | 2,316.5 | 642.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 553.9 | 152.8 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| ravel multi index | 3 elements | 668.0 | 184.0 | 3.63× faster |
| identity | 32 × 32 | 1,419.0 | 390.5 | 3.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| meshgrid | two 32-element vectors | 8,377.0 | 2,302.0 | 3.64× faster |
| 2D vector addition | existing row, tuple as right operand | 433.7 | 119.1 | 3.64× faster |
| squared length | 128 values, packed bool | 193.0 | 53.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 800.0 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,460.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,365.0 | 3.68× faster |
| cross | 1,024 × 3 | 16,132.0 | 4,372.3 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.6 | 117.8 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 970.0 | 3.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,710.0 | 730.0 | 3.71× faster |
| ones like | 1,024 elements | 1,056.0 | 284.0 | 3.72× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,360.0 | 3.72× faster |
| where | 3 elements | 492.8 | 132.4 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| radians | 1,024 elements | 1,186.3 | 318.0 | 3.73× faster |
| integer true divide | 3 elements, int64 | 545.1 | 145.8 | 3.74× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 830.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| integer divide | 3 elements, int64 | 521.8 | 139.1 | 3.75× faster |
| fromiter | 1,024 elements | 13,709.5 | 3,653.5 | 3.75× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 810.5 | 215.5 | 3.76× faster |
| vecdot | 3 elements | 412.5 | 109.5 | 3.77× faster |
| hstack | 1,024 elements | 1,372.0 | 363.9 | 3.77× faster |
| identity | 2 × 2 | 1,109.5 | 294.0 | 3.77× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,249.5 | 12,784.5 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 560.0 | 3.79× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,767.5 | 466.5 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 432.9 | 114.1 | 3.79× faster |
| operator.matmul | 1,024 elements | 913.0 | 240.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: mean | 512 × 3, float64 | 5,930.0 | 1,560.0 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 559.1 | 146.9 | 3.81× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 155.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,633.0 | 1,213.5 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 463.0 | 120.7 | 3.84× faster |
| Output reuse: var | 512 × 3, float64 | 14,270.0 | 3,720.0 | 3.84× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 905.0 | 235.5 | 3.84× faster |
| flatnonzero | 1,024 elements | 2,710.5 | 703.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,465.0 | 3,750.0 | 3.86× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,692.5 | 437.5 | 3.87× faster |
| 3D vector addition | existing row, tuple as right operand | 448.9 | 115.9 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 443.8 | 114.4 | 3.88× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.4 | 113.6 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| dot | 1,024 elements | 796.5 | 204.0 | 3.90× faster |
| 2D vector addition | existing row, tuple as left operand | 468.9 | 120.0 | 3.91× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,676.0 | 428.5 | 3.91× faster |
| Array method: all | 3 elements | 617.9 | 157.9 | 3.91× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,160.0 | 3.92× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,485.5 | 3,182.0 | 3.92× faster |
| broadcast shapes | 3 elements | 959.5 | 244.5 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 452.3 | 114.7 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 790.0 | 200.0 | 3.95× faster |
| rollaxis | 1 × 3 | 531.5 | 134.5 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,100.0 | 3.95× faster |
| rollaxis | 16 × 64 | 531.0 | 134.0 | 3.96× faster |
| squared length | 1,024 elements | 812.3 | 204.6 | 3.97× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 835.0 | 210.0 | 3.98× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,985.0 | 750.0 | 3.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.0 | 113.8 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.6 | 118.6 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 550.0 | 4.00× faster |
| inner | 1,024 elements | 965.5 | 241.0 | 4.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 458.6 | 113.9 | 4.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,350.0 | 335.0 | 4.03× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 879.5 | 218.0 | 4.03× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,103.0 | 2,998.5 | 4.04× faster |
| Arguments: var correction | 512 × 3, float64 | 14,280.0 | 3,535.0 | 4.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.1 | 109.5 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,000.0 | 4.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,020.0 | 990.0 | 4.06× faster |
| deg2rad | 1,024 elements | 1,243.1 | 306.0 | 4.06× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 1,720.0 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,216.0 | 15,473.0 | 4.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,550.0 | 1,600.0 | 4.09× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,390.0 | 3,515.0 | 4.09× faster |
| repeat | 1,024 elements | 1,870.5 | 456.5 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 546.1 | 133.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,420.0 | 1,070.5 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 470.3 | 113.9 | 4.13× faster |
| expand dims | 1,024 elements | 1,251.0 | 301.5 | 4.15× faster |
| unique: return index | 512 elements | 8,610.0 | 2,075.0 | 4.15× faster |
| expand dims | 3 elements | 1,254.5 | 301.0 | 4.17× faster |
| broadcast to | 3 elements | 1,676.0 | 400.0 | 4.19× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,040.0 | 4.19× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 571.0 | 136.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 3D vector addition | existing row, tuple as left operand | 482.3 | 114.7 | 4.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,150.0 | 4.22× faster |
| zeros like: dtype=bool | 8 elements | 805.0 | 190.0 | 4.24× faster |
| full | 3 elements | 487.5 | 115.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,303.0 | 5,016.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| broadcast to | 1,024 elements | 1,704.5 | 398.5 | 4.28× faster |
| Array protocol: iter | 1,024 int64 elements | 21,560.0 | 5,017.5 | 4.30× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 200.0 | 4.30× faster |
| full like | 3 elements | 612.0 | 142.0 | 4.31× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 53,326.0 | 12,347.5 | 4.32× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,950.0 | 6,240.0 | 4.32× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,497.5 | 3,118.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,560.0 | 360.0 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,345.0 | 770.0 | 4.34× faster |
| cumsum | 1,024 elements | 4,452.0 | 1,022.0 | 4.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,050.0 | 700.0 | 4.36× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 560.0 | 4.36× faster |
| array split | 1,024 elements | 4,416.5 | 1,011.0 | 4.37× faster |
| indices | 32 × 32 | 2,434.0 | 556.0 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,345.0 | 6,010.0 | 4.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,215.0 | 960.0 | 4.39× faster |
| interp.unordered | 3 elements | 579.0 | 131.5 | 4.40× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,750.5 | 397.5 | 4.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 540.0 | 4.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,200.0 | 1,175.0 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 970.0 | 4.43× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,465.0 | 10,135.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 640.0 | 4.50× faster |
| operator.matmul | 3 elements | 457.5 | 101.5 | 4.51× faster |
| repeat | 3 elements | 647.5 | 143.5 | 4.51× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 175.0 | 4.51× faster |
| meshgrid | two 3-element vectors | 7,272.5 | 1,607.0 | 4.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,040.0 | 4.54× faster |
| zeros like: dtype=int | 8 elements | 795.0 | 175.0 | 4.54× faster |
| interp | 3 elements | 584.0 | 128.0 | 4.56× faster |
| split | 1,024 elements | 4,941.0 | 1,082.5 | 4.56× faster |
| array split | 3 elements | 3,852.5 | 841.0 | 4.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,505.0 | 6,630.0 | 4.60× faster |
| Output reuse: stack | 512 × 3, float64 | 4,970.0 | 1,080.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,970.0 | 1,490.0 | 4.68× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,565.0 | 334.0 | 4.69× faster |
| argwhere | 1,024 elements | 3,628.9 | 772.6 | 4.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,450.0 | 6,240.0 | 4.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.0 | 280.0 | 4.75× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,278.5 | 5,724.0 | 4.77× faster |
| split | 3 elements | 4,409.0 | 924.0 | 4.77× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 382.0 | 80.0 | 4.78× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 380.0 | 79.5 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 190.0 | 4.84× faster |
| 2D vector cross product | pre-existing rows | 351.4 | 72.3 | 4.86× faster |
| 3D vector dot product | pre-existing rows | 362.2 | 74.5 | 4.86× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,850.0 | 380.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,170.0 | 650.0 | 4.88× faster |
| dot | 3 elements | 376.6 | 77.0 | 4.89× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 970.0 | 4.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 800.0 | 4.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 340.0 | 4.94× faster |
| take | 3 elements | 705.5 | 142.0 | 4.97× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,810.0 | 4.97× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,840.0 | 370.0 | 4.97× faster |
| degrees | 1,024 elements | 1,236.7 | 248.4 | 4.98× faster |
| prod | 1,024 elements | 2,211.0 | 444.0 | 4.98× faster |
| rad2deg | 1,024 elements | 1,182.7 | 236.7 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 210.0 | 5.00× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,653.5 | 6,493.0 | 5.03× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,575.0 | 5,280.0 | 5.03× faster |
| 2D vector dot product | pre-existing rows | 372.8 | 73.9 | 5.04× faster |
| Output reuse: take | 512 × 3, float64 | 2,145.0 | 425.0 | 5.05× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 190.0 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 190.0 | 5.05× faster |
| Array method: mean | 1,024 elements | 1,611.5 | 318.0 | 5.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,600.0 | 5,035.0 | 5.08× faster |
| array | 1,024 elements | 19,427.0 | 3,818.5 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| isneginf | 1,024 elements | 1,200.5 | 233.0 | 5.15× faster |
| hstack | 3 elements | 897.0 | 173.7 | 5.16× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,030.0 | 970.0 | 5.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 530.0 | 5.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,555.0 | 5,300.0 | 5.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 150.0 | 5.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 630.0 | 5.24× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 240.0 | 5.25× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,940.0 | 940.0 | 5.26× faster |
| 3D vector squared length | pre-existing rows | 396.7 | 75.4 | 5.26× faster |
| determinant | 32 × 32 | 6,464.0 | 1,228.4 | 5.26× faster |
| interp | 1,024 elements | 3,389.5 | 642.0 | 5.28× faster |
| inner | 3 elements | 510.0 | 96.5 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,950.0 | 5,280.0 | 5.29× faster |
| 2D vector squared length | pre-existing rows | 386.1 | 72.8 | 5.30× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,080.0 | 5,280.0 | 5.32× faster |
| broadcast shapes | 1,024 elements | 1,237.0 | 232.5 | 5.32× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,750.0 | 5,010.0 | 5.34× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,020.0 | 5,050.0 | 5.35× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,810.0 | 5,320.0 | 5.42× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,560.0 | 5.44× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 500.0 | 5.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,370.0 | 250.0 | 5.48× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,760.0 | 320.0 | 5.50× faster |
| Array method: mean | 3 elements | 1,455.5 | 262.0 | 5.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| squared length | 3 elements | 390.3 | 70.1 | 5.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,615.0 | 290.0 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,385.5 | 6,352.5 | 5.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,558.0 | 1,170.5 | 5.60× faster |
| Arguments: unique options | 512 elements | 16,830.0 | 3,000.0 | 5.61× faster |
| linalg.det | 32 × 32 | 6,610.8 | 1,175.3 | 5.62× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,715.0 | 3,135.0 | 5.65× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,780.0 | 490.0 | 5.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,740.5 | 1,187.0 | 5.68× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,731.5 | 1,172.5 | 5.74× faster |
| Output reuse: any | 8 × 3, float64 | 1,325.0 | 230.0 | 5.76× faster |
| Array protocol: contains | 1,024 int64 elements | 1,184.7 | 205.5 | 5.76× faster |
| diagflat | 32 elements | 2,600.5 | 450.0 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,954.5 | 675.5 | 5.85× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,278.5 | 218.0 | 5.86× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 240.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| ones | 3 elements | 567.1 | 96.1 | 5.90× faster |
| zeros like | 1,024 elements | 925.6 | 156.6 | 5.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,865.0 | 1,830.0 | 5.94× faster |
| linspace: dtype=int64 | 8 samples | 3,330.0 | 560.0 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,035.0 | 1,680.0 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,050.0 | 1,680.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,385.0 | 230.0 | 6.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 225.0 | 6.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,100.0 | 6.09× faster |
| around | 3 elements | 723.0 | 118.5 | 6.10× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,020.0 | 330.0 | 6.12× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,344.0 | 4,793.5 | 6.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,385.0 | 2,485.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index | 8 elements | 2,745.0 | 440.0 | 6.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 320.0 | 6.25× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 460.0 | 6.26× faster |
| argmax | 3 elements | 835.5 | 132.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,285.0 | 200.0 | 6.42× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,927.5 | 3,879.5 | 6.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,100.0 | 6.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,100.0 | 6.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| ones like | 3 elements | 777.0 | 120.0 | 6.48× faster |
| argmin | 3 elements | 847.5 | 130.5 | 6.49× faster |
| isclose | 1,024 elements | 12,057.5 | 1,851.5 | 6.51× faster |
| random.uniform | 3 elements | 1,167.5 | 179.0 | 6.52× faster |
| isposinf | 1,024 elements | 1,516.0 | 232.0 | 6.53× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,125.0 | 172.0 | 6.54× faster |
| diagflat | 3 elements | 2,273.0 | 347.5 | 6.54× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,358.0 | 207.5 | 6.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| isneginf | 3 elements | 827.5 | 125.5 | 6.59× faster |
| searchsorted | 3 elements | 682.5 | 103.0 | 6.63× faster |
| sum | 1,024 elements | 1,183.6 | 176.6 | 6.70× faster |
| outer | 3 elements | 1,135.5 | 166.5 | 6.82× faster |
| argsort | 3 elements, non-monotonic | 996.0 | 145.0 | 6.87× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,310.0 | 190.0 | 6.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| linspace | 1,024 elements | 3,301.2 | 477.7 | 6.91× faster |
| ptp | 3 elements | 1,367.5 | 195.5 | 6.99× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 440.0 | 7.02× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| linspace: retstep=True | 8 samples | 2,685.0 | 380.0 | 7.07× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| fabs | 1,024 elements | 2,169.5 | 305.0 | 7.11× faster |
| cumsum | 3 elements | 1,023.0 | 142.5 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 507.0 | 70.0 | 7.24× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 340.0 | 7.26× faster |
| round | 3 elements | 700.6 | 96.2 | 7.28× faster |
| tile | 1,024 elements | 2,323.5 | 319.0 | 7.28× faster |
| zeros like | 3 elements | 682.8 | 93.6 | 7.29× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,650.0 | 7.39× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 240.0 | 7.42× faster |
| any | 3 elements | 1,197.0 | 160.5 | 7.46× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 140.0 | 7.50× faster |
| allclose | 1,024 elements | 13,023.5 | 1,734.0 | 7.51× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 250.0 | 7.64× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,327.0 | 173.0 | 7.67× faster |
| prod | 3 elements | 941.0 | 122.5 | 7.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,485.0 | 1,750.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 900.0 | 7.72× faster |
| Arguments: interp period | 8 elements | 6,260.0 | 800.0 | 7.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 380.0 | 8.08× faster |
| nansum | 1,024 elements, finite/NaN | 4,495.0 | 555.5 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 850.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,541.0 | 189.5 | 8.13× faster |
| isposinf | 3 elements | 1,025.0 | 126.0 | 8.13× faster |
| indices | 2 × 2 | 1,696.5 | 208.5 | 8.14× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 180.0 | 8.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 900.0 | 8.22× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,769.0 | 215.0 | 8.23× faster |
| cumprod | 3 elements | 1,012.2 | 122.2 | 8.28× faster |
| amax | 3 elements | 915.2 | 109.3 | 8.37× faster |
| squared distance | 3 elements | 645.3 | 76.1 | 8.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| any | 1,024 elements | 1,382.5 | 161.5 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| amin | 3 elements | 924.6 | 107.0 | 8.64× faster |
| sum | 3 elements | 998.2 | 115.2 | 8.66× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 452.5 | 52.0 | 8.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| interp.periodic | 3 elements | 5,650.0 | 643.5 | 8.78× faster |
| mean | 1,024 elements | 1,906.5 | 216.5 | 8.81× faster |
| 3D vector squared distance | pre-existing rows | 641.7 | 72.8 | 8.81× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 461.0 | 51.5 | 8.95× faster |
| 2D vector squared distance | pre-existing rows | 653.4 | 72.8 | 8.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,220.0 | 1,800.0 | 9.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| var | 1,024 elements | 6,001.0 | 652.5 | 9.20× faster |
| roll | 1,024 elements | 4,587.5 | 497.5 | 9.22× faster |
| std | 1,024 elements | 6,396.0 | 691.5 | 9.25× faster |
| 3D vector length (norm) | pre-existing rows | 751.7 | 81.1 | 9.27× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,571.5 | 169.0 | 9.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 520.0 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 748.9 | 79.4 | 9.43× faster |
| clip | 3 elements | 1,328.9 | 139.0 | 9.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 190.0 | 9.58× faster |
| Output reuse: mean | 8 × 3, float64 | 2,395.0 | 250.0 | 9.58× faster |
| linalg.norm | 3 elements | 753.4 | 78.4 | 9.61× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,674.5 | 174.0 | 9.62× faster |
| interp.unordered | 1,024 elements | 45,719.5 | 4,732.0 | 9.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,680.0 | 170.0 | 9.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,515.0 | 860.0 | 9.90× faster |
| distance | 3 elements | 1,028.9 | 102.8 | 10.01× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,911.5 | 589.5 | 10.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,748.5 | 1,924.5 | 10.26× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| all | 3 elements | 1,159.7 | 111.4 | 10.41× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 480.0 | 10.48× faster |
| 2D vector distance | pre-existing rows | 1,097.2 | 104.4 | 10.51× faster |
| 3D vector distance | pre-existing rows | 1,092.0 | 103.7 | 10.53× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,478.5 | 231.0 | 10.73× faster |
| mean | 3 elements | 1,660.5 | 153.0 | 10.85× faster |
| linalg.det | 3 × 3 | 1,501.0 | 137.1 | 10.95× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,764.0 | 158.5 | 11.13× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,805.0 | 250.0 | 11.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,914.0 | 1,763.0 | 11.30× faster |
| determinant | 3 × 3 | 1,475.9 | 130.5 | 11.31× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,040.0 | 180.0 | 11.33× faster |
| Output reuse: var | 8 × 3, float64 | 5,275.0 | 460.0 | 11.47× faster |
| Output reuse: std | 8 × 3, float64 | 5,690.0 | 480.0 | 11.85× faster |
| unique: axis=0, return counts | 512 × 2 | 137,760.1 | 11,565.0 | 11.91× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,806.5 | 151.0 | 11.96× faster |
| linspace | 3 elements | 2,544.1 | 211.3 | 12.04× faster |
| argwhere | 3 elements | 1,528.7 | 124.0 | 12.33× faster |
| normalize | 3 elements | 1,137.3 | 92.2 | 12.34× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,450.0 | 600.0 | 12.42× faster |
| unique: return counts | 8 elements | 5,360.0 | 430.0 | 12.47× faster |
| 2D vector normalization | pre-existing rows | 1,195.4 | 95.1 | 12.57× faster |
| 3D vector normalization | pre-existing rows | 1,176.4 | 92.5 | 12.72× faster |
| Arguments: unique equal nan | 8 elements | 5,255.0 | 410.0 | 12.82× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,280.0 | 955.0 | 12.86× faster |
| random.randint | 3 elements | 2,882.5 | 220.5 | 13.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,700.1 | 11,290.0 | 13.26× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,114.0 | 158.0 | 13.38× faster |
| sum | 128 values, packed bool | 1,299.0 | 95.5 | 13.60× faster |
| tile | 3 elements | 1,940.0 | 140.5 | 13.81× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,065.0 | 580.0 | 13.91× faster |
| unique: axis=0, return index | 512 × 2 | 147,825.0 | 10,560.0 | 14.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,240.0 | 660.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 560.0 | 14.00× faster |
| roll | 3 elements | 4,453.0 | 314.5 | 14.16× faster |
| Arguments: var correction | 8 × 3, float64 | 5,695.0 | 390.0 | 14.60× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,715.0 | 390.0 | 14.65× faster |
| nanmax | 3 elements, finite/NaN | 1,761.5 | 115.0 | 15.32× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,477.0 | 807.0 | 15.46× faster |
| Array protocol: contains | 3 int64 elements | 1,006.7 | 64.7 | 15.56× faster |
| Arguments: unique options | 8 elements | 9,430.0 | 590.0 | 15.98× faster |
| nanmin | 3 elements, finite/NaN | 1,799.5 | 112.5 | 16.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,940.0 | 370.0 | 16.05× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,655.0 | 350.0 | 16.16× faster |
| Arguments: std correction | 8 × 3, float64 | 5,940.0 | 360.0 | 16.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 199,400.0 | 12,040.0 | 16.56× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,065.0 | 360.0 | 16.85× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,371.0 | 661.0 | 17.20× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,463.5 | 1,290.0 | 17.41× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,871.5 | 163.0 | 17.62× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,771.5 | 210.5 | 17.92× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,722.5 | 207.0 | 17.98× faster |
| sum | 16,384 values, packed bool | 7,946.0 | 422.5 | 18.81× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,553.5 | 545.0 | 21.20× faster |
| nansum | 3 elements, finite/NaN | 2,309.0 | 107.5 | 21.48× faster |
| unique | 3 elements | 4,800.0 | 223.2 | 21.51× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,570.0 | 690.0 | 29.81× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,000.0 | 750.0 | 30.67× faster |
| unique: axis=0, return index | 8 × 2 | 16,130.0 | 510.0 | 31.63× faster |
| isclose | 3 elements | 9,142.5 | 279.0 | 32.77× faster |
| std | 3 elements | 5,419.5 | 159.0 | 34.08× faster |
| unique: axis=0, return counts | 8 × 2 | 18,250.0 | 530.0 | 34.43× faster |
| var | 3 elements | 4,838.5 | 122.5 | 39.50× faster |
| allclose | 3 elements | 10,293.0 | 152.5 | 67.50× faster |
| cross | 3 elements | 10,934.0 | 94.0 | 116.32× faster |
| Array protocol: repr | 3 int64 elements | 13,426.0 | 112.2 | 119.66× faster |
| 3D vector cross product | pre-existing rows | 11,463.5 | 95.0 | 120.67× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,342.5 | 165.5 | 128.96× faster |
| coplanar | 4 points | 13,572.0 | 50.5 | 268.75× faster |
| coplanar | 1,024 points | 740,718.2 | 974.0 | 760.49× faster |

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
