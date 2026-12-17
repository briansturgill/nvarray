# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 20:22 MST on **fluffy**

**4422 benchmark measurements** · **2211 NumPy comparisons**

nvarray faster than NumPy: **2161/2211**
Median nvarray vs NumPy: **2.21× faster** · Average nvarray vs NumPy: **3.81× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 11,775.0 | 33,297.0 | 2.83× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,997.5 | 28,357.5 | 2.58× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,604.0 | 34,281.5 | 2.35× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,904.0 | 33,672.5 | 2.26× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,555.0 | 22,629.0 | 1.80× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 348.0 | 600.5 | 1.73× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,114.0 | 7,983.0 | 1.56× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,015.5 | 7,619.5 | 1.52× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,030.5 | 7,485.0 | 1.49× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 390.5 | 573.5 | 1.47× slower |
| integer multiply **NumPy wins** | 1,024 elements, int64 | 637.5 | 935.9 | 1.47× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 404.0 | 577.5 | 1.43× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 395.0 | 549.0 | 1.39× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,556.5 | 11,619.5 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,909.0 | 14,558.0 | 1.33× slower |
| bincount **NumPy wins** | 1,024 elements | 1,252.0 | 1,632.0 | 1.30× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 11,768.5 | 14,918.5 | 1.27× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 334.5 | 423.0 | 1.26× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 333.5 | 417.5 | 1.25× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 540.0 | 667.0 | 1.24× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 330.5 | 407.5 | 1.23× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 342.0 | 421.0 | 1.23× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 332.0 | 408.5 | 1.23× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 338.0 | 406.0 | 1.20× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,243.5 | 17,588.5 | 1.15× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 10,991.5 | 12,595.0 | 1.15× slower |
| fmin.different **NumPy wins** | 1,024 elements | 461.0 | 525.5 | 1.14× slower |
| fmin **NumPy wins** | 1,024 elements | 491.5 | 559.5 | 1.14× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,703.0 | 12,167.0 | 1.14× slower |
| fmax **NumPy wins** | 1,024 elements | 494.0 | 561.0 | 1.14× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 6,350.0 | 7,144.0 | 1.13× slower |
| Output reuse: nanmax across strided rows **NumPy wins** | 512 × 64, float64, step -1 | 14,653.5 | 16,482.0 | 1.12× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,168.5 | 1,287.5 | 1.10× slower |
| Output reuse: nanmin across strided rows **NumPy wins** | 512 × 64, float64, step 2 | 14,960.5 | 16,011.0 | 1.07× slower |
| maximum **NumPy wins** | 1,024 elements | 435.8 | 459.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 56.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 65.5 | 67.5 | 1.03× slower |
| Overlapping slice assignment **NumPy wins** | 8 × 31, stepped int64 | 417.0 | 429.5 | 1.03× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,500.0 | 13,900.0 | 1.03× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 11,950.0 | 12,300.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 72.0 | 1.03× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,366.0 | 6,544.5 | 1.03× slower |
| minimum **NumPy wins** | 1,024 elements | 441.5 | 453.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 67.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 71.0 | 72.0 | 1.01× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 229,654.5 | 232,186.0 | 1.01× slower |
| Array method: max **NumPy wins** | 1,024 elements | 483.1 | 487.3 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 12,200.0 | 1.01× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,715.5 | 5,742.0 | 1.00× slower |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,692.5 | 5,692.5 | same speed |
| Array method: min | 1,024 elements | 481.7 | 480.8 | 1.00× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,146.5 | 3,135.5 | 1.00× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,580.0 | 8,549.0 | 1.00× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,742.0 | 5,713.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 16,099.9 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 13,200.0 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,604.0 | 8,538.0 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,760.0 | 5,710.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,500.0 | 1.01× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,867.5 | 5,797.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.0 | 1.02× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,623.0 | 8,484.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,550.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 9,570.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 10,320.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,560.0 | 7,410.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,376.1 | 8,207.4 | 1.02× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,493.0 | 8,314.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,350.0 | 18,900.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,100.0 | 1.02× faster |
| Array method: tolist | 3 elements | 127.3 | 124.2 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 12,000.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,400.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 6,040.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 7,150.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 6,250.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 5,670.0 | 1.03× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,529.0 | 8,278.5 | 1.03× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,527.5 | 8,273.0 | 1.03× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,551.5 | 8,288.5 | 1.03× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,275.1 | 1,235.2 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,200.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,200.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 4,800.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 5,330.0 | 1.03× faster |
| sin | 1,024 elements | 4,100.9 | 3,964.4 | 1.03× faster |
| arcsinh | 1,024 elements | 6,903.5 | 6,672.5 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 10,655.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,300.0 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,365.0 | 6,144.0 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,378.5 | 6,139.5 | 1.04× faster |
| sinh | 1,024 elements | 6,876.5 | 6,609.0 | 1.04× faster |
| arccos | 1,024 elements | 4,290.2 | 4,123.1 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,381.0 | 6,128.0 | 1.04× faster |
| log10 | 1,024 elements | 5,310.0 | 5,091.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,500.0 | 1.04× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,392.0 | 6,125.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,400.0 | 14,750.0 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,429.0 | 6,153.5 | 1.04× faster |
| cos | 1,024 elements | 4,261.9 | 4,077.3 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,700.0 | 1.05× faster |
| log1p | 1,024 elements | 5,016.5 | 4,794.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,850.0 | 1.05× faster |
| divide | 1,024 elements | 482.3 | 459.8 | 1.05× faster |
| arcsin | 1,024 elements | 4,136.5 | 3,938.0 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 53.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,128.0 | 15,352.5 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,400.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 5,500.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,100.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 12,000.0 | 1.06× faster |
| expm1 | 1,024 elements | 3,908.0 | 3,692.5 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,895.0 | 68,872.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 11,800.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,600.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 215.8 | 202.8 | 1.06× faster |
| arctan | 1,024 elements | 3,460.5 | 3,232.0 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,597.5 | 66,860.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| tan | 1,024 elements | 4,404.7 | 4,103.7 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,500.0 | 11,600.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,800.0 | 1.08× faster |
| true divide | 1,024 elements | 474.6 | 436.9 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,911.0 | 83,678.0 | 1.09× faster |
| sin out | 512 elements | 2,360.0 | 2,165.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.1 | 87.2 | 1.10× faster |
| pow | 1,024 elements | 6,809.1 | 6,175.9 | 1.10× faster |
| Output reuse: sin | 512 × 3, float64 | 6,155.0 | 5,550.0 | 1.11× faster |
| Array method: reshape | 1,024 elements | 167.7 | 151.1 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: transpose | 1,024 elements | 184.0 | 165.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,708.5 | 3,317.5 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,200.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 8,300.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 283.1 | 251.9 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 800.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 8,700.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 8,700.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,929.5 | 50,428.5 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 10,000.0 | 8,800.0 | 1.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 800.0 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,915.0 | 16,550.5 | 1.14× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 690.0 | 1.14× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,413.5 | 19,428.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,720.0 | 13,610.0 | 1.16× faster |
| power | 1,024 elements | 7,170.1 | 6,202.0 | 1.16× faster |
| Arguments: std correction | 512 × 3, float64 | 14,930.0 | 12,900.0 | 1.16× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,148.5 | 80,427.0 | 1.16× faster |
| logical and | 1,024 elements | 754.9 | 651.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 810.0 | 1.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,020.0 | 12,915.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.5 | 198.0 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.0 | 8,660.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,100.0 | 1.17× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Array method: transpose | 3 elements | 193.5 | 164.5 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,200.0 | 8,600.0 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,300.0 | 6,140.0 | 1.19× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,928.0 | 4,144.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,350.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 1,860.0 | 1.19× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 410.0 | 1.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,500.0 | 1.20× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,516.0 | 11,228.5 | 1.20× faster |
| Output reuse: abs | 512 × 3, float64 | 495.0 | 410.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 4,370.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,400.0 | 1.21× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 380.0 | 1.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,300.0 | 8,500.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| zeros | 1,024 elements | 202.7 | 166.3 | 1.22× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,948.5 | 4,059.5 | 1.22× faster |
| empty | 1,024 elements | 140.8 | 115.5 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 116.5 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 465.0 | 380.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,550.0 | 1.23× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,534.5 | 2,871.5 | 1.23× faster |
| right shift | 1,024 elements | 540.5 | 438.9 | 1.23× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| sqrt | 1,024 elements | 575.8 | 465.5 | 1.24× faster |
| log2 | 1,024 elements | 3,700.0 | 2,988.5 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,170.5 | 6,577.5 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| Array method: ravel | 3 elements | 119.1 | 95.7 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,220.0 | 1.25× faster |
| floor | 1,024 elements | 373.2 | 296.0 | 1.26× faster |
| ptp | 1,024 elements | 1,608.5 | 1,275.5 | 1.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,645.0 | 20,220.0 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,650.0 | 20,200.0 | 1.27× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,021.0 | 36,171.5 | 1.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| operator.right shift | 1,024 elements | 565.9 | 444.5 | 1.27× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,117.0 | 4,013.0 | 1.28× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 2,810.0 | 1.28× faster |
| sqrt out | 512 elements | 500.0 | 390.0 | 1.28× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,692.5 | 3,654.0 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,447.5 | 1,127.0 | 1.28× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 140.0 | 1.29× faster |
| random.rand | 1,024 elements | 3,749.0 | 2,914.5 | 1.29× faster |
| hypot | 1,024 elements | 4,455.3 | 3,455.5 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| Array method: reshape | 3 elements | 167.6 | 129.3 | 1.30× faster |
| log | 1,024 elements | 3,705.0 | 2,852.0 | 1.30× faster |
| ceil | 1,024 elements | 361.7 | 278.2 | 1.30× faster |
| absolute | 1,024 elements | 367.5 | 281.4 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,450.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 118.0 | 90.3 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,380.0 | 20,180.0 | 1.31× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,870.0 | 5,254.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,415.0 | 20,160.1 | 1.31× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 970.0 | 1.32× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 442,314.5 | 334,304.3 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,400.0 | 1.32× faster |
| unique | 1,024 elements | 8,216.3 | 6,175.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| integer negative | 1,024 elements, int64 | 371.9 | 278.4 | 1.34× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,678.0 | 3,500.5 | 1.34× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 351.0 | 262.5 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,359.5 | 1,016.4 | 1.34× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 350.0 | 261.5 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,100.0 | 20,240.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,225.0 | 20,220.0 | 1.35× faster |
| Column-major output: add | 16 × 8, float64, transposed | 352.5 | 261.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 4,000.0 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,750.0 | 2,750.0 | 1.36× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,777.5 | 2,034.6 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,215.5 | 1,621.0 | 1.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 935.0 | 1.37× faster |
| nvarray | 1,024 elements | 203.6 | 148.7 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,300.0 | 1.37× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 471.0 | 343.5 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 3,900.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| negative | 1,024 elements | 376.2 | 272.6 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 7,800.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 7,800.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 8,450.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,920.0 | 10,045.0 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,450.0 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 8,100.0 | 1.39× faster |
| nvarray | 3 elements | 135.6 | 97.2 | 1.40× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,066.5 | 1,478.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 350.0 | 1.40× faster |
| empty | 3 elements | 124.1 | 88.5 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,315.0 | 9,495.0 | 1.40× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,225.0 | 1,580.0 | 1.41× faster |
| count nonzero | 1,024 elements | 510.5 | 362.5 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,207.3 | 857.0 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.0 | 660.0 | 1.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,030.0 | 21,300.0 | 1.41× faster |
| abs | 1,024 elements | 378.6 | 268.2 | 1.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,435.0 | 21,555.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,910.1 | 9,840.0 | 1.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.2 | 155.6 | 1.42× faster |
| operator.divmod | 1,024 elements | 1,910.6 | 1,349.5 | 1.42× faster |
| logical xor | 1,024 elements | 887.5 | 626.1 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,900.0 | 1.42× faster |
| multiply | 1,024 elements | 430.2 | 302.4 | 1.42× faster |
| integer operator.negative | 1,024 elements, int64 | 381.5 | 268.1 | 1.42× faster |
| zeros | 3 elements | 129.3 | 90.6 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: exp | 512 × 3, float64 | 4,825.0 | 3,370.0 | 1.43× faster |
| Column-major output: less | 16 × 8, float64, transposed | 344.5 | 240.5 | 1.43× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 346.0 | 241.5 | 1.43× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 670.0 | 1.43× faster |
| add | 1,024 elements | 434.3 | 303.1 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,243.4 | 867.7 | 1.43× faster |
| trunc | 1,024 elements | 464.0 | 323.5 | 1.43× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 373,566.1 | 260,318.6 | 1.44× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 354.5 | 247.0 | 1.44× faster |
| greater | 1,024 elements | 400.9 | 279.1 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 320.0 | 1.44× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 348.0 | 241.5 | 1.44× faster |
| isnan | 1,024 elements | 407.5 | 282.5 | 1.44× faster |
| logical not | 1,024 elements | 684.4 | 474.2 | 1.44× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 349.5 | 242.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 348.5 | 240.5 | 1.45× faster |
| Column-major output: add | 16 × 8, int64, transposed | 353.5 | 243.5 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,449.5 | 7,184.0 | 1.45× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 362.0 | 248.5 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,400.0 | 1.46× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,587.0 | 1,086.0 | 1.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 650.0 | 1.46× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,591.5 | 3,822.5 | 1.46× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 358.0 | 244.5 | 1.46× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 354.5 | 242.0 | 1.46× faster |
| divmod | 1,024 elements | 5,459.5 | 3,722.4 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,250.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| isfinite | 1,024 elements | 402.5 | 274.0 | 1.47× faster |
| equal | 1,024 elements | 405.6 | 275.8 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 2,100.0 | 1.48× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 331,348.1 | 224,461.0 | 1.48× faster |
| Output reuse: clip | 512 × 3, float64 | 1,920.0 | 1,300.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| exp | 1,024 elements | 3,360.5 | 2,270.5 | 1.48× faster |
| argmax | 1,024 elements | 1,106.5 | 746.5 | 1.48× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 362.5 | 244.5 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 490.0 | 1.49× faster |
| sign | 1,024 elements | 698.3 | 466.0 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,845.0 | 3,900.0 | 1.50× faster |
| square | 1,024 elements | 443.0 | 295.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 400.0 | 1.50× faster |
| mod | 3 elements | 250.7 | 166.7 | 1.50× faster |
| integer less | 1,024 elements, int64 | 416.3 | 276.8 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,320.0 | 1.51× faster |
| isinf | 1,024 elements | 412.0 | 273.5 | 1.51× faster |
| integer greater | 1,024 elements, int64 | 397.1 | 263.6 | 1.51× faster |
| integer greater equal | 1,024 elements, int64 | 399.4 | 265.0 | 1.51× faster |
| random.seed | seed value | 1,436.0 | 951.5 | 1.51× faster |
| float64 | scalar 3 | 123.0 | 81.5 | 1.51× faster |
| remainder | 3 elements | 251.4 | 166.3 | 1.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,865.0 | 5,200.0 | 1.51× faster |
| pow | 3 elements | 260.0 | 171.8 | 1.51× faster |
| array | 3 elements | 227.3 | 150.1 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,300.0 | 1.52× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,521.0 | 2,322.0 | 1.52× faster |
| subtract | 1,024 elements | 477.9 | 314.4 | 1.52× faster |
| float64 | scalar 1,024 | 122.5 | 80.5 | 1.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,035.0 | 680.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 8,200.0 | 1.52× faster |
| integer remainder | 1,024 elements, int64 | 1,628.2 | 1,067.8 | 1.52× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,155.5 | 9,930.5 | 1.53× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,987.5 | 3,267.0 | 1.53× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 550.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,820.0 | 1.53× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 480,424.6 | 314,232.2 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,630.5 | 1,066.2 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| less | 1,024 elements | 406.2 | 265.4 | 1.53× faster |
| Array method: astype | 1,024 elements | 475.1 | 310.0 | 1.53× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,280.5 | 2,140.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,650.0 | 1.54× faster |
| less equal | 1,024 elements | 407.2 | 265.1 | 1.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 800.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 7,800.0 | 1.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| greater equal | 1,024 elements | 417.4 | 271.2 | 1.54× faster |
| power | 3 elements | 271.7 | 176.3 | 1.54× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,750.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 7,900.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 7,500.0 | 1.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,646.7 | 1,064.3 | 1.55× faster |
| integer operator.less | 1,024 elements, int64 | 437.2 | 282.2 | 1.55× faster |
| integer operator.greater equal | 1,024 elements, int64 | 427.6 | 276.0 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 605.0 | 390.0 | 1.55× faster |
| integer add | 1,024 elements, int64 | 467.0 | 301.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,960.0 | 1,262.9 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 433.4 | 278.7 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,300.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| squared length | 16,384 values, stepped bool | 5,108.5 | 3,280.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,700.0 | 1.56× faster |
| deg2rad | 3 elements | 218.7 | 140.2 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 414.2 | 265.4 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 980.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,400.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 530.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 530.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 699.9 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 645.0 | 410.0 | 1.57× faster |
| add | 3 elements | 244.2 | 154.7 | 1.58× faster |
| bitwise xor | 1,024 elements | 485.8 | 307.7 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 6,900.0 | 1.58× faster |
| integer abs | 1,024 elements, int64 | 445.0 | 281.3 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 6,000.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,500.0 | 1.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,055.0 | 665.0 | 1.59× faster |
| bitwise invert | 1,024 elements | 468.9 | 295.4 | 1.59× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 510.0 | 1.59× faster |
| random.uniform | 1,024 elements | 4,786.5 | 3,011.0 | 1.59× faster |
| sin out | 8 elements | 310.0 | 195.0 | 1.59× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,025.0 | 3,789.0 | 1.59× faster |
| iterable | 3 elements | 117.0 | 73.5 | 1.59× faster |
| left shift | 1,024 elements | 504.7 | 316.8 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 4,450.0 | 1.59× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 3,200.0 | 1.59× faster |
| radians | 3 elements | 216.5 | 135.7 | 1.60× faster |
| iterable | 1,024 elements | 116.5 | 73.0 | 1.60× faster |
| subtract | 3 elements | 245.0 | 153.5 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 7,200.0 | 1.60× faster |
| multiply | 3 elements | 241.5 | 151.1 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 525.0 | 1.60× faster |
| integer operator.greater | 1,024 elements, int64 | 423.7 | 264.8 | 1.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,830.0 | 1.60× faster |
| Array method: copy | 1,024 elements | 318.6 | 198.5 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.3 | 261.8 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| floor divide | 1,024 elements | 4,932.7 | 3,066.9 | 1.61× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 485.0 | 300.9 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 6,600.0 | 1.61× faster |
| around.decimals | 1,024 elements | 2,194.0 | 1,359.0 | 1.61× faster |
| integer operator.add | 1,024 elements, int64 | 490.9 | 303.9 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 550.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| bitwise and | 1,024 elements | 500.5 | 308.6 | 1.62× faster |
| Array method: all | 1,024 elements | 821.9 | 505.9 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,000.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| Array method: copy | 3 elements | 170.5 | 104.9 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 426.4 | 262.1 | 1.63× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 350.0 | 1.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| invert | 1,024 elements | 441.8 | 270.2 | 1.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,730.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 846.5 | 517.0 | 1.64× faster |
| Array method: flatten | 3 elements | 177.0 | 108.1 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,900.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,750.0 | 2,900.0 | 1.64× faster |
| operator.left shift | 1,024 elements | 529.8 | 323.3 | 1.64× faster |
| bitwise not | 1,024 elements | 453.6 | 276.3 | 1.64× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 819.5 | 499.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 699.9 | 1.64× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 310.0 | 1.65× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 310.0 | 1.65× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 310.0 | 1.65× faster |
| mod | 1,024 elements | 4,904.3 | 2,981.0 | 1.65× faster |
| rint | 1,024 elements | 480.5 | 291.5 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,550.0 | 3,350.0 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,520.0 | 1,520.6 | 1.66× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 730.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,050.0 | 1.66× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 500.0 | 1.66× faster |
| integer absolute | 1,024 elements, int64 | 446.4 | 268.8 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 458.8 | 276.2 | 1.66× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 703.0 | 422.5 | 1.66× faster |
| Array method: flatten | 1,024 elements | 342.7 | 205.7 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 999.9 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 599.9 | 1.67× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 490,653.5 | 293,664.5 | 1.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,350.0 | 1.67× faster |
| round.decimals | 1,024 elements | 2,266.0 | 1,355.5 | 1.67× faster |
| bitwise or | 1,024 elements | 518.9 | 310.3 | 1.67× faster |
| not equal | 1,024 elements | 465.5 | 278.2 | 1.67× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 230.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,150.0 | 1.67× faster |
| remainder | 1,024 elements | 4,972.1 | 2,964.8 | 1.68× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| integer maximum | 1,024 elements, int64 | 434.4 | 258.5 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| vecdot | 1,024 elements | 845.5 | 500.0 | 1.69× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,373.5 | 13,230.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 627.0 | 369.9 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,350.0 | 1.70× faster |
| 3D vector subtraction | pre-existing rows | 266.9 | 156.2 | 1.71× faster |
| Output reuse: degrees | 8 × 3, float64 | 325.0 | 190.0 | 1.71× faster |
| fabs | 3 elements | 233.0 | 136.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 699.9 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 502.6 | 292.4 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 1,180.0 | 1.72× faster |
| floor divide | 3 elements | 264.6 | 153.7 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 720.0 | 1.72× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.3 | 264.5 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.6 | 293.5 | 1.74× faster |
| ndim | 3 elements | 168.0 | 96.5 | 1.74× faster |
| operator.xor | 1,024 elements | 510.3 | 293.0 | 1.74× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 235.0 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 235.0 | 1.74× faster |
| integer operator.invert | 1,024 elements, int64 | 471.3 | 270.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| trunc | 3 elements | 260.0 | 148.5 | 1.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| fromiter | 3 elements | 432.5 | 246.0 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 523.9 | 297.7 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,150.0 | 6,900.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,900.0 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,150.0 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 725.0 | 410.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| argmin | 1,024 elements | 1,096.5 | 619.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 455.3 | 256.4 | 1.78× faster |
| square | 3 elements | 234.5 | 132.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| integer operator.not equal | 1,024 elements, int64 | 482.7 | 270.8 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 6,900.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| divide | 3 elements | 237.0 | 132.7 | 1.79× faster |
| degrees | 3 elements | 216.6 | 121.2 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 7,200.0 | 1.79× faster |
| rad2deg | 3 elements | 215.9 | 120.4 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 270.1 | 150.6 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,950.0 | 1.79× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,663.0 | 6,492.5 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,900.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,000.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,400.0 | 3,000.0 | 1.80× faster |
| logical or | 1,024 elements | 775.1 | 430.2 | 1.80× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,653.5 | 13,683.0 | 1.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 6,600.0 | 1.80× faster |
| fmin | 3 elements | 270.5 | 150.0 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 615.0 | 340.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| count nonzero | 16,384 values, packed bool | 819.5 | 452.5 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| take | 1,024 elements | 1,490.0 | 822.0 | 1.81× faster |
| sinh | 3 elements | 247.5 | 136.5 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,900.0 | 1.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| empty like | 3 elements | 201.5 | 110.5 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,900.0 | 1.83× faster |
| logical xor | 3 elements | 244.6 | 133.7 | 1.83× faster |
| integer add | 3 elements, int64 | 241.1 | 131.7 | 1.83× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,594.6 | 25,965.1 | 1.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,222.1 | 666.7 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| concatenate | 3 elements | 386.0 | 210.5 | 1.83× faster |
| Array method: astype | 3 elements | 215.9 | 117.6 | 1.84× faster |
| log10 | 3 elements | 241.0 | 131.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 6,500.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,470.0 | 26,240.5 | 1.85× faster |
| concatenate | 1,024 elements | 729.0 | 394.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| integer multiply | 3 elements, int64 | 239.7 | 129.5 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| arcsinh | 3 elements | 256.0 | 138.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,535.0 | 1,360.0 | 1.86× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,059.5 | 4,314.5 | 1.87× faster |
| Arguments: take clip | 512 × 3, float64 | 1,965.0 | 1,050.0 | 1.87× faster |
| true divide | 3 elements | 249.2 | 133.1 | 1.87× faster |
| ndim | 1,024 elements | 169.5 | 90.5 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,550.0 | 6,150.0 | 1.88× faster |
| integer less | 3 elements, int64 | 241.4 | 128.3 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,495.3 | 2,384.7 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 6,100.0 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,207.3 | 640.3 | 1.89× faster |
| integer divmod | 3 elements, int64 | 570.5 | 302.1 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 640.0 | 1.89× faster |
| isinf | 3 elements | 241.5 | 127.5 | 1.89× faster |
| integer true divide | 1,024 elements, int64 | 1,213.2 | 640.1 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,950.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| arctan2 | 3 elements | 257.1 | 135.3 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 288.1 | 151.6 | 1.90× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,518.5 | 6,586.0 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 96.5 | 1.90× faster |
| fmax | 3 elements | 279.0 | 146.5 | 1.90× faster |
| logical or | 3 elements | 248.2 | 130.3 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| arcsin | 3 elements | 240.5 | 126.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| signbit | 3 elements | 239.0 | 125.0 | 1.91× faster |
| 3D vector addition | pre-existing rows | 283.4 | 148.2 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| expm1 | 3 elements | 243.0 | 127.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,900.0 | 1.92× faster |
| arctan | 3 elements | 237.5 | 124.0 | 1.92× faster |
| isfinite | 3 elements | 244.5 | 127.5 | 1.92× faster |
| normalize | 1,024 elements | 1,859.2 | 969.2 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D vector component-wise division | pre-existing rows | 259.2 | 134.9 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Array protocol: pickle | 3 int64 elements | 3,897.2 | 2,025.9 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,572.8 | 817.2 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,566.3 | 813.7 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 244.5 | 127.0 | 1.93× faster |
| log1p | 3 elements | 248.5 | 129.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,504.8 | 777.8 | 1.93× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| frombuffer.writable | 3 elements | 183.0 | 94.5 | 1.94× faster |
| signbit | 1,024 elements | 383.5 | 198.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 480.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,160.0 | 1.96× faster |
| operator.divmod | 3 elements | 599.2 | 306.0 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 240.0 | 1.96× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,120.0 | 14,350.0 | 1.96× faster |
| integer operator.add | 3 elements, int64 | 263.5 | 134.0 | 1.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Output reuse: sign | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| 3D vector component-wise division | pre-existing rows | 263.1 | 133.6 | 1.97× faster |
| integer power | 3 elements, int64 | 238.9 | 121.2 | 1.97× faster |
| bitwise or | 3 elements | 255.7 | 129.5 | 1.97× faster |
| not equal | 3 elements | 246.5 | 124.4 | 1.98× faster |
| 2D vector addition | pre-existing rows | 289.4 | 146.0 | 1.98× faster |
| exp | 3 elements | 240.0 | 121.0 | 1.98× faster |
| logical not | 3 elements | 217.3 | 109.4 | 1.99× faster |
| floor | 3 elements | 217.4 | 109.4 | 1.99× faster |
| integer less equal | 3 elements, int64 | 241.1 | 121.3 | 1.99× faster |
| integer subtract | 3 elements, int64 | 254.5 | 128.0 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 190.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 291.3 | 146.3 | 1.99× faster |
| log | 3 elements | 243.0 | 122.0 | 1.99× faster |
| integer pow | 3 elements, int64 | 250.9 | 125.9 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 249.6 | 125.1 | 2.00× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,273.5 | 1,137.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 7,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 475.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 899.9 | 2.00× faster |
| bitwise invert | 3 elements | 213.7 | 106.8 | 2.00× faster |
| bitwise and | 3 elements | 244.6 | 122.0 | 2.00× faster |
| log2 | 3 elements | 242.0 | 120.5 | 2.01× faster |
| logical and | 3 elements | 245.5 | 122.2 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,188.2 | 590.8 | 2.01× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 510.0 | 2.02× faster |
| right shift | 3 elements | 244.4 | 121.0 | 2.02× faster |
| integer greater | 3 elements, int64 | 242.6 | 120.1 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,850.0 | 2,400.0 | 2.02× faster |
| ceil | 3 elements | 218.2 | 107.7 | 2.03× faster |
| unique: return counts | 512 elements | 7,180.0 | 3,535.0 | 2.03× faster |
| integer equal | 3 elements, int64 | 259.0 | 127.5 | 2.03× faster |
| integer not equal | 3 elements, int64 | 246.7 | 121.4 | 2.03× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| isnan | 3 elements | 255.5 | 125.5 | 2.04× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,312.5 | 1,620.5 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,230.0 | 14,290.0 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 246.7 | 120.6 | 2.05× faster |
| hypot | 3 elements | 244.9 | 119.5 | 2.05× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,532.0 | 7,062.5 | 2.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 392.2 | 190.6 | 2.06× faster |
| less | 3 elements | 249.1 | 121.0 | 2.06× faster |
| column stack | 1,024 elements | 1,749.0 | 846.5 | 2.07× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,995.0 | 3,385.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 7,300.0 | 2.07× faster |
| less equal | 3 elements | 251.0 | 121.3 | 2.07× faster |
| empty like | 1,024 elements | 238.0 | 115.0 | 2.07× faster |
| greater | 3 elements | 259.9 | 125.4 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| integer operator.multiply | 3 elements, int64 | 277.8 | 133.5 | 2.08× faster |
| fmin.different | 3 elements | 241.5 | 116.0 | 2.08× faster |
| copy | 1,024 elements | 515.5 | 247.5 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,600.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| greater equal | 3 elements | 261.9 | 125.6 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,800.0 | 2.09× faster |
| bitwise xor | 3 elements | 256.8 | 122.9 | 2.09× faster |
| sin | 3 elements | 219.3 | 104.7 | 2.09× faster |
| isscalar | 1,024 elements | 526.0 | 251.0 | 2.10× faster |
| cos | 3 elements | 217.3 | 103.5 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| tan | 3 elements | 219.3 | 104.4 | 2.10× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 53,189.0 | 25,294.5 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 5,850.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,300.0 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,491.0 | 704.0 | 2.12× faster |
| invert | 3 elements | 223.5 | 105.4 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,700.0 | 2.12× faster |
| where | 1,024 elements | 1,057.2 | 497.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,200.0 | 7,600.0 | 2.13× faster |
| integer remainder | 3 elements, int64 | 249.7 | 117.1 | 2.13× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 692.0 | 324.5 | 2.13× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,600.0 | 750.0 | 2.13× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,875.0 | 15,875.0 | 2.13× faster |
| arccos | 3 elements | 231.1 | 108.3 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 7,300.0 | 2.14× faster |
| operator.floordiv | 3 elements | 270.2 | 126.4 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| copy | 3 elements | 325.0 | 152.0 | 2.14× faster |
| isscalar | 3 elements | 532.5 | 249.0 | 2.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,275.0 | 15,090.0 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: not equal | 512 × 3, float64 | 665.0 | 310.0 | 2.15× faster |
| rint | 3 elements | 244.0 | 113.5 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,485.0 | 690.0 | 2.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 497.5 | 231.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 520.0 | 2.15× faster |
| integer negative | 3 elements, int64 | 215.6 | 100.1 | 2.15× faster |
| positive | 3 elements | 216.5 | 100.5 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 5,800.0 | 2.16× faster |
| bitwise not | 3 elements | 231.0 | 107.1 | 2.16× faster |
| equal | 3 elements | 262.4 | 121.4 | 2.16× faster |
| integer minimum | 3 elements, int64 | 240.4 | 111.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| integer absolute | 3 elements, int64 | 223.9 | 103.2 | 2.17× faster |
| left shift | 3 elements | 255.5 | 117.7 | 2.17× faster |
| integer maximum | 3 elements, int64 | 240.5 | 110.7 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 2,000.0 | 2.17× faster |
| squared length | 16,384 values, packed bool | 819.0 | 376.5 | 2.18× faster |
| operator.xor | 3 elements | 272.3 | 125.0 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 991.0 | 453.5 | 2.19× faster |
| integer operator.subtract | 3 elements, int64 | 278.6 | 127.3 | 2.19× faster |
| sign | 3 elements | 220.7 | 100.7 | 2.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,820.0 | 830.0 | 2.19× faster |
| integer abs | 3 elements, int64 | 215.6 | 98.1 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 273.0 | 124.2 | 2.20× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 415.5 | 189.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 418.0 | 190.0 | 2.20× faster |
| size | 3 elements | 208.0 | 94.5 | 2.20× faster |
| operator.right shift | 3 elements | 267.6 | 121.3 | 2.21× faster |
| integer mod | 3 elements, int64 | 261.4 | 118.3 | 2.21× faster |
| operator.left shift | 3 elements | 278.3 | 125.9 | 2.21× faster |
| integer operator.greater | 3 elements, int64 | 265.8 | 120.2 | 2.21× faster |
| maximum | 3 elements | 244.2 | 110.3 | 2.21× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| integer operator.less | 3 elements, int64 | 262.0 | 118.3 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.7 | 120.7 | 2.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,550.0 | 1,600.0 | 2.22× faster |
| size | 1,024 elements | 207.5 | 93.5 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 379.5 | 170.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,585.0 | 3,400.0 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 267.8 | 119.8 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| minimum | 3 elements | 246.2 | 109.9 | 2.24× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,367.1 | 21,579.5 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.1 | 120.8 | 2.24× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,873.5 | 7,049.0 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 273.3 | 121.1 | 2.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.0 | 880.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 281.2 | 124.3 | 2.26× faster |
| 3D vector absolute value | pre-existing rows | 217.2 | 95.7 | 2.27× faster |
| sqrt | 3 elements | 221.2 | 97.3 | 2.27× faster |
| 2D vector absolute value | pre-existing rows | 215.6 | 94.8 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 268.9 | 118.2 | 2.27× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 735.0 | 323.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 205.0 | 90.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place right shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| negative | 3 elements | 220.7 | 96.5 | 2.29× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 690.0 | 2.29× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 240.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,350.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 405.5 | 176.0 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 272.1 | 118.1 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| arange | 3 elements | 269.0 | 116.3 | 2.31× faster |
| integer positive | 3 elements, int64 | 224.2 | 96.9 | 2.31× faster |
| absolute | 3 elements | 218.6 | 94.3 | 2.32× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 531.0 | 229.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,450.0 | 4,500.0 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,045.0 | 450.0 | 2.32× faster |
| column stack | 3 elements | 1,139.0 | 489.5 | 2.33× faster |
| integer operator.invert | 3 elements, int64 | 230.7 | 98.9 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| atleast 2d | 3 elements | 374.5 | 160.5 | 2.33× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 868.0 | 372.0 | 2.33× faster |
| integer operator.positive | 1,024 elements, int64 | 467.9 | 200.0 | 2.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,450.0 | 1,900.0 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 443.4 | 188.4 | 2.35× faster |
| copysign | 1,024 elements | 745.0 | 316.5 | 2.35× faster |
| reshape | 1,024 elements | 537.0 | 228.0 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 982.5 | 415.5 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,686.0 | 3,243.0 | 2.37× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,231.0 | 1,362.5 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| amax | 1,024 elements | 1,036.8 | 436.5 | 2.38× faster |
| atleast 2d | 1,024 elements | 385.0 | 162.0 | 2.38× faster |
| vstack | 1,024 elements | 1,664.0 | 699.5 | 2.38× faster |
| result type | 1,024 elements | 166.3 | 69.8 | 2.38× faster |
| result type | 3 elements | 166.9 | 69.7 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 234.5 | 97.9 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,300.0 | 2.40× faster |
| integer operator.positive | 3 elements, int64 | 230.5 | 96.1 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,200.0 | 2.40× faster |
| copysign | 3 elements | 264.0 | 109.5 | 2.41× faster |
| unravel index | 3 elements | 540.5 | 223.5 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 243.6 | 100.7 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| integer operator.absolute | 3 elements, int64 | 232.5 | 95.9 | 2.42× faster |
| abs | 3 elements | 228.5 | 94.2 | 2.43× faster |
| Array method: max | 3 elements | 381.3 | 156.8 | 2.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,265.0 | 930.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,610.0 | 660.0 | 2.44× faster |
| frombuffer | 1,024 elements | 216.0 | 88.5 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| diag | 32 elements | 971.0 | 397.0 | 2.45× faster |
| Output reuse: fmin | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 758.0 | 309.5 | 2.45× faster |
| Array method: min | 3 elements | 379.3 | 154.7 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,425.0 | 2,210.0 | 2.45× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,578.0 | 18,565.0 | 2.46× faster |
| Arguments: tobytes order | 512 × 3, float64 | 835.0 | 340.0 | 2.46× faster |
| frombuffer | 3 elements | 216.5 | 88.0 | 2.46× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,477.0 | 1,005.0 | 2.46× faster |
| 2D vector unary plus | pre-existing rows | 244.6 | 99.2 | 2.47× faster |
| Arguments: unique equal nan | 512 elements | 7,005.0 | 2,840.0 | 2.47× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 465.0 | 188.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.0 | 1,450.0 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 975.0 | 2.47× faster |
| bincount | 3 elements | 254.0 | 102.5 | 2.48× faster |
| atleast 1d | 3 elements | 221.0 | 89.0 | 2.48× faster |
| around.decimals | 3 elements | 1,542.0 | 619.0 | 2.49× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,217.0 | 1,289.5 | 2.49× faster |
| nanmax | 1,024 elements, finite/NaN | 1,804.0 | 723.0 | 2.50× faster |
| Array method: prod | 3 elements | 438.0 | 175.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| searchsorted | 1,024 elements | 9,940.0 | 3,959.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,850.0 | 2.52× faster |
| full | 1,024 elements | 706.0 | 280.5 | 2.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 480.0 | 2.52× faster |
| Output reuse: fmax | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 455.0 | 180.0 | 2.53× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 770.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 330.0 | 2.55× faster |
| vstack | 3 elements | 1,253.0 | 491.0 | 2.55× faster |
| round.decimals | 3 elements | 1,580.5 | 618.5 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 5,000.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 160.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.0 | 4,800.0 | 2.57× faster |
| array equiv | 1,024 elements | 1,313.5 | 510.5 | 2.57× faster |
| bool | scalar 1,024 | 184.0 | 71.5 | 2.57× faster |
| amin | 1,024 elements | 1,078.5 | 418.7 | 2.58× faster |
| 3D vector negation | pre-existing rows | 250.4 | 97.2 | 2.58× faster |
| Output reuse: round | 512 × 3, float64 | 1,005.0 | 390.0 | 2.58× faster |
| reshape | 3 elements | 530.5 | 205.5 | 2.58× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,296.0 | 887.5 | 2.59× faster |
| bool | scalar 3 | 185.0 | 71.5 | 2.59× faster |
| ones | 1,024 elements | 778.0 | 300.5 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 440.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,350.0 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.0 | 470.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| diag | 3 elements | 756.0 | 289.5 | 2.61× faster |
| 2D vector negation | pre-existing rows | 249.2 | 95.4 | 2.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 870.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 400.0 | 2.62× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 400.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 799.9 | 2.63× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,420.0 | 2.63× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,715.0 | 5,973.0 | 2.63× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 205.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,570.0 | 2.64× faster |
| nanmin | 1,024 elements, finite/NaN | 1,879.0 | 712.5 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| shape | 1,024 elements | 193.0 | 73.0 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 450.0 | 2.64× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| unravel index | 1,024 elements | 2,183.5 | 822.5 | 2.65× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,445.7 | 38,916.6 | 2.66× faster |
| shape | 3 elements | 191.5 | 72.0 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 890.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 810.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,200.0 | 450.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 680.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 680.0 | 2.69× faster |
| interp.periodic | 1,024 elements | 24,976.0 | 9,265.5 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| divmod | 3 elements | 545.3 | 201.6 | 2.70× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| nonzero | 3 elements | 405.5 | 149.5 | 2.71× faster |
| Output reuse: stack | 8 × 3, float64 | 1,655.0 | 610.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 287.5 | 105.5 | 2.73× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,200.0 | 440.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,800.0 | 2.73× faster |
| diagonal | 1 × 3 | 525.0 | 192.0 | 2.73× faster |
| transpose | 16 × 64 | 329.5 | 120.5 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| transpose | 1 × 3 | 330.5 | 120.5 | 2.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 640.0 | 2.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 620.0 | 2.76× faster |
| Array method: any | 3 elements | 721.5 | 261.0 | 2.76× faster |
| eye | 2 × 2 | 752.5 | 272.0 | 2.77× faster |
| array equal | 1,024 elements | 1,132.5 | 409.0 | 2.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,950.0 | 700.0 | 2.79× faster |
| outer | 1,024 elements | 6,383.0 | 2,283.5 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 999.9 | 2.80× faster |
| eye | 32 × 32 | 1,014.0 | 362.0 | 2.80× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,867.0 | 6,015.5 | 2.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,040.0 | 2.81× faster |
| clip | 1,024 elements | 1,646.9 | 586.5 | 2.81× faster |
| flip | 3 elements | 362.5 | 129.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 3,800.0 | 2.83× faster |
| diagonal | 32 × 32 | 540.5 | 191.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,285.0 | 19,793.5 | 2.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,900.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| Output reuse: sum | 512 × 3, float64 | 4,870.0 | 1,710.0 | 2.85× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,160.0 | 1,460.0 | 2.85× faster |
| squared distance | 1,024 elements | 1,269.0 | 445.2 | 2.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| flip | 1,024 elements | 365.5 | 128.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| Arguments: index range | 512 × 3, float64 | 18,270.0 | 6,390.0 | 2.86× faster |
| count nonzero | 3 elements | 223.5 | 78.0 | 2.87× faster |
| stack | 1,024 elements | 1,782.4 | 620.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| full like | 1,024 elements | 869.5 | 301.5 | 2.88× faster |
| array equiv | 3 elements | 1,075.0 | 372.5 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,200.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 770.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 630.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 730.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,460.0 | 500.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 5,200.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 601.0 | 203.0 | 2.96× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| all | 1,024 elements | 1,393.5 | 470.0 | 2.96× faster |
| random.randint | 1,024 elements | 8,857.0 | 2,978.0 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,300.0 | 2.98× faster |
| arange | 1,024 elements | 622.9 | 208.2 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 5,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 480.0 | 160.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 480.0 | 160.0 | 3.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 765.0 | 3.01× faster |
| int64 | scalar 3 | 214.0 | 71.0 | 3.01× faster |
| trace | 32 × 32 | 759.0 | 251.5 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,500.0 | 3.02× faster |
| fliplr | 3 elements | 287.5 | 95.0 | 3.03× faster |
| fliplr | 1,024 elements | 286.0 | 94.0 | 3.04× faster |
| int64 | scalar 1,024 | 214.5 | 70.5 | 3.04× faster |
| intp | scalar 1,024 | 213.0 | 70.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 630.0 | 3.05× faster |
| diff | 1,024 elements | 1,630.5 | 534.5 | 3.05× faster |
| Arguments: interp period | 512 elements | 9,785.0 | 3,205.0 | 3.05× faster |
| Array method: sum | 1,024 elements | 519.8 | 170.2 | 3.05× faster |
| ix  | 3 elements | 1,692.1 | 554.0 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 900.0 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 453.5 | 148.4 | 3.06× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,225.0 | 1,055.0 | 3.06× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,664.5 | 543.5 | 3.06× faster |
| intp | scalar 3 | 213.0 | 69.5 | 3.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| matmul | 1,024 elements | 887.0 | 288.4 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,250.0 | 730.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| trace | 1 × 3 | 743.0 | 240.5 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,656.5 | 535.5 | 3.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| linspace: dtype=float64 | 512 samples | 3,505.0 | 1,130.0 | 3.10× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 490.0 | 3.10× faster |
| squeeze | 1 × 3 | 248.5 | 80.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,030.0 | 650.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| array equal | 3 elements | 857.0 | 274.0 | 3.13× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 488.9 | 156.1 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,717.5 | 547.0 | 3.14× faster |
| round | 1,024 elements | 881.5 | 280.4 | 3.14× faster |
| frombuffer.offset | 3 elements | 412.0 | 131.0 | 3.15× faster |
| positive | 1,024 elements | 628.5 | 199.7 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 131.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| matmul | 3 elements | 449.9 | 141.5 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 465.0 | 3.18× faster |
| Output reuse: std | 512 × 3, float64 | 15,690.0 | 4,920.0 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 310.0 | 3.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 310.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.9 | 157.9 | 3.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.4 | 158.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,516.0 | 5,402.7 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 690.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| squared length | 128 values, stepped bool | 219.5 | 67.5 | 3.25× faster |
| around | 1,024 elements | 918.0 | 282.0 | 3.26× faster |
| stack | 3 elements | 1,384.3 | 425.2 | 3.26× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,657.0 | 508.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 900.0 | 3.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 660.0 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| ix  | 1,024 elements | 1,764.7 | 535.7 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.1 | 159.2 | 3.30× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.6 | 162.5 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| random.rand | 3 elements | 427.5 | 128.0 | 3.34× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.7 | 151.2 | 3.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,775.0 | 530.0 | 3.35× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,102.0 | 626.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,437.2 | 1,319.5 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 530.4 | 157.3 | 3.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 240.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.0 | 600.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,569.5 | 461.0 | 3.40× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.1 | 153.3 | 3.41× faster |
| Array method: sum | 3 elements | 365.8 | 107.3 | 3.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 850.0 | 3.41× faster |
| Arguments: searchsorted right | 512 elements | 785.0 | 230.0 | 3.41× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.3 | 149.5 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Array method: any | 1,024 elements | 900.0 | 262.5 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 523.6 | 152.4 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.8 | 120.7 | 3.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,000.0 | 3.45× faster |
| broadcast arrays | 1,024 elements | 946.0 | 274.0 | 3.45× faster |
| linspace: dtype=int64 | 512 samples | 4,270.0 | 1,230.0 | 3.47× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.8 | 147.7 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| diff | 3 elements | 1,337.5 | 384.5 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,710.5 | 490.5 | 3.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 260.0 | 3.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 260.0 | 3.50× faster |
| flatnonzero | 3 elements | 752.0 | 214.5 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 558.9 | 159.3 | 3.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 1,340.0 | 3.51× faster |
| moveaxis | 1 × 3 | 2,155.0 | 613.0 | 3.52× faster |
| distance | 1,024 elements | 1,758.6 | 500.1 | 3.52× faster |
| 2D vector addition | existing row, tuple as left operand | 422.8 | 120.2 | 3.52× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,080.0 | 1,440.0 | 3.53× faster |
| 3D vector addition | indexed row, tuple as right operand | 551.2 | 156.2 | 3.53× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,021.5 | 1,422.5 | 3.53× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.9 | 151.5 | 3.53× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.0 | 260.0 | 3.54× faster |
| moveaxis | 16 × 64 | 2,166.0 | 611.5 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 1,960.0 | 3.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,000.0 | 3.55× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,610.0 | 735.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| count nonzero | 128 values, packed bool | 194.0 | 54.5 | 3.56× faster |
| integer true divide | 3 elements, int64 | 525.8 | 147.6 | 3.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,850.0 | 1,640.0 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 7,943.5 | 2,217.5 | 3.58× faster |
| identity | 32 × 32 | 1,407.0 | 392.5 | 3.58× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 850.0 | 3.59× faster |
| ones like | 1,024 elements | 1,024.0 | 285.0 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 536.7 | 149.3 | 3.59× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.4 | 120.2 | 3.60× faster |
| nonzero | 1,024 elements | 2,303.0 | 640.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.8 | 122.6 | 3.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| ravel multi index | 3 elements | 648.0 | 178.0 | 3.64× faster |
| integer operator.matmul | 3 elements, int64 | 458.3 | 125.4 | 3.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 431.6 | 117.8 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 551.1 | 150.1 | 3.67× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.4 | 120.4 | 3.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 770.0 | 3.68× faster |
| squared length | 128 values, packed bool | 195.0 | 53.0 | 3.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,365.0 | 3.68× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 832.0 | 225.0 | 3.70× faster |
| radians | 1,024 elements | 1,184.4 | 320.2 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 500.0 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.9 | 120.6 | 3.71× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,092.1 | 7,039.0 | 3.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 444.9 | 120.0 | 3.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,200.0 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,790.0 | 1,020.0 | 3.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.6 | 114.1 | 3.72× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,717.5 | 461.5 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,644.5 | 1,245.0 | 3.73× faster |
| where | 3 elements | 481.4 | 129.0 | 3.73× faster |
| integer divide | 3 elements, int64 | 541.1 | 144.9 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,250.0 | 870.0 | 3.74× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 878.5 | 234.5 | 3.75× faster |
| broadcast arrays | 3 elements | 1,032.5 | 275.5 | 3.75× faster |
| vecdot | 3 elements | 410.5 | 109.5 | 3.75× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 200.0 | 3.75× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 160.0 | 3.75× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,679.0 | 444.5 | 3.78× faster |
| fromiter | 1,024 elements | 13,564.0 | 3,586.0 | 3.78× faster |
| hstack | 1,024 elements | 1,355.4 | 358.2 | 3.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 455.3 | 120.3 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| operator.matmul | 1,024 elements | 914.0 | 241.0 | 3.79× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,329.0 | 5,878.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: mean | 512 × 3, float64 | 5,970.0 | 1,570.0 | 3.80× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,224.0 | 46,553.5 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as right operand | 459.0 | 119.8 | 3.83× faster |
| identity | 2 × 2 | 1,130.5 | 294.5 | 3.84× faster |
| flatnonzero | 1,024 elements | 2,667.5 | 694.0 | 3.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,480.0 | 2,460.0 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,089.5 | 46,132.5 | 3.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 850.0 | 220.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 458.0 | 118.0 | 3.88× faster |
| Array method: all | 3 elements | 610.8 | 157.3 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.7 | 114.9 | 3.91× faster |
| broadcast shapes | 1,024 elements | 906.0 | 232.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| dot | 1,024 elements | 843.9 | 215.5 | 3.92× faster |
| rollaxis | 1 × 3 | 531.0 | 135.5 | 3.92× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,676.5 | 427.0 | 3.93× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,160.0 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 457.8 | 115.8 | 3.95× faster |
| broadcast shapes | 3 elements | 915.0 | 231.0 | 3.96× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,052.0 | 5,816.0 | 3.96× faster |
| 3D vector addition | existing row, tuple as right operand | 473.9 | 119.5 | 3.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 480.0 | 3.98× faster |
| squared length | 1,024 elements | 821.0 | 206.2 | 3.98× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 52,885.0 | 13,266.0 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,103.5 | 3,015.5 | 4.01× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 871.5 | 217.0 | 4.02× faster |
| inner | 1,024 elements | 966.5 | 240.5 | 4.02× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,600.0 | 3,133.5 | 4.02× faster |
| integer operator.true divide | 3 elements, int64 | 549.2 | 136.3 | 4.03× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,075.0 | 1,010.0 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.5 | 109.8 | 4.04× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,080.0 | 1,010.0 | 4.04× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,974.0 | 4,184.5 | 4.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,385.0 | 340.0 | 4.07× faster |
| Arguments: var correction | 512 × 3, float64 | 14,465.0 | 3,540.0 | 4.09× faster |
| array split | 1,024 elements | 4,404.0 | 1,076.5 | 4.09× faster |
| deg2rad | 1,024 elements | 1,272.9 | 311.1 | 4.09× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,350.0 | 3,750.0 | 4.09× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 500.0 | 4.10× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,402.5 | 1,073.5 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 15,160.0 | 3,670.0 | 4.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 1,500.0 | 4.13× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 103,065.5 | 24,934.5 | 4.13× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,477.0 | 14,629.0 | 4.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,420.0 | 3,485.0 | 4.14× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,035.0 | 1,690.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 599.9 | 4.17× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,037.0 | 6,242.0 | 4.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,005.0 | 720.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector addition | existing row, tuple as left operand | 485.0 | 115.4 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| expand dims | 1,024 elements | 1,262.5 | 299.0 | 4.22× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,410.0 | 570.0 | 4.23× faster |
| zeros like: dtype=bool | 8 elements | 805.0 | 190.0 | 4.24× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 370.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,394.5 | 5,020.3 | 4.26× faster |
| repeat | 1,024 elements | 1,952.0 | 457.0 | 4.27× faster |
| broadcast to | 1,024 elements | 1,735.5 | 405.5 | 4.28× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,450.0 | 570.0 | 4.30× faster |
| full | 3 elements | 480.5 | 111.0 | 4.33× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,699.0 | 392.0 | 4.33× faster |
| rollaxis | 16 × 64 | 591.0 | 135.5 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,175.0 | 5,995.0 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,330.0 | 990.0 | 4.37× faster |
| expand dims | 3 elements | 1,307.0 | 298.5 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,464.5 | 1,014.5 | 4.40× faster |
| Array protocol: iter | 1,024 int64 elements | 22,871.0 | 5,193.1 | 4.40× faster |
| indices | 32 × 32 | 2,388.5 | 541.5 | 4.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 950.0 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 650.0 | 4.43× faster |
| interp.unordered | 3 elements | 565.5 | 127.5 | 4.44× faster |
| Output reuse: prod | 512 × 3, float64 | 4,315.0 | 970.0 | 4.45× faster |
| full like | 3 elements | 619.5 | 139.0 | 4.46× faster |
| meshgrid | two 3-element vectors | 7,176.0 | 1,601.0 | 4.48× faster |
| argwhere | 1,024 elements | 3,490.2 | 770.6 | 4.53× faster |
| split | 1,024 elements | 4,906.5 | 1,081.5 | 4.54× faster |
| array split | 3 elements | 3,860.0 | 845.5 | 4.57× faster |
| broadcast to | 3 elements | 1,815.5 | 397.5 | 4.57× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,018.5 | 10,067.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,640.0 | 6,265.0 | 4.57× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,600.0 | 6,630.0 | 4.62× faster |
| interp | 3 elements | 584.5 | 126.5 | 4.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 190.0 | 4.63× faster |
| 2D vector cross product | pre-existing rows | 351.6 | 75.9 | 4.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 550.0 | 4.64× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,451.0 | 2,896.0 | 4.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,930.0 | 1,490.0 | 4.65× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,470.0 | 2,892.0 | 4.66× faster |
| operator.matmul | 3 elements | 477.5 | 102.5 | 4.66× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,650.0 | 2,500.0 | 4.66× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 1,120.0 | 4.66× faster |
| split | 3 elements | 4,376.5 | 938.0 | 4.67× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 280.0 | 4.68× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 160.0 | 4.69× faster |
| Output reuse: stack | 512 × 3, float64 | 4,980.0 | 1,060.0 | 4.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,290.0 | 6,230.0 | 4.70× faster |
| unique: return index | 512 elements | 8,650.0 | 1,835.0 | 4.71× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 180.0 | 4.72× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,010.1 | 5,915.0 | 4.74× faster |
| repeat | 3 elements | 661.0 | 139.5 | 4.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,191.5 | 5,486.5 | 4.77× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,960.0 | 1,030.0 | 4.82× faster |
| dot | 3 elements | 358.2 | 74.0 | 4.84× faster |
| zeros like | 1,024 elements | 975.2 | 201.1 | 4.85× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 388.5 | 80.0 | 4.86× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 210.0 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,400.0 | 4.88× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,125.0 | 42,262.0 | 4.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,835.0 | 785.0 | 4.89× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 389.5 | 79.5 | 4.90× faster |
| rad2deg | 1,024 elements | 1,186.7 | 241.8 | 4.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 260.0 | 4.92× faster |
| isneginf | 1,024 elements | 1,216.0 | 247.0 | 4.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 520.0 | 4.94× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,220.0 | 650.0 | 4.95× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,757.0 | 6,584.0 | 4.98× faster |
| prod | 1,024 elements | 2,216.5 | 445.5 | 4.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| take | 3 elements | 703.0 | 140.5 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 370.0 | 5.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,870.0 | 370.0 | 5.05× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,245.0 | 640.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,000.0 | 590.0 | 5.08× faster |
| array | 1,024 elements | 18,688.0 | 3,675.2 | 5.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,605.0 | 5,035.0 | 5.09× faster |
| 2D vector dot product | pre-existing rows | 372.4 | 73.1 | 5.09× faster |
| Array method: mean | 1,024 elements | 1,621.0 | 317.5 | 5.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,840.0 | 5,060.0 | 5.11× faster |
| 3D vector dot product | pre-existing rows | 380.0 | 74.1 | 5.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,990.0 | 970.0 | 5.14× faster |
| degrees | 1,024 elements | 1,239.6 | 240.7 | 5.15× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,000.0 | 970.0 | 5.15× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,100.0 | 5,630.0 | 5.17× faster |
| cross | 1,024 × 3 | 17,047.0 | 3,283.9 | 5.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| interp | 1,024 elements | 3,339.5 | 641.5 | 5.21× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,150.0 | 5,595.0 | 5.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 340.0 | 5.24× faster |
| Output reuse: take | 512 × 3, float64 | 2,205.0 | 420.0 | 5.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 3D vector squared length | pre-existing rows | 393.8 | 74.5 | 5.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,445.0 | 5,000.0 | 5.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,590.0 | 5,010.0 | 5.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 160.0 | 5.31× faster |
| linalg.det | 32 × 32 | 6,311.3 | 1,187.1 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| inner | 3 elements | 518.0 | 97.0 | 5.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,975.0 | 930.0 | 5.35× faster |
| determinant | 32 × 32 | 6,330.6 | 1,182.5 | 5.35× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,695.0 | 500.0 | 5.39× faster |
| hstack | 3 elements | 934.9 | 171.0 | 5.47× faster |
| Array method: mean | 3 elements | 1,408.0 | 257.0 | 5.48× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,550.0 | 5.49× faster |
| Arguments: unique options | 512 elements | 16,575.0 | 3,005.1 | 5.52× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,085.5 | 1,278.5 | 5.54× faster |
| 2D vector squared length | pre-existing rows | 407.8 | 73.5 | 5.55× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,490.0 | 1,710.0 | 5.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| squared length | 3 elements | 394.8 | 70.7 | 5.58× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,579.0 | 36,864.0 | 5.60× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,637.5 | 1,184.0 | 5.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 315.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 31,805.0 | 5,640.0 | 5.64× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 36,070.5 | 6,324.0 | 5.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,600.0 | 280.0 | 5.71× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| diagflat | 32 elements | 2,571.5 | 448.5 | 5.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 190.0 | 5.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,235.0 | 1,780.0 | 5.75× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,943.0 | 678.5 | 5.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,188.1 | 203.9 | 5.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,325.0 | 1,750.0 | 5.90× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.0 | 180.0 | 5.92× faster |
| ones | 3 elements | 548.6 | 92.5 | 5.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,850.0 | 2,840.0 | 5.93× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 225.0 | 5.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,755.0 | 1,785.0 | 6.03× faster |
| isclose | 1,024 elements | 10,765.0 | 1,767.0 | 6.09× faster |
| linspace: dtype=int64 | 8 samples | 3,495.0 | 570.0 | 6.13× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,458.5 | 4,795.5 | 6.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| argmax | 3 elements | 782.5 | 126.5 | 6.19× faster |
| around | 3 elements | 728.5 | 117.5 | 6.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,050.0 | 330.0 | 6.21× faster |
| Output reuse: amax | 8 × 3, float64 | 1,500.0 | 240.0 | 6.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,250.0 | 200.0 | 6.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 320.0 | 6.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,825.0 | 290.0 | 6.29× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,782.6 | 3,918.0 | 6.33× faster |
| Output reuse: any | 8 × 3, float64 | 1,405.0 | 220.0 | 6.39× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,257.5 | 196.5 | 6.40× faster |
| random.uniform | 3 elements | 1,149.0 | 179.5 | 6.40× faster |
| sum | 1,024 elements | 1,133.0 | 176.8 | 6.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,100.0 | 6.45× faster |
| argmin | 3 elements | 794.0 | 123.0 | 6.46× faster |
| Output reuse: amin | 8 × 3, float64 | 1,485.0 | 230.0 | 6.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 3,455.0 | 530.0 | 6.52× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,145.0 | 175.0 | 6.54× faster |
| diagflat | 3 elements | 2,276.5 | 346.5 | 6.57× faster |
| linspace | 1,024 elements | 3,207.1 | 488.0 | 6.57× faster |
| isposinf | 1,024 elements | 1,545.0 | 235.0 | 6.57× faster |
| Output reuse: all | 8 × 3, float64 | 1,390.0 | 210.0 | 6.62× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,723.0 | 1,166.5 | 6.62× faster |
| linspace: dtype=float64 | 8 samples | 3,055.0 | 460.0 | 6.64× faster |
| round | 3 elements | 664.9 | 99.6 | 6.68× faster |
| ones like | 3 elements | 773.5 | 115.5 | 6.70× faster |
| linspace: retstep=True | 8 samples | 2,685.0 | 400.0 | 6.71× faster |
| isneginf | 3 elements | 828.5 | 122.0 | 6.79× faster |
| linspace: dtype=bool | 8 samples | 3,260.0 | 480.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| unique: return index | 8 elements | 2,795.0 | 410.0 | 6.82× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 155.0 | 6.84× faster |
| ptp | 3 elements | 1,352.5 | 197.5 | 6.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,345.0 | 2,370.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 489.0 | 70.5 | 6.94× faster |
| tile | 1,024 elements | 2,250.0 | 322.0 | 6.99× faster |
| argsort | 3 elements, non-monotonic | 910.5 | 130.0 | 7.00× faster |
| Arguments: interp period | 8 elements | 5,885.0 | 840.0 | 7.01× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 260.0 | 7.12× faster |
| fabs | 1,024 elements | 2,195.5 | 305.5 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| allclose | 1,024 elements | 11,880.5 | 1,647.5 | 7.21× faster |
| zeros like | 3 elements | 686.5 | 94.3 | 7.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,650.0 | 1,050.0 | 7.29× faster |
| linspace: endpoint=False | 8 samples | 2,480.0 | 340.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| any | 3 elements | 1,188.5 | 161.0 | 7.38× faster |
| cumsum | 3 elements | 1,026.0 | 138.5 | 7.41× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 1,700.0 | 7.41× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,700.0 | 7.47× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 240.0 | 7.58× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,347.0 | 177.5 | 7.59× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,381.5 | 182.0 | 7.59× faster |
| outer | 3 elements | 1,339.5 | 176.0 | 7.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,090.0 | 1,850.0 | 7.62× faster |
| prod | 3 elements | 963.5 | 125.5 | 7.68× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,336.0 | 173.5 | 7.70× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 190.0 | 7.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,860.0 | 240.0 | 7.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| searchsorted | 3 elements | 774.0 | 99.5 | 7.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 850.0 | 7.88× faster |
| cumprod | 3 elements | 953.8 | 120.7 | 7.90× faster |
| indices | 2 × 2 | 1,664.5 | 209.0 | 7.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 850.0 | 8.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| isposinf | 3 elements | 1,008.5 | 125.5 | 8.04× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,767.5 | 219.0 | 8.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 380.0 | 8.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 900.0 | 8.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 900.0 | 8.22× faster |
| squared distance | 3 elements | 617.7 | 72.7 | 8.50× faster |
| 2D vector squared distance | pre-existing rows | 649.4 | 76.3 | 8.51× faster |
| mean | 1,024 elements | 1,881.5 | 221.0 | 8.51× faster |
| sum | 3 elements | 967.2 | 113.6 | 8.51× faster |
| 3D vector squared distance | pre-existing rows | 649.1 | 76.2 | 8.52× faster |
| amax | 3 elements | 931.2 | 108.8 | 8.56× faster |
| any | 1,024 elements | 1,387.5 | 161.5 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 450.0 | 52.0 | 8.65× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,000.0 | 230.0 | 8.70× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 448.5 | 51.5 | 8.71× faster |
| interp.periodic | 3 elements | 5,634.5 | 646.0 | 8.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 800.0 | 8.81× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,472.5 | 164.0 | 8.98× faster |
| std | 1,024 elements | 6,371.5 | 699.5 | 9.11× faster |
| amin | 3 elements | 986.4 | 108.1 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| var | 1,024 elements | 5,717.5 | 624.0 | 9.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| roll | 1,024 elements | 4,604.5 | 492.5 | 9.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| nansum | 1,024 elements, finite/NaN | 4,919.0 | 525.0 | 9.37× faster |
| 3D vector length (norm) | pre-existing rows | 748.5 | 78.8 | 9.50× faster |
| interp.unordered | 1,024 elements | 44,662.0 | 4,669.0 | 9.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,900.0 | 915.0 | 9.73× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,630.0 | 167.5 | 9.73× faster |
| 2D vector length (norm) | pre-existing rows | 782.3 | 79.4 | 9.85× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 200.0 | 9.90× faster |
| Output reuse: any | 512 × 3, float64 | 5,170.0 | 520.0 | 9.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,060.0 | 1,710.0 | 9.98× faster |
| 3D vector distance | pre-existing rows | 1,048.7 | 105.0 | 9.99× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,841.5 | 583.0 | 10.02× faster |
| linalg.norm | 3 elements | 790.3 | 78.8 | 10.03× faster |
| clip | 3 elements | 1,389.7 | 138.1 | 10.06× faster |
| all | 3 elements | 1,144.8 | 113.6 | 10.08× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,930.0 | 190.0 | 10.16× faster |
| distance | 3 elements | 1,097.2 | 107.8 | 10.18× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 240.0 | 10.38× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,786.5 | 1,900.5 | 10.41× faster |
| 2D vector distance | pre-existing rows | 1,083.4 | 103.5 | 10.47× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,452.5 | 231.0 | 10.62× faster |
| mean | 3 elements | 1,653.0 | 154.5 | 10.70× faster |
| Output reuse: all | 512 × 3, float64 | 5,050.0 | 470.0 | 10.74× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,731.0 | 160.0 | 10.82× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 520.0 | 10.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,250.0 | 650.0 | 11.15× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,686.5 | 151.0 | 11.17× faster |
| determinant | 3 × 3 | 1,487.7 | 131.6 | 11.30× faster |
| Output reuse: var | 8 × 3, float64 | 5,550.0 | 490.0 | 11.33× faster |
| random.randint | 3 elements | 2,706.5 | 230.5 | 11.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: std | 8 × 3, float64 | 5,860.0 | 490.0 | 11.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,968.0 | 1,667.5 | 11.97× faster |
| linalg.det | 3 × 3 | 1,585.9 | 132.3 | 11.99× faster |
| linspace | 3 elements | 2,448.1 | 200.3 | 12.22× faster |
| unique: axis=0, return counts | 512 × 2 | 142,645.0 | 11,590.0 | 12.31× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 109,257.5 | 8,841.5 | 12.36× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,940.0 | 480.0 | 12.37× faster |
| Arguments: std correction | 8 × 3, float64 | 5,970.0 | 480.0 | 12.44× faster |
| 2D vector normalization | pre-existing rows | 1,187.3 | 95.3 | 12.46× faster |
| unique: axis=0, return index | 512 × 2 | 140,935.1 | 11,205.0 | 12.58× faster |
| normalize | 3 elements | 1,211.4 | 96.3 | 12.58× faster |
| 3D vector normalization | pre-existing rows | 1,232.1 | 96.8 | 12.73× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,930.0 | 230.0 | 12.74× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,855.0 | 1,005.0 | 12.79× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,954.0 | 152.5 | 12.81× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 420.0 | 12.98× faster |
| argwhere | 3 elements | 1,567.8 | 117.4 | 13.35× faster |
| roll | 3 elements | 4,251.5 | 316.5 | 13.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,270.0 | 600.0 | 13.78× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,050.0 | 580.0 | 13.88× faster |
| sum | 128 values, packed bool | 1,313.5 | 94.5 | 13.90× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,910.0 | 11,205.0 | 14.00× faster |
| Arguments: unique equal nan | 8 elements | 5,265.0 | 370.0 | 14.23× faster |
| tile | 3 elements | 1,962.5 | 136.5 | 14.38× faster |
| unique: return counts | 8 elements | 5,370.0 | 365.0 | 14.71× faster |
| Arguments: var correction | 8 × 3, float64 | 5,700.0 | 380.0 | 15.00× faster |
| Arguments: unique options | 8 elements | 8,755.0 | 580.0 | 15.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,825.0 | 580.0 | 15.22× faster |
| Array protocol: contains | 3 int64 elements | 1,005.8 | 65.1 | 15.45× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,720.5 | 813.0 | 15.65× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,640.0 | 360.0 | 15.67× faster |
| nanmin | 3 elements, finite/NaN | 1,686.5 | 105.0 | 16.06× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,590.0 | 11,910.0 | 16.17× faster |
| nanmax | 3 elements, finite/NaN | 1,755.0 | 105.0 | 16.71× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,808.5 | 168.0 | 16.72× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,405.0 | 664.5 | 17.16× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,732.5 | 208.0 | 17.94× faster |
| sum | 16,384 values, packed bool | 8,211.5 | 424.5 | 19.34× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,782.0 | 188.5 | 20.06× faster |
| nansum | 3 elements, finite/NaN | 2,282.0 | 108.5 | 21.03× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,650.0 | 550.0 | 21.18× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,668.1 | 897.5 | 25.26× faster |
| unique | 3 elements | 4,800.0 | 188.4 | 25.48× faster |
| isclose | 3 elements | 8,466.5 | 264.5 | 32.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,125.1 | 720.0 | 32.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,625.0 | 640.0 | 32.23× faster |
| unique: axis=0, return index | 8 × 2 | 16,020.0 | 490.0 | 32.69× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 70,362.5 | 2,127.5 | 33.07× faster |
| std | 3 elements | 5,516.0 | 164.0 | 33.63× faster |
| unique: axis=0, return counts | 8 × 2 | 19,835.0 | 530.0 | 37.42× faster |
| var | 3 elements | 4,897.5 | 116.5 | 42.04× faster |
| allclose | 3 elements | 9,664.0 | 142.0 | 68.06× faster |
| Array protocol: repr | 3 int64 elements | 13,021.5 | 112.4 | 115.85× faster |
| cross | 3 elements | 11,075.5 | 94.6 | 117.08× faster |
| 3D vector cross product | pre-existing rows | 11,513.5 | 94.1 | 122.35× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,443.1 | 171.0 | 125.40× faster |
| coplanar | 4 points | 13,499.5 | 50.0 | 269.99× faster |
| coplanar | 1,024 points | 706,117.5 | 976.0 | 723.48× faster |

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
