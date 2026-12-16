# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:22 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **3.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 149.3 | 169.2 | 1.13× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 149.3 | 169.2 | 1.13× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 149.3 | 159.2 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.4 | 61.4 | 1.05× slower |
| Array method: tolist **NumPy wins** | 3 elements | 117.8 | 121.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.9 | 61.4 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.9 | 60.9 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 49.6 | 50.3 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.9 | 60.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 49.4 | 49.5 | 1.00× slower |
| Output reuse: square | 512 × 3, float64 | 418.0 | 418.0 | same speed |
| Array method: tolist | 1,024 elements | 15,274.2 | 15,117.7 | 1.01× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.9 | 124.4 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,325.2 | 78,161.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,551.9 | 65,760.5 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 149.3 | 139.4 | 1.07× faster |
| Array method: tobytes | 3 elements | 86.9 | 80.8 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,200.0 | 1.08× faster |
| Array method: transpose | 1,024 elements | 167.3 | 153.8 | 1.09× faster |
| Array method: transpose | 3 elements | 182.2 | 166.3 | 1.10× faster |
| Output reuse: sqrt | 512 × 3, float64 | 706.7 | 637.0 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,114.7 | 990.3 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 190.2 | 167.8 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,033.1 | 910.9 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,226.0 | 48,337.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.3 | 139.3 | 1.14× faster |
| Array method: reshape | 1,024 elements | 154.8 | 134.8 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,200.5 | 1,038.8 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 245.6 | 211.0 | 1.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,200.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| in-place power | 3 elements | 697.0 | 597.0 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,700.0 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 164.2 | 139.3 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,092.9 | 59,332.6 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 899.9 | 750.0 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 750.0 | 1.20× faster |
| zeros | 1,024 elements | 190.9 | 157.9 | 1.21× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 617.1 | 507.6 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 6,900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: tobytes | 1,024 elements | 208.1 | 169.2 | 1.23× faster |
| count nonzero | 1,024 elements | 438.4 | 356.0 | 1.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 1,900.0 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 750.0 | 600.0 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| float64 | scalar 3 | 106.8 | 82.9 | 1.29× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,155.0 | 2,448.3 | 1.29× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,076.1 | 4,707.6 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| Array method: ravel | 3 elements | 105.6 | 81.5 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 106.1 | 81.4 | 1.30× faster |
| Output reuse: isfinite | 512 × 3, float64 | 403.1 | 308.5 | 1.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,300.0 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,584.9 | 8,844.9 | 1.31× faster |
| Output reuse: add | 512 × 3, float64 | 567.3 | 432.9 | 1.31× faster |
| Output reuse: signbit | 512 × 3, float64 | 368.3 | 278.7 | 1.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 408.1 | 308.5 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,289.9 | 8,499.9 | 1.33× faster |
| flip | 3 elements | 329.5 | 247.6 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 750.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 600.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 899.9 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 899.5 | 1.33× faster |
| iterable | 3 elements | 99.4 | 74.4 | 1.34× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 1,000.0 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 418.0 | 308.5 | 1.35× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,046.5 | 5,195.3 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 950.0 | 700.0 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 950.0 | 700.0 | 1.36× faster |
| Array method: reshape | 3 elements | 155.3 | 114.3 | 1.36× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,950.0 | 9,500.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| float64 | scalar 1,024 | 106.3 | 77.9 | 1.36× faster |
| Output reuse: rint | 512 × 3, float64 | 408.1 | 298.6 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 799.9 | 1.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,150.0 | 5,900.0 | 1.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,040.0 | 746.4 | 1.39× faster |
| true divide | 1,024 elements | 426.3 | 305.5 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| minimum | 1,024 elements | 409.8 | 292.2 | 1.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,900.0 | 1.41× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,899.9 | 8,414.9 | 1.41× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 850.0 | 600.0 | 1.42× faster |
| divide | 1,024 elements | 428.8 | 301.5 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: bincount weights | 8 elements | 348.3 | 243.8 | 1.43× faster |
| maximum | 1,024 elements | 413.3 | 288.2 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| isnan | 1,024 elements | 310.5 | 215.7 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 5,900.0 | 1.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 502.6 | 348.4 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,171.4 | 810.7 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,250.0 | 5,700.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,446.3 | 1,683.9 | 1.45× faster |
| take | 1,024 elements | 1,225.7 | 841.8 | 1.46× faster |
| var | 1,024 elements | 5,150.9 | 3,514.8 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 716.6 | 487.7 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| nvarray | 3 elements | 118.9 | 80.6 | 1.48× faster |
| Arguments: empty like shape | 8 × 3, float64 | 308.6 | 209.0 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 706.7 | 477.8 | 1.48× faster |
| empty | 3 elements | 116.0 | 77.9 | 1.49× faster |
| frombuffer.writable | 3 elements | 156.8 | 104.8 | 1.50× faster |
| fmin | 1,024 elements | 421.9 | 281.6 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.4 | 219.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,269.7 | 2,846.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 597.2 | 398.1 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 388.2 | 258.7 | 1.50× faster |
| in-place bitwise or | 3 elements | 896.0 | 597.0 | 1.50× faster |
| zeros | 3 elements | 119.1 | 79.2 | 1.50× faster |
| sqrt | 1,024 elements | 494.1 | 327.1 | 1.51× faster |
| Output reuse: divide | 512 × 3, float64 | 661.9 | 437.9 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.8 | 308.5 | 1.52× faster |
| square | 1,024 elements | 383.4 | 252.6 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 408.1 | 268.7 | 1.52× faster |
| isfinite | 1,024 elements | 330.0 | 217.2 | 1.52× faster |
| add | 1,024 elements | 409.7 | 269.5 | 1.52× faster |
| floor divide | 1,024 elements | 4,208.0 | 2,766.3 | 1.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,050.0 | 1.52× faster |
| frombuffer.writable | 1,024 elements | 159.8 | 104.8 | 1.52× faster |
| where(condition): 1d | 8 elements | 290.0 | 190.0 | 1.53× faster |
| multiply | 1,024 elements | 406.4 | 265.3 | 1.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| flip | 1,024 elements | 325.0 | 211.7 | 1.54× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 338.4 | 219.0 | 1.55× faster |
| fmin | 3 elements | 239.6 | 154.8 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| fmax | 1,024 elements | 437.4 | 281.6 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 899.9 | 1.56× faster |
| empty | 1,024 elements | 144.8 | 93.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 2,400.0 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,450.0 | 5,400.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 796.2 | 507.6 | 1.57× faster |
| in-place power | 1,024 elements | 1,094.0 | 696.5 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,955.7 | 1,244.1 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.5 | 700.0 | 1.57× faster |
| var | 3 elements | 4,550.3 | 2,885.2 | 1.58× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 6,400.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,800.0 | 6,200.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 368.6 | 232.7 | 1.58× faster |
| random.rand | 1,024 elements | 3,733.5 | 2,343.8 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,850.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 399.1 | 250.2 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 750.5 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 1,194.0 | 746.5 | 1.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,800.5 | 5,500.0 | 1.60× faster |
| fromiter | 3 elements | 392.6 | 245.3 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 349.5 | 218.1 | 1.60× faster |
| Output reuse: sign | 512 × 3, float64 | 846.0 | 527.5 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,648.4 | 4,120.4 | 1.61× faster |
| Output reuse: floor | 512 × 3, float64 | 418.1 | 258.8 | 1.62× faster |
| square | 3 elements | 201.7 | 124.8 | 1.62× faster |
| nvarray | 1,024 elements | 195.1 | 120.4 | 1.62× faster |
| log1p | 3 elements | 212.2 | 130.8 | 1.62× faster |
| Output reuse: ceil | 512 × 3, float64 | 428.0 | 263.8 | 1.62× faster |
| trunc | 3 elements | 243.1 | 149.8 | 1.62× faster |
| around.decimals | 1,024 elements | 1,976.1 | 1,217.2 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 442.0 | 272.1 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 696.7 | 428.0 | 1.63× faster |
| Output reuse: clip | 512 × 3, float64 | 1,572.5 | 965.4 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 437.9 | 268.7 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 367.2 | 224.7 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 366.0 | 223.9 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,400.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 567.3 | 346.8 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| array | 3 elements | 202.5 | 123.5 | 1.64× faster |
| arcsin | 1,024 elements | 3,850.3 | 2,345.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,071.0 | 1,260.9 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,150.0 | 700.0 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 736.5 | 447.9 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 736.5 | 447.9 | 1.64× faster |
| arctan | 1,024 elements | 3,212.3 | 1,951.1 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,700.0 | 1.65× faster |
| remainder | 3 elements | 231.0 | 140.2 | 1.65× faster |
| Array method: all | 1,024 elements | 723.9 | 439.3 | 1.65× faster |
| Array method: copy | 1,024 elements | 300.2 | 181.9 | 1.65× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,750.5 | 5,900.0 | 1.65× faster |
| greater | 1,024 elements | 374.0 | 226.2 | 1.65× faster |
| isinf | 1,024 elements | 359.5 | 217.2 | 1.66× faster |
| deg2rad | 3 elements | 199.1 | 120.2 | 1.66× faster |
| Array method: flatten | 1,024 elements | 284.0 | 171.3 | 1.66× faster |
| radians | 3 elements | 200.3 | 120.8 | 1.66× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,345.0 | 3,220.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,000.0 | 1.66× faster |
| greater equal | 1,024 elements | 374.6 | 225.4 | 1.66× faster |
| less equal | 1,024 elements | 372.0 | 223.4 | 1.67× faster |
| isfinite | 3 elements | 208.7 | 125.3 | 1.67× faster |
| Output reuse: degrees | 8 × 3, float64 | 298.6 | 179.2 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 999.9 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| sin out | 8 elements | 300.0 | 180.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place mod | 3 elements | 995.0 | 597.0 | 1.67× faster |
| in-place left shift | 3 elements | 995.0 | 597.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 348.4 | 209.0 | 1.67× faster |
| equal | 1,024 elements | 374.8 | 224.7 | 1.67× faster |
| less | 1,024 elements | 375.6 | 225.0 | 1.67× faster |
| rint | 1,024 elements | 358.5 | 214.7 | 1.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,550.0 | 1.68× faster |
| Array method: copy | 3 elements | 161.3 | 96.0 | 1.68× faster |
| Array method: flatten | 3 elements | 159.6 | 94.8 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| bitwise and | 1,024 elements | 433.2 | 256.5 | 1.69× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 353.3 | 209.1 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 437.9 | 258.8 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| signbit | 3 elements | 210.7 | 124.3 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 587.9 | 345.9 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 338.4 | 199.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 5,700.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| indices | 32 × 32 | 2,187.3 | 1,280.6 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,194.0 | 697.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,194.0 | 697.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,194.0 | 697.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: astype dtype | 8 × 3, float64 | 238.8 | 139.3 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 358.3 | 209.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 699.9 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 699.9 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 390.8 | 227.7 | 1.72× faster |
| fmin.different | 1,024 elements | 420.9 | 245.1 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 390.1 | 227.1 | 1.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,600.0 | 1.72× faster |
| sqrt out | 8 elements | 275.0 | 160.0 | 1.72× faster |
| Output reuse: square | 8 × 3, float64 | 273.7 | 159.2 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,150.0 | 5,900.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,750.0 | 1.72× faster |
| integer equal | 1,024 elements, int64 | 365.6 | 212.3 | 1.72× faster |
| power | 1,024 elements | 6,352.8 | 3,685.7 | 1.72× faster |
| Output reuse: concatenate | 8 × 3, float64 | 532.5 | 308.5 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 391.6 | 226.7 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 391.9 | 226.8 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,950.5 | 6,900.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 517.5 | 298.6 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 423.0 | 243.8 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| pow | 1,024 elements | 6,279.7 | 3,614.9 | 1.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 6,100.0 | 1.74× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,599.9 | 3,220.0 | 1.74× faster |
| operator.xor | 1,024 elements | 448.1 | 257.6 | 1.74× faster |
| mod | 3 elements | 231.1 | 132.8 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 396.2 | 227.5 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 396.0 | 227.2 | 1.74× faster |
| bincount | 3 elements | 244.6 | 140.3 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 467.3 | 267.9 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 4,700.0 | 1.74× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 278.6 | 159.2 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 799.9 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 799.9 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 348.3 | 199.0 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 278.7 | 159.2 | 1.75× faster |
| Output reuse: sign | 8 × 3, float64 | 278.7 | 159.2 | 1.75× faster |
| fmin.different | 3 elements | 209.2 | 119.3 | 1.75× faster |
| round.decimals | 1,024 elements | 2,033.5 | 1,159.3 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 453.3 | 258.2 | 1.76× faster |
| bitwise or | 1,024 elements | 453.3 | 258.1 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 250.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 456.9 | 259.4 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,150.0 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,680.0 | 950.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.4 | 303.5 | 1.77× faster |
| bitwise xor | 1,024 elements | 455.1 | 257.0 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,976.3 | 2,796.7 | 1.78× faster |
| arcsinh | 1,024 elements | 6,164.4 | 3,457.4 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,160.0 | 650.0 | 1.78× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,249.5 | 700.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 338.4 | 189.1 | 1.79× faster |
| ndim | 1,024 elements | 162.8 | 90.9 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,400.0 | 1.79× faster |
| iterable | 1,024 elements | 111.8 | 62.4 | 1.79× faster |
| Arguments: bincount weights | 512 elements | 945.5 | 527.5 | 1.79× faster |
| not equal | 1,024 elements | 401.9 | 224.2 | 1.79× faster |
| Output reuse: trunc | 8 × 3, float64 | 268.7 | 149.3 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 268.8 | 149.3 | 1.80× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,263.9 | 701.7 | 1.80× faster |
| integer add | 3 elements, int64 | 221.6 | 122.7 | 1.81× faster |
| true divide | 3 elements | 219.6 | 121.3 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 666.9 | 368.3 | 1.81× faster |
| degrees | 3 elements | 199.5 | 110.1 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 288.6 | 159.2 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 288.7 | 159.2 | 1.81× faster |
| rad2deg | 3 elements | 199.3 | 109.9 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,638.7 | 4,210.0 | 1.81× faster |
| Output reuse: log2 | 8 × 3, float64 | 343.3 | 189.1 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 212.3 | 116.8 | 1.82× faster |
| squeeze | 1 × 16 × 64 | 221.7 | 121.8 | 1.82× faster |
| expm1 | 3 elements | 233.7 | 128.3 | 1.82× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.5 | 3,408.9 | 1.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,800.0 | 1.82× faster |
| arctan | 3 elements | 205.7 | 112.8 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 4,600.5 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 4,650.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 637.0 | 348.3 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,600.0 | 4,700.0 | 1.83× faster |
| empty like | 3 elements | 180.2 | 98.4 | 1.83× faster |
| Output reuse: rint | 8 × 3, float64 | 273.7 | 149.3 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place floor divide | 3 elements | 1,095.0 | 597.0 | 1.83× faster |
| in-place right shift | 3 elements | 1,095.0 | 597.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 421.5 | 229.7 | 1.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,750.5 | 1.84× faster |
| Output reuse: subtract | 512 × 3, float64 | 676.8 | 368.3 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,300.0 | 5,600.0 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,807.3 | 2,069.5 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.0 | 5,000.0 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 348.4 | 189.1 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.4 | 189.1 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,600.0 | 5,750.0 | 1.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| subtract | 1,024 elements | 408.4 | 220.8 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| arcsinh | 3 elements | 263.6 | 142.3 | 1.85× faster |
| signbit | 1,024 elements | 332.0 | 179.2 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,700.0 | 1.85× faster |
| sinh | 3 elements | 255.6 | 137.8 | 1.85× faster |
| size | 1,024 elements | 181.7 | 97.9 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,899.5 | 2,100.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 646.9 | 348.3 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 404.1 | 216.6 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 278.6 | 149.3 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.5 | 1,500.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 278.7 | 149.3 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 278.7 | 149.3 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 278.7 | 149.3 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 278.7 | 149.3 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 278.7 | 149.3 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 278.7 | 149.2 | 1.87× faster |
| arcsin | 3 elements | 246.6 | 131.8 | 1.87× faster |
| copy | 3 elements | 290.6 | 155.3 | 1.87× faster |
| log10 | 3 elements | 212.2 | 113.3 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| concatenate | 1,024 elements | 649.0 | 345.5 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,650.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 637.0 | 338.4 | 1.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,300.0 | 9,700.0 | 1.89× faster |
| integer subtract | 3 elements, int64 | 222.9 | 118.1 | 1.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 8,000.0 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 338.4 | 179.2 | 1.89× faster |
| rint | 3 elements | 237.6 | 125.8 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 507.6 | 268.7 | 1.89× faster |
| integer multiply | 3 elements, int64 | 224.9 | 119.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,900.0 | 4,700.0 | 1.89× faster |
| integer add | 1,024 elements, int64 | 447.6 | 236.3 | 1.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 950.0 | 1.89× faster |
| fabs | 3 elements | 233.2 | 122.8 | 1.90× faster |
| Output reuse: fabs | 8 × 3, float64 | 283.6 | 149.3 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.5 | 5,000.0 | 1.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 999.9 | 1.90× faster |
| Output reuse: copysign | 8 × 3, float64 | 398.1 | 209.0 | 1.90× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 816.2 | 428.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 6,600.0 | 1.91× faster |
| unique: return counts | 512 elements | 6,209.9 | 3,250.0 | 1.91× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 686.7 | 358.3 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: exp | 512 × 3, float64 | 4,618.1 | 2,408.6 | 1.92× faster |
| isinf | 3 elements | 207.7 | 108.3 | 1.92× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 363.3 | 189.1 | 1.92× faster |
| divide | 3 elements | 219.1 | 114.0 | 1.92× faster |
| size | 3 elements | 178.7 | 92.9 | 1.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sinh | 8 × 3, float64 | 403.1 | 209.0 | 1.93× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,829.5 | 7,683.4 | 1.93× faster |
| empty like | 1,024 elements | 196.2 | 101.4 | 1.93× faster |
| log | 3 elements | 246.6 | 127.3 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| arctan2 | 3 elements | 236.5 | 122.0 | 1.94× faster |
| floor divide | 3 elements | 230.2 | 118.6 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,700.5 | 8,600.0 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 348.3 | 179.2 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,700.0 | 1,900.0 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.3 | 189.1 | 1.95× faster |
| Array method: astype | 3 elements | 214.9 | 110.2 | 1.95× faster |
| exp | 3 elements | 245.6 | 125.8 | 1.95× faster |
| copy | 1,024 elements | 423.9 | 216.7 | 1.96× faster |
| random.uniform | 1,024 elements | 4,726.5 | 2,415.2 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 467.8 | 238.9 | 1.96× faster |
| right shift | 3 elements | 223.7 | 114.1 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 497.6 | 253.8 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 510.0 | 1.96× faster |
| operator.divmod | 3 elements | 519.6 | 264.8 | 1.96× faster |
| logical xor | 3 elements | 224.0 | 113.6 | 1.97× faster |
| Arguments: tobytes order | 512 × 3, float64 | 706.7 | 358.3 | 1.97× faster |
| integer minimum | 1,024 elements, int64 | 410.6 | 208.1 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,910.9 | 965.4 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,245.3 | 3,155.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,900.0 | 1.98× faster |
| abs | 1,024 elements | 342.9 | 173.0 | 1.98× faster |
| logical and | 1,024 elements | 705.4 | 355.7 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 457.1 | 230.4 | 1.98× faster |
| logical or | 1,024 elements | 696.3 | 350.6 | 1.99× faster |
| log2 | 3 elements | 214.2 | 107.8 | 1.99× faster |
| ceil | 1,024 elements | 322.5 | 162.2 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 9,000.5 | 1.99× faster |
| Output reuse: radians | 8 × 3, float64 | 358.3 | 179.2 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 900.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 950.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 650.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,060.0 | 530.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 1,095.0 | 547.5 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 378.2 | 189.1 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 999.9 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 999.9 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,000.0 | 999.9 | 2.00× faster |
| integer divmod | 3 elements, int64 | 503.7 | 251.6 | 2.00× faster |
| negative | 1,024 elements | 347.4 | 173.4 | 2.00× faster |
| fmax | 3 elements | 271.1 | 135.3 | 2.00× faster |
| isnan | 3 elements | 212.2 | 105.3 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,700.0 | 4,800.0 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 357.2 | 176.6 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,700.0 | 4,300.0 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 865.8 | 427.9 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 423.0 | 209.0 | 2.02× faster |
| absolute | 1,024 elements | 350.8 | 173.0 | 2.03× faster |
| concatenate | 3 elements | 365.5 | 179.7 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| exp | 1,024 elements | 3,144.9 | 1,543.2 | 2.04× faster |
| integer pow | 3 elements, int64 | 223.1 | 109.2 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 467.8 | 228.9 | 2.04× faster |
| integer power | 3 elements, int64 | 223.5 | 109.3 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,050.0 | 5,400.0 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 222.3 | 108.6 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,400.0 | 4,100.0 | 2.05× faster |
| logical or | 3 elements | 230.0 | 112.1 | 2.05× faster |
| Output reuse: exp | 8 × 3, float64 | 388.2 | 189.1 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 4,500.0 | 2.06× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,508.1 | 1,219.2 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,700.0 | 2.06× faster |
| trunc | 1,024 elements | 390.9 | 189.7 | 2.06× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 800.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 636.9 | 308.6 | 2.06× faster |
| Array method: min | 1,024 elements | 432.4 | 209.5 | 2.06× faster |
| isscalar | 3 elements | 509.2 | 246.6 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.5 | 1,500.0 | 2.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,515.0 | 5,085.8 | 2.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 223.3 | 107.9 | 2.07× faster |
| expm1 | 1,024 elements | 3,520.3 | 1,700.0 | 2.07× faster |
| left shift | 3 elements | 222.8 | 107.5 | 2.07× faster |
| sign | 1,024 elements | 653.7 | 315.1 | 2.07× faster |
| hypot | 3 elements | 225.6 | 108.7 | 2.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,000.0 | 5,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 3,464.0 | 1,665.2 | 2.08× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,850.0 | 8,100.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| bitwise or | 3 elements | 219.8 | 105.3 | 2.09× faster |
| cos | 3 elements | 201.1 | 96.3 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| floor | 1,024 elements | 347.3 | 166.1 | 2.09× faster |
| Output reuse: fmax | 512 × 3, float64 | 855.9 | 408.1 | 2.10× faster |
| Output reuse: equal | 512 × 3, float64 | 627.0 | 298.6 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| right shift | 1,024 elements | 496.7 | 236.4 | 2.10× faster |
| integer true divide | 1,024 elements, int64 | 1,114.4 | 529.7 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 8,609.1 | 4,090.6 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 398.1 | 189.1 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 950.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 950.0 | 2.11× faster |
| log1p | 1,024 elements | 4,571.3 | 2,169.8 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.5 | 900.0 | 2.11× faster |
| integer operator.add | 3 elements, int64 | 247.5 | 117.1 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,150.0 | 4,800.0 | 2.11× faster |
| column stack | 1,024 elements | 1,599.6 | 756.4 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,300.0 | 2.12× faster |
| ndim | 3 elements | 162.8 | 76.9 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,900.0 | 4,200.0 | 2.12× faster |
| integer operator.negative | 1,024 elements, int64 | 370.3 | 174.6 | 2.12× faster |
| arccos | 3 elements | 203.4 | 95.9 | 2.12× faster |
| Array method: max | 1,024 elements | 469.4 | 221.3 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| atleast 2d | 3 elements | 363.0 | 170.8 | 2.13× faster |
| bitwise xor | 3 elements | 221.8 | 104.3 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,550.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 5,000.0 | 2.13× faster |
| Output reuse: greater equal | 512 × 3, float64 | 637.0 | 298.6 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| logical not | 1,024 elements | 625.6 | 292.9 | 2.14× faster |
| reshape | 1,024 elements | 473.8 | 221.7 | 2.14× faster |
| bitwise and | 3 elements | 223.1 | 104.3 | 2.14× faster |
| tan | 3 elements | 205.2 | 95.9 | 2.14× faster |
| frombuffer | 3 elements | 189.2 | 88.4 | 2.14× faster |
| 3D vector component-wise division | pre-existing rows | 237.2 | 110.8 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| logical not | 3 elements | 202.5 | 94.3 | 2.15× faster |
| Output reuse: fmin | 512 × 3, float64 | 856.0 | 398.1 | 2.15× faster |
| in-place right shift | 1,024 elements | 1,393.0 | 647.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.0 | 189.1 | 2.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.1 | 189.1 | 2.16× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,565.0 | 725.0 | 2.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 666.8 | 308.5 | 2.16× faster |
| invert | 3 elements | 198.5 | 91.8 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 4,900.5 | 2.16× faster |
| integer operator.multiply | 3 elements, int64 | 246.6 | 114.0 | 2.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 5,500.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| frombuffer | 1,024 elements | 188.7 | 86.9 | 2.17× faster |
| logical and | 3 elements | 226.3 | 104.2 | 2.17× faster |
| shape | 1,024 elements | 157.3 | 72.4 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,807.3 | 2,672.3 | 2.17× faster |
| integer mod | 3 elements, int64 | 225.2 | 103.6 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 865.9 | 398.1 | 2.18× faster |
| integer equal | 3 elements, int64 | 215.6 | 99.0 | 2.18× faster |
| left shift | 1,024 elements | 482.2 | 221.4 | 2.18× faster |
| operator.right shift | 3 elements | 246.8 | 113.3 | 2.18× faster |
| Arguments: take clip | 512 × 3, float64 | 1,910.9 | 875.9 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.5 | 1,100.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 224.7 | 102.9 | 2.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 925.6 | 423.0 | 2.19× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,153.9 | 527.2 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.5 | 4,700.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,550.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,550.0 | 2.19× faster |
| sign | 3 elements | 204.3 | 93.1 | 2.19× faster |
| integer operator.subtract | 3 elements, int64 | 248.2 | 113.0 | 2.20× faster |
| integer not equal | 3 elements, int64 | 223.6 | 101.8 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,550.0 | 4,800.0 | 2.20× faster |
| in-place bitwise and | 3 elements | 1,095.0 | 498.0 | 2.20× faster |
| Output reuse: negative | 8 × 3, float64 | 328.4 | 149.3 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| interp.periodic | 1,024 elements | 21,069.5 | 9,557.9 | 2.20× faster |
| copysign | 1,024 elements | 680.5 | 308.5 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 357.2 | 161.8 | 2.21× faster |
| Output reuse: arccos | 8 × 3, float64 | 418.0 | 189.1 | 2.21× faster |
| operator.right shift | 1,024 elements | 524.5 | 236.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 930.0 | 420.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| shape | 3 elements | 159.3 | 71.9 | 2.22× faster |
| unravel index | 3 elements | 471.3 | 212.7 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 398.1 | 179.2 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 899.9 | 2.22× faster |
| tan | 1,024 elements | 4,169.6 | 1,875.7 | 2.22× faster |
| bitwise invert | 3 elements | 199.3 | 89.6 | 2.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.4 | 437.9 | 2.23× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,363.5 | 612.1 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 223.4 | 100.1 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,350.0 | 1,500.0 | 2.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 850.0 | 2.24× faster |
| nonzero | 3 elements | 378.9 | 169.3 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 4,600.5 | 2.24× faster |
| integer positive | 3 elements, int64 | 203.4 | 90.8 | 2.24× faster |
| integer minimum | 3 elements, int64 | 224.3 | 100.0 | 2.24× faster |
| integer less equal | 3 elements, int64 | 240.7 | 107.2 | 2.25× faster |
| integer negative | 3 elements, int64 | 203.1 | 90.3 | 2.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,800.0 | 4,800.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,800.0 | 4,800.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| not equal | 3 elements | 232.0 | 102.9 | 2.25× faster |
| integer maximum | 3 elements, int64 | 221.5 | 98.2 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.3 | 442.9 | 2.26× faster |
| sin | 3 elements | 215.7 | 95.5 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,150.0 | 2.26× faster |
| integer divide | 1,024 elements, int64 | 1,199.2 | 529.9 | 2.26× faster |
| greater equal | 3 elements | 230.9 | 102.0 | 2.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.5 | 1,500.0 | 2.27× faster |
| less | 3 elements | 229.9 | 101.3 | 2.27× faster |
| atleast 1d | 1,024 elements | 207.7 | 91.4 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 995.3 | 437.9 | 2.27× faster |
| operator.left shift | 1,024 elements | 498.3 | 219.2 | 2.27× faster |
| copysign | 3 elements | 261.1 | 114.8 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 397.1 | 174.5 | 2.28× faster |
| integer operator.power | 3 elements, int64 | 245.8 | 108.0 | 2.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.5 | 900.0 | 2.28× faster |
| equal | 3 elements | 230.0 | 100.7 | 2.28× faster |
| integer absolute | 3 elements, int64 | 202.5 | 88.6 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,400.0 | 2.29× faster |
| greater | 3 elements | 229.6 | 100.4 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,750.0 | 1,200.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 388.2 | 169.2 | 2.29× faster |
| Output reuse: maximum | 8 × 3, float64 | 388.2 | 169.2 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,800.0 | 4,700.0 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 457.8 | 199.1 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: not equal | 512 × 3, float64 | 686.8 | 298.6 | 2.30× faster |
| minimum | 3 elements | 227.6 | 98.9 | 2.30× faster |
| maximum | 3 elements | 227.0 | 98.6 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 900.0 | 390.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 403.4 | 174.1 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 247.7 | 106.7 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.5 | 1,400.0 | 2.32× faster |
| operator.left shift | 3 elements | 251.3 | 108.2 | 2.32× faster |
| invert | 1,024 elements | 382.1 | 164.2 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 405.9 | 174.2 | 2.33× faster |
| integer operator.bitwise and | 3 elements, int64 | 249.1 | 106.9 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,500.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,300.5 | 2,700.0 | 2.33× faster |
| sqrt | 3 elements | 196.6 | 84.1 | 2.34× faster |
| operator.xor | 3 elements | 244.2 | 104.3 | 2.34× faster |
| bitwise invert | 1,024 elements | 407.4 | 174.0 | 2.34× faster |
| round.decimals | 3 elements | 1,467.3 | 625.1 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,700.0 | 4,550.0 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 398.1 | 169.2 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 398.1 | 169.2 | 2.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| less equal | 3 elements | 233.1 | 98.8 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 3,700.0 | 2.36× faster |
| bitwise not | 1,024 elements | 388.9 | 163.9 | 2.37× faster |
| result type | 3 elements | 154.8 | 65.2 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 799.9 | 2.38× faster |
| diag | 32 elements | 932.1 | 392.4 | 2.38× faster |
| divmod | 1,024 elements | 4,596.0 | 1,934.4 | 2.38× faster |
| isscalar | 1,024 elements | 509.3 | 214.2 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,700.0 | 4,500.0 | 2.38× faster |
| result type | 1,024 elements | 154.8 | 65.1 | 2.38× faster |
| arccos | 1,024 elements | 3,984.4 | 1,675.0 | 2.38× faster |
| abs | 3 elements | 200.9 | 84.4 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,950.0 | 4,600.0 | 2.38× faster |
| integer less | 3 elements, int64 | 239.5 | 100.6 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 245.2 | 102.9 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,500.0 | 4,400.0 | 2.39× faster |
| absolute | 3 elements | 201.8 | 84.5 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,600.0 | 3,600.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,800.0 | 2.39× faster |
| negative | 3 elements | 202.3 | 84.6 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,650.0 | 2.39× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,842.2 | 2,438.4 | 2.40× faster |
| positive | 3 elements | 211.3 | 88.1 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,400.0 | 3,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 207.5 | 86.3 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,200.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 206.0 | 85.6 | 2.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,314.0 | 960.4 | 2.41× faster |
| Output reuse: invert | 512 × 3, int64 | 602.1 | 248.9 | 2.42× faster |
| power | 3 elements | 233.5 | 96.4 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,500.0 | 3,500.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,568.1 | 1,468.0 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 250.4 | 102.9 | 2.43× faster |
| diag | 3 elements | 706.0 | 290.1 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| integer operator.not equal | 3 elements, int64 | 248.2 | 101.9 | 2.44× faster |
| 2D vector unary plus | pre-existing rows | 214.6 | 88.1 | 2.44× faster |
| Output reuse: log | 512 × 3, float64 | 5,130.6 | 2,105.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,150.0 | 1,700.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 3,800.0 | 2.45× faster |
| integer abs | 3 elements, int64 | 214.0 | 87.4 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,550.5 | 2.45× faster |
| integer operator.less | 3 elements, int64 | 250.4 | 102.1 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,800.0 | 4,400.0 | 2.45× faster |
| integer operator.greater | 3 elements, int64 | 249.4 | 101.6 | 2.45× faster |
| integer operator.equal | 3 elements, int64 | 248.8 | 101.2 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 686.8 | 278.7 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 424.4 | 172.0 | 2.47× faster |
| hypot | 1,024 elements | 3,759.5 | 1,522.0 | 2.47× faster |
| floor | 3 elements | 200.4 | 81.1 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.3 | 170.4 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 467.8 | 189.1 | 2.47× faster |
| arange | 3 elements | 245.5 | 99.2 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 219.9 | 88.8 | 2.48× faster |
| integer operator.greater equal | 3 elements, int64 | 250.4 | 101.1 | 2.48× faster |
| integer operator.positive | 3 elements, int64 | 220.7 | 89.1 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,093.8 | 440.8 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,450.0 | 3,400.0 | 2.49× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 1,850.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| column stack | 3 elements | 1,112.9 | 447.3 | 2.49× faster |
| atleast 2d | 1,024 elements | 372.9 | 149.8 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 211.9 | 85.1 | 2.49× faster |
| around.decimals | 3 elements | 1,515.8 | 608.6 | 2.49× faster |
| outer | 1,024 elements | 6,427.5 | 2,579.7 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 220.0 | 88.1 | 2.50× faster |
| operator.floordiv | 1,024 elements | 1,065.5 | 426.4 | 2.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,284.9 | 2,114.9 | 2.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,999.5 | 1,600.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,583.0 | 1,433.2 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 799.9 | 2.50× faster |
| Array method: prod | 3 elements | 417.4 | 166.8 | 2.50× faster |
| pow | 3 elements | 253.6 | 101.1 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 222.1 | 88.5 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| int64 | scalar 3 | 187.2 | 74.4 | 2.52× faster |
| array equiv | 1,024 elements | 1,247.2 | 495.3 | 2.52× faster |
| bitwise not | 3 elements | 209.0 | 83.0 | 2.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| Array method: any | 3 elements | 681.0 | 269.1 | 2.53× faster |
| transpose | 1 × 3 | 301.1 | 118.8 | 2.53× faster |
| operator.divmod | 1,024 elements | 1,777.1 | 701.0 | 2.54× faster |
| repeat | 1,024 elements | 1,730.5 | 682.5 | 2.54× faster |
| add | 3 elements | 224.2 | 88.4 | 2.54× faster |
| transpose | 16 × 64 | 300.1 | 118.3 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.5 | 3,900.0 | 2.54× faster |
| Array method: max | 3 elements | 339.0 | 133.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| vstack | 1,024 elements | 1,607.1 | 631.1 | 2.55× faster |
| unravel index | 1,024 elements | 1,736.9 | 682.0 | 2.55× faster |
| Array method: min | 3 elements | 335.0 | 131.5 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 1,874.6 | 735.7 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 408.1 | 159.3 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 408.1 | 159.3 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.1 | 159.3 | 2.56× faster |
| full | 1,024 elements | 615.1 | 240.1 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| integer greater equal | 3 elements, int64 | 240.8 | 93.9 | 2.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,650.0 | 5,300.5 | 2.58× faster |
| nanmax | 1,024 elements, finite/NaN | 1,650.1 | 640.1 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: power | 8 × 3, float64 | 617.0 | 238.8 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,450.0 | 5,200.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 413.0 | 159.2 | 2.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| log2 | 1,024 elements | 3,356.1 | 1,289.1 | 2.60× faster |
| integer operator.invert | 1,024 elements, int64 | 433.0 | 166.2 | 2.61× faster |
| Arguments: unique equal nan | 512 elements | 5,926.8 | 2,274.2 | 2.61× faster |
| arctan2 | 1,024 elements | 7,373.0 | 2,829.1 | 2.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.5 | 1,150.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: index range | 512 × 3, float64 | 16,491.6 | 6,300.0 | 2.62× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.5 | 2,100.0 | 2.62× faster |
| int64 | scalar 1,024 | 189.7 | 72.4 | 2.62× faster |
| 3D vector negation | pre-existing rows | 217.7 | 83.0 | 2.62× faster |
| Output reuse: not equal | 8 × 3, float64 | 418.0 | 159.3 | 2.62× faster |
| Output reuse: less equal | 8 × 3, float64 | 418.0 | 159.3 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,200.0 | 5,000.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,400.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| count nonzero | 3 elements | 204.7 | 77.4 | 2.64× faster |
| multiply | 3 elements | 224.6 | 84.9 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,250.0 | 1,600.0 | 2.66× faster |
| sin out | 512 elements | 1,940.0 | 730.0 | 2.66× faster |
| eye | 32 × 32 | 893.2 | 336.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,250.0 | 2.66× faster |
| sort | 3 elements, non-monotonic | 517.7 | 194.7 | 2.66× faster |
| Output reuse: cos | 512 × 3, float64 | 5,513.8 | 2,070.2 | 2.66× faster |
| atleast 1d | 3 elements | 207.7 | 77.9 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,080.0 | 405.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| subtract | 3 elements | 223.6 | 83.8 | 2.67× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,735.0 | 650.0 | 2.67× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 985.3 | 368.3 | 2.68× faster |
| full like | 1,024 elements | 736.9 | 275.1 | 2.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,879.9 | 700.0 | 2.69× faster |
| eye | 2 × 2 | 657.0 | 244.6 | 2.69× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 736.4 | 273.7 | 2.69× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,150.0 | 6,000.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,285.1 | 2,329.0 | 2.70× faster |
| cos | 1,024 elements | 4,029.6 | 1,493.2 | 2.70× faster |
| operator.floordiv | 3 elements | 262.4 | 97.2 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| searchsorted | 1,024 elements | 8,534.9 | 3,155.3 | 2.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| vstack | 3 elements | 1,202.7 | 442.3 | 2.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,605.0 | 590.0 | 2.72× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,987.8 | 4,030.8 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,610.0 | 590.0 | 2.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| Output reuse: positive | 512 × 3, float64 | 846.0 | 308.6 | 2.74× faster |
| 2D vector negation | pre-existing rows | 226.6 | 82.4 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,189.0 | 796.0 | 2.75× faster |
| in-place mod | 1,024 elements | 2,189.0 | 796.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.5 | 800.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.8 | 1,468.0 | 2.75× faster |
| array equal | 1,024 elements | 999.0 | 362.0 | 2.76× faster |
| Arguments: take clip | 8 × 3, float64 | 686.8 | 248.8 | 2.76× faster |
| diagonal | 32 × 32 | 525.7 | 190.2 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 826.1 | 298.6 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,160.0 | 780.0 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 256.3 | 92.4 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 710.0 | 2.77× faster |
| sin | 1,024 elements | 3,752.7 | 1,347.6 | 2.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 699.9 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 680.0 | 2.79× faster |
| trace | 32 × 32 | 725.9 | 259.6 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,250.0 | 2.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,059.9 | 378.2 | 2.80× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 447.9 | 159.3 | 2.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 800.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,488.0 | 527.5 | 2.82× faster |
| sinh | 1,024 elements | 5,943.7 | 2,099.9 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| flatnonzero | 3 elements | 660.0 | 232.7 | 2.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,550.0 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 537.5 | 189.1 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,487.9 | 522.5 | 2.85× faster |
| Arguments: interp period | 512 elements | 8,121.4 | 2,851.4 | 2.85× faster |
| Output reuse: minimum | 8 × 3, float64 | 482.7 | 169.2 | 2.85× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,374.8 | 2,582.8 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 3,800.0 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 3,800.0 | 2.87× faster |
| integer pow | 1,024 elements, int64 | 1,251.6 | 435.9 | 2.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 457.8 | 159.3 | 2.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 457.8 | 159.3 | 2.87× faster |
| Output reuse: right shift | 8 × 3, int64 | 457.8 | 159.3 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,300.0 | 800.0 | 2.88× faster |
| 2D vector addition | pre-existing rows | 247.2 | 85.7 | 2.88× faster |
| 3D vector addition | pre-existing rows | 248.1 | 85.9 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| normalize | 1,024 elements | 1,636.0 | 564.9 | 2.90× faster |
| log | 1,024 elements | 3,598.2 | 1,241.7 | 2.90× faster |
| array equiv | 3 elements | 1,039.0 | 358.5 | 2.90× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 865.9 | 298.6 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| fliplr | 1,024 elements | 258.1 | 88.9 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,136.7 | 391.2 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,865.0 | 640.0 | 2.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 696.7 | 238.9 | 2.92× faster |
| integer power | 1,024 elements, int64 | 1,255.0 | 430.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,300.0 | 2.92× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 756.4 | 258.7 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| ceil | 3 elements | 209.7 | 71.6 | 2.93× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,079.9 | 368.3 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| arange | 1,024 elements | 529.5 | 179.9 | 2.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 247.9 | 84.1 | 2.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,300.0 | 4,500.5 | 2.96× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| Array method: any | 1,024 elements | 784.8 | 265.1 | 2.96× faster |
| random.randint | 1,024 elements | 8,117.8 | 2,739.4 | 2.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,273.5 | 428.9 | 2.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,600.0 | 2.98× faster |
| reshape | 3 elements | 509.2 | 170.8 | 2.98× faster |
| Output reuse: std | 512 × 3, float64 | 12,480.7 | 4,185.1 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,000.0 | 670.0 | 2.99× faster |
| bool | scalar 3 | 191.7 | 63.9 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,500.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 800.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 1,100.0 | 3.00× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 865.9 | 288.6 | 3.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 12,634.9 | 4,190.0 | 3.02× faster |
| bool | scalar 1,024 | 192.7 | 63.9 | 3.02× faster |
| ones | 1,024 elements | 703.9 | 232.8 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,950.0 | 3.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 360.0 | 118.9 | 3.03× faster |
| random.rand | 3 elements | 400.6 | 131.9 | 3.04× faster |
| Output reuse: left shift | 512 × 3, int64 | 816.1 | 268.7 | 3.04× faster |
| array equal | 3 elements | 767.4 | 252.6 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,360.0 | 3.04× faster |
| stack | 1,024 elements | 1,624.5 | 533.6 | 3.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,821.3 | 597.2 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,950.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| Array method: sum | 1,024 elements | 509.9 | 166.9 | 3.06× faster |
| logical xor | 1,024 elements | 817.8 | 267.1 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,450.0 | 800.0 | 3.06× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 750.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,350.0 | 4,350.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| divmod | 3 elements | 505.9 | 164.2 | 3.08× faster |
| diagonal | 1 × 3 | 517.2 | 167.8 | 3.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 248.2 | 80.5 | 3.08× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,110.0 | 360.0 | 3.08× faster |
| argmax | 1,024 elements | 997.0 | 323.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector subtraction | pre-existing rows | 246.9 | 79.7 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,900.0 | 4,150.0 | 3.11× faster |
| fliplr | 3 elements | 281.1 | 90.4 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,620.0 | 520.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 527.5 | 169.2 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,244.1 | 398.1 | 3.13× faster |
| positive | 1,024 elements | 538.9 | 172.0 | 3.13× faster |
| diff | 1,024 elements | 1,508.3 | 480.8 | 3.14× faster |
| Output reuse: sin | 512 × 3, float64 | 5,842.3 | 1,861.2 | 3.14× faster |
| 3D vector subtraction | pre-existing rows | 265.1 | 84.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,850.0 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,866.2 | 587.2 | 3.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| nanmin | 1,024 elements, finite/NaN | 1,667.0 | 523.2 | 3.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,150.5 | 1,300.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,100.5 | 4,100.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 750.0 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,806.7 | 875.8 | 3.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 700.0 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: round | 512 × 3, float64 | 836.0 | 258.8 | 3.23× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,453.1 | 447.9 | 3.24× faster |
| matmul | 3 elements | 414.6 | 127.6 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| diff | 3 elements | 1,258.6 | 386.9 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 408.9 | 125.6 | 3.26× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,937.8 | 3,050.5 | 3.26× faster |
| all | 1,024 elements | 1,209.7 | 371.0 | 3.26× faster |
| Arguments: full like shape | 8 × 3, float64 | 746.5 | 228.9 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,550.0 | 1,700.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 15,813.1 | 4,821.3 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,250.0 | 3.28× faster |
| log10 | 1,024 elements | 4,492.4 | 1,369.5 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 2,840.0 | 865.0 | 3.28× faster |
| Array method: sum | 3 elements | 316.4 | 96.3 | 3.29× faster |
| Arguments: searchsorted right | 512 elements | 686.7 | 209.0 | 3.29× faster |
| Arguments: index tuple | 512 × 3, float64 | 915.7 | 278.6 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| Arguments: index range | 8 × 3, float64 | 1,283.9 | 388.1 | 3.31× faster |
| trace | 1 × 3 | 723.9 | 218.7 | 3.31× faster |
| linalg.norm | 1,024 elements | 1,012.7 | 305.1 | 3.32× faster |
| isneginf | 1,024 elements | 1,034.0 | 311.5 | 3.32× faster |
| 3D vector addition | indexed row, tuple as left operand | 446.6 | 134.5 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 925.6 | 278.6 | 3.32× faster |
| squeeze | 1 × 3 | 220.7 | 66.4 | 3.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,700.0 | 510.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,041.3 | 1,811.4 | 3.34× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,350.0 | 3,100.0 | 3.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 1,400.0 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 530.0 | 3.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,550.0 | 1,650.0 | 3.36× faster |
| cumprod | 1,024 elements | 3,701.5 | 1,099.0 | 3.37× faster |
| moveaxis | 1 × 3 | 1,908.2 | 565.7 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 458.3 | 135.8 | 3.37× faster |
| Output reuse: argmax | 8 × 3, float64 | 806.2 | 238.8 | 3.38× faster |
| frombuffer.offset | 3 elements | 388.9 | 114.8 | 3.39× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,474.2 | 1,910.9 | 3.39× faster |
| Arguments: fromiter count | 512 Python integers | 6,932.0 | 2,045.2 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,564.0 | 2,229.4 | 3.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,427.4 | 419.4 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| Output reuse: mean | 512 × 3, float64 | 5,006.2 | 1,468.0 | 3.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| integer remainder | 1,024 elements, int64 | 1,494.6 | 436.3 | 3.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,800.0 | 1,400.0 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,580.0 | 460.0 | 3.43× faster |
| broadcast shapes | 1,024 elements | 830.3 | 241.6 | 3.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 4,800.0 | 3.44× faster |
| Arguments: searchsorted right | 8 elements | 651.9 | 189.1 | 3.45× faster |
| integer mod | 1,024 elements, int64 | 1,488.4 | 431.3 | 3.45× faster |
| stack | 3 elements | 1,174.8 | 340.2 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,200.0 | 3.45× faster |
| Arguments: std correction | 512 × 3, float64 | 14,282.2 | 4,115.4 | 3.47× faster |
| Output reuse: clip | 8 × 3, float64 | 1,418.3 | 408.1 | 3.48× faster |
| ix  | 3 elements | 1,547.6 | 445.3 | 3.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,150.0 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,701.9 | 487.7 | 3.49× faster |
| Output reuse: argmin | 8 × 3, float64 | 696.7 | 199.1 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| ix  | 1,024 elements | 1,519.9 | 433.6 | 3.51× faster |
| intp | scalar 3 | 220.7 | 62.9 | 3.51× faster |
| meshgrid | two 32-element vectors | 7,261.3 | 2,065.5 | 3.52× faster |
| identity | 2 × 2 | 1,033.0 | 293.6 | 3.52× faster |
| intp | scalar 1,024 | 219.7 | 62.4 | 3.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,511.8 | 428.8 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,950.0 | 3,100.0 | 3.53× faster |
| ravel multi index | 3 elements | 591.1 | 167.3 | 3.53× faster |
| matmul | 1,024 elements | 740.9 | 209.4 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,950.0 | 3.54× faster |
| full like | 3 elements | 517.7 | 146.3 | 3.54× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 500.0 | 3.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,552.7 | 438.0 | 3.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,426.3 | 4,055.7 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,150.0 | 3.57× faster |
| frombuffer.offset | 1,024 elements | 406.4 | 113.8 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,000.0 | 1,400.0 | 3.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,500.0 | 419.9 | 3.57× faster |
| squared distance | 1,024 elements | 1,106.2 | 309.2 | 3.58× faster |
| remainder | 1,024 elements | 4,082.6 | 1,137.5 | 3.59× faster |
| ones like | 1,024 elements | 885.7 | 246.6 | 3.59× faster |
| take | 3 elements | 652.0 | 181.2 | 3.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 716.6 | 199.0 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 469.3 | 130.2 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| broadcast arrays | 3 elements | 913.7 | 252.6 | 3.62× faster |
| broadcast arrays | 1,024 elements | 856.2 | 236.6 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 479.4 | 132.2 | 3.63× faster |
| Output reuse: var | 512 × 3, float64 | 12,067.7 | 3,324.2 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 473.4 | 130.1 | 3.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 480.8 | 132.0 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 483.6 | 132.6 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 1,000.0 | 3.65× faster |
| rollaxis | 16 × 64 | 488.8 | 133.8 | 3.65× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,114.9 | 577.3 | 3.66× faster |
| mod | 1,024 elements | 4,186.0 | 1,141.7 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| vecdot | 3 elements | 358.0 | 97.4 | 3.68× faster |
| linspace: dtype=int64 | 512 samples | 3,420.0 | 930.0 | 3.68× faster |
| where | 3 elements | 451.6 | 122.8 | 3.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,695.0 | 460.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 486.3 | 131.9 | 3.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| deg2rad | 1,024 elements | 981.4 | 265.8 | 3.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 650.0 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 472.3 | 127.8 | 3.70× faster |
| integer operator.matmul | 3 elements, int64 | 427.1 | 115.5 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 495.9 | 134.1 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 499.1 | 134.9 | 3.70× faster |
| identity | 32 × 32 | 1,339.5 | 362.0 | 3.70× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,174.6 | 587.2 | 3.70× faster |
| nonzero | 1,024 elements | 2,090.4 | 563.2 | 3.71× faster |
| radians | 1,024 elements | 995.5 | 268.1 | 3.71× faster |
| 3D vector addition | indexed row, tuple as right operand | 498.0 | 133.9 | 3.72× faster |
| moveaxis | 16 × 64 | 1,927.7 | 517.7 | 3.72× faster |
| Output reuse: radians | 512 × 3, float64 | 1,448.1 | 388.2 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 484.4 | 129.4 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,109.9 | 830.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| linspace: retstep=True | 512 samples | 2,625.0 | 700.0 | 3.75× faster |
| fromiter | 1,024 elements | 13,155.5 | 3,506.7 | 3.75× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 491.3 | 130.7 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 499.6 | 132.7 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,060.7 | 1,074.8 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,600.0 | 2,800.0 | 3.79× faster |
| degrees | 1,024 elements | 983.5 | 259.7 | 3.79× faster |
| zeros like: dtype=bool | 8 elements | 720.0 | 190.0 | 3.79× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,433.6 | 905.7 | 3.79× faster |
| rad2deg | 1,024 elements | 988.4 | 260.2 | 3.80× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,125.2 | 821.1 | 3.81× faster |
| where | 1,024 elements | 1,010.7 | 265.1 | 3.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,854.9 | 485.0 | 3.82× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,080.6 | 1,065.0 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.5 | 132.6 | 3.83× faster |
| Arguments: ones like shape | 8 × 3, float64 | 841.0 | 219.0 | 3.84× faster |
| isposinf | 1,024 elements | 1,199.2 | 311.0 | 3.86× faster |
| flatnonzero | 1,024 elements | 2,385.5 | 618.1 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 379.8 | 98.2 | 3.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 6,000.0 | 1,550.0 | 3.87× faster |
| hstack | 1,024 elements | 1,229.7 | 317.6 | 3.87× faster |
| around | 1,024 elements | 820.3 | 211.7 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 899.9 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 397.8 | 102.2 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,683.5 | 1,970.7 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 999.9 | 3.90× faster |
| 2D vector addition | existing row, tuple as left operand | 394.4 | 100.8 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 388.8 | 98.8 | 3.94× faster |
| broadcast to | 1,024 elements | 1,462.8 | 371.4 | 3.94× faster |
| expand dims | 1,024 elements | 1,137.8 | 288.6 | 3.94× faster |
| broadcast shapes | 3 elements | 849.2 | 215.2 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,540.0 | 390.0 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 396.9 | 99.9 | 3.97× faster |
| 2D vector addition | existing row, tuple as right operand | 405.0 | 100.9 | 4.01× faster |
| 3D vector addition | existing row, tuple as left operand | 410.6 | 102.2 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 411.0 | 101.1 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,100.0 | 1,500.0 | 4.07× faster |
| broadcast to | 3 elements | 1,508.3 | 369.0 | 4.09× faster |
| Output reuse: take | 512 × 3, float64 | 1,836.3 | 447.9 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 411.7 | 100.4 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 403.1 | 98.2 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 415.8 | 101.1 | 4.11× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,070.2 | 502.7 | 4.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 860.9 | 209.0 | 4.12× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 397.8 | 96.4 | 4.13× faster |
| Array method: all | 3 elements | 570.4 | 138.0 | 4.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: var correction | 512 × 3, float64 | 13,908.9 | 3,344.1 | 4.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,500.0 | 360.0 | 4.17× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 180.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 420.6 | 100.8 | 4.17× faster |
| 3D vector addition | existing row, tuple as right operand | 442.9 | 106.1 | 4.17× faster |
| zeros like: dtype=int | 8 elements | 710.0 | 170.0 | 4.18× faster |
| Output reuse: amax | 512 × 3, float64 | 7,235.6 | 1,731.8 | 4.18× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,827.0 | 1,154.5 | 4.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,084.8 | 258.8 | 4.19× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,409.8 | 6,764.9 | 4.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,632.2 | 388.2 | 4.20× faster |
| unique: return index | 512 elements | 7,369.9 | 1,740.0 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 416.6 | 98.2 | 4.24× faster |
| integer divide | 3 elements, int64 | 483.9 | 114.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,401.1 | 4,792.4 | 4.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,532.7 | 358.3 | 4.28× faster |
| array split | 3 elements | 3,591.7 | 839.3 | 4.28× faster |
| integer true divide | 3 elements, int64 | 482.8 | 112.6 | 4.29× faster |
| full | 3 elements | 421.4 | 97.9 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 20,623.0 | 4,790.0 | 4.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| ptp | 1,024 elements | 1,410.4 | 327.0 | 4.31× faster |
| Output reuse: round | 8 × 3, float64 | 686.7 | 159.2 | 4.31× faster |
| expand dims | 3 elements | 1,137.3 | 263.6 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,100.0 | 4.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 423.8 | 98.1 | 4.32× faster |
| interp | 1,024 elements | 3,012.1 | 696.5 | 4.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 900.0 | 4.33× faster |
| cumsum | 1,024 elements | 3,753.0 | 865.7 | 4.34× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,031.1 | 1,159.5 | 4.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,222.4 | 3,269.4 | 4.35× faster |
| meshgrid | two 3-element vectors | 6,578.3 | 1,510.8 | 4.35× faster |
| repeat | 3 elements | 613.1 | 140.8 | 4.35× faster |
| linspace: endpoint=False | 512 samples | 2,440.0 | 560.0 | 4.36× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,643.1 | 1,293.8 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,490.0 | 570.0 | 4.37× faster |
| Output reuse: prod | 512 × 3, float64 | 3,682.5 | 836.0 | 4.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,700.0 | 2,200.0 | 4.41× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,700.0 | 2,200.0 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 950.0 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,453.1 | 328.5 | 4.42× faster |
| array split | 1,024 elements | 4,129.9 | 932.1 | 4.43× faster |
| rollaxis | 1 × 3 | 503.3 | 113.3 | 4.44× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,550.5 | 2,600.0 | 4.44× faster |
| dot | 1,024 elements | 658.2 | 148.1 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,000.0 | 450.0 | 4.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,283.9 | 288.6 | 4.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,515.0 | 340.0 | 4.46× faster |
| zeros like: dtype=float | 512 elements | 850.0 | 190.0 | 4.47× faster |
| clip | 1,024 elements | 1,561.4 | 349.0 | 4.47× faster |
| operator.matmul | 3 elements | 382.4 | 85.4 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,488.5 | 776.3 | 4.49× faster |
| round | 1,024 elements | 782.9 | 174.1 | 4.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,575.0 | 350.0 | 4.50× faster |
| Output reuse: stack | 512 × 3, float64 | 4,757.4 | 1,055.0 | 4.51× faster |
| squared length | 1,024 elements | 684.5 | 151.6 | 4.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,720.0 | 380.0 | 4.53× faster |
| zeros like: dtype=int | 512 elements | 860.0 | 190.0 | 4.53× faster |
| vecdot | 1,024 elements | 721.4 | 159.3 | 4.53× faster |
| 2D vector cross product | pre-existing rows | 310.8 | 68.4 | 4.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,200.0 | 4.55× faster |
| split | 1,024 elements | 4,582.2 | 1,008.0 | 4.55× faster |
| distance | 1,024 elements | 1,537.7 | 337.5 | 4.56× faster |
| interp.unordered | 3 elements | 469.8 | 102.9 | 4.57× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 920.0 | 200.0 | 4.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,620.3 | 2,950.9 | 4.62× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,378.5 | 298.6 | 4.62× faster |
| integer operator.true divide | 3 elements, int64 | 510.0 | 110.4 | 4.62× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,383.4 | 298.6 | 4.63× faster |
| Output reuse: logical and | 8 × 3, float64 | 836.0 | 179.2 | 4.67× faster |
| bincount | 1,024 elements | 1,165.8 | 249.1 | 4.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 3D vector dot product | pre-existing rows | 323.7 | 68.6 | 4.72× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,634.8 | 6,064.9 | 4.72× faster |
| dot | 3 elements | 323.2 | 67.9 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 170.0 | 4.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| array | 1,024 elements | 17,104.2 | 3,558.3 | 4.81× faster |
| 2D vector dot product | pre-existing rows | 325.2 | 67.6 | 4.81× faster |
| interp | 3 elements | 488.8 | 101.4 | 4.82× faster |
| Array method: mean | 1,024 elements | 1,475.8 | 305.6 | 4.83× faster |
| operator.matmul | 1,024 elements | 743.9 | 153.8 | 4.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,015.0 | 415.0 | 4.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,687.8 | 965.4 | 4.86× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,114.9 | 435.0 | 4.86× faster |
| prod | 1,024 elements | 1,867.2 | 382.4 | 4.88× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,369.2 | 885.8 | 4.93× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,522.7 | 308.5 | 4.94× faster |
| split | 3 elements | 4,058.5 | 821.3 | 4.94× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,779.8 | 5,209.9 | 4.95× faster |
| inner | 1,024 elements | 757.4 | 152.3 | 4.97× faster |
| argwhere | 1,024 elements | 3,062.0 | 613.8 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,550.0 | 2,100.0 | 5.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 756.4 | 149.3 | 5.07× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,029.9 | 400.0 | 5.07× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,114.7 | 219.0 | 5.09× faster |
| Output reuse: take | 8 × 3, float64 | 980.4 | 189.1 | 5.18× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,555.1 | 5,115.0 | 5.19× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,663.6 | 1,473.0 | 5.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 940.0 | 180.0 | 5.22× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,353.6 | 258.8 | 5.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 885.8 | 169.2 | 5.24× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,512.8 | 288.7 | 5.24× faster |
| linalg.det | 32 × 32 | 5,322.6 | 1,014.8 | 5.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| Output reuse: prod | 8 × 3, float64 | 1,104.8 | 209.0 | 5.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,697.6 | 885.8 | 5.30× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,819.9 | 530.0 | 5.32× faster |
| Output reuse: amin | 512 × 3, float64 | 7,225.7 | 1,348.6 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 430.0 | 5.37× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,622.5 | 487.7 | 5.38× faster |
| amax | 1,024 elements | 952.5 | 177.1 | 5.38× faster |
| 3D vector squared length | pre-existing rows | 352.7 | 65.4 | 5.39× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,150.0 | 5.40× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,881.0 | 348.3 | 5.40× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,862.2 | 1,084.9 | 5.40× faster |
| determinant | 32 × 32 | 5,406.9 | 999.3 | 5.41× faster |
| amin | 1,024 elements | 956.1 | 175.5 | 5.45× faster |
| 2D vector squared length | pre-existing rows | 353.6 | 64.6 | 5.47× faster |
| squared length | 3 elements | 353.5 | 64.5 | 5.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| around | 3 elements | 683.5 | 122.8 | 5.57× faster |
| std | 1,024 elements | 5,516.4 | 990.5 | 5.57× faster |
| Arguments: index memoryview | 8 × 3, float64 | 915.7 | 164.2 | 5.58× faster |
| inner | 3 elements | 442.8 | 79.4 | 5.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,737.5 | 846.0 | 5.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,050.0 | 5.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,379.7 | 1,124.6 | 5.67× faster |
| Output reuse: all | 8 × 3, float64 | 1,134.6 | 199.1 | 5.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| Arguments: unique options | 512 elements | 14,028.3 | 2,438.4 | 5.75× faster |
| argmax | 3 elements | 726.9 | 126.3 | 5.76× faster |
| Output reuse: amin | 8 × 3, float64 | 1,204.3 | 209.0 | 5.76× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,707.6 | 816.2 | 5.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,444.9 | 2,460.0 | 5.87× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| Array method: mean | 3 elements | 1,360.5 | 229.2 | 5.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,550.0 | 1,100.0 | 5.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,314.1 | 388.2 | 5.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 410.0 | 5.96× faster |
| argmin | 1,024 elements | 977.6 | 163.8 | 5.97× faster |
| isneginf | 3 elements | 738.9 | 123.8 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,670.0 | 1,450.0 | 5.98× faster |
| searchsorted | 3 elements | 586.6 | 97.9 | 5.99× faster |
| Output reuse: any | 8 × 3, float64 | 1,194.3 | 199.1 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 1,313.7 | 219.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,692.0 | 278.7 | 6.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,370.0 | 390.0 | 6.08× faster |
| argmin | 3 elements | 667.5 | 109.8 | 6.08× faster |
| ravel multi index | 1,024 elements | 3,608.2 | 593.1 | 6.08× faster |
| Output reuse: sum | 8 × 3, float64 | 1,338.6 | 219.0 | 6.11× faster |
| ones | 3 elements | 506.0 | 82.7 | 6.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 945.5 | 154.3 | 6.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,834.9 | 1,440.0 | 6.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,850.0 | 950.0 | 6.16× faster |
| diagflat | 3 elements | 2,135.3 | 346.5 | 6.16× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,104.8 | 179.2 | 6.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| diagflat | 32 elements | 2,480.3 | 401.4 | 6.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,164.9 | 1,480.0 | 6.19× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,510.0 | 405.0 | 6.20× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,325.0 | 375.0 | 6.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,120.0 | 180.0 | 6.22× faster |
| Array protocol: contains | 1,024 int64 elements | 1,061.0 | 170.5 | 6.22× faster |
| outer | 3 elements | 1,101.4 | 176.7 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,600.0 | 1,700.0 | 6.24× faster |
| any | 3 elements | 1,063.4 | 168.2 | 6.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 900.0 | 6.33× faster |
| isclose | 1,024 elements | 9,619.3 | 1,508.8 | 6.38× faster |
| sum | 1,024 elements | 1,042.2 | 162.4 | 6.42× faster |
| zeros like | 1,024 elements | 816.0 | 126.1 | 6.47× faster |
| argsort | 3 elements, non-monotonic | 755.9 | 116.8 | 6.47× faster |
| linspace: dtype=float64 | 8 samples | 2,485.0 | 380.0 | 6.54× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,632.2 | 248.8 | 6.56× faster |
| unique: return index | 8 elements | 2,450.0 | 370.0 | 6.62× faster |
| hstack | 3 elements | 875.6 | 132.1 | 6.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,204.9 | 1,830.0 | 6.67× faster |
| ones like | 3 elements | 687.0 | 102.8 | 6.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,750.0 | 1,600.0 | 6.72× faster |
| linspace: dtype=int64 | 8 samples | 2,840.0 | 420.0 | 6.76× faster |
| tile | 1,024 elements | 2,091.9 | 307.5 | 6.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| random.uniform | 3 elements | 1,046.5 | 150.9 | 6.94× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,550.0 | 800.0 | 6.94× faster |
| linspace: dtype=bool | 8 samples | 2,640.0 | 380.0 | 6.95× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,592.4 | 228.9 | 6.96× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 800.0 | 7.00× faster |
| linspace: endpoint=False | 8 samples | 2,105.0 | 300.0 | 7.02× faster |
| round | 3 elements | 624.6 | 87.4 | 7.15× faster |
| linspace | 1,024 elements | 2,818.0 | 393.9 | 7.15× faster |
| linspace: retstep=True | 8 samples | 2,290.0 | 320.0 | 7.16× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,229.2 | 169.2 | 7.26× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,592.4 | 219.0 | 7.27× faster |
| ptp | 3 elements | 1,238.2 | 169.3 | 7.31× faster |
| nansum | 1,024 elements, finite/NaN | 3,979.6 | 539.7 | 7.37× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,849.9 | 1,465.0 | 7.41× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,860.0 | 380.0 | 7.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 800.0 | 7.62× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,672.0 | 219.0 | 7.63× faster |
| any | 1,024 elements | 1,248.7 | 163.3 | 7.65× faster |
| allclose | 1,024 elements | 10,762.6 | 1,403.4 | 7.67× faster |
| 3D vector squared distance | pre-existing rows | 532.4 | 69.3 | 7.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,617.3 | 209.0 | 7.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| mean | 1,024 elements | 1,720.0 | 220.7 | 7.79× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 800.0 | 7.81× faster |
| Arguments: interp period | 8 elements | 5,011.1 | 637.0 | 7.87× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,430.0 | 180.0 | 7.94× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,604.8 | 2,920.0 | 8.08× faster |
| cumsum | 3 elements | 965.1 | 119.3 | 8.09× faster |
| squared distance | 3 elements | 562.9 | 68.6 | 8.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,647.2 | 199.1 | 8.27× faster |
| zeros like | 3 elements | 672.3 | 81.1 | 8.29× faster |
| interp.unordered | 1,024 elements | 38,056.9 | 4,589.7 | 8.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,129.7 | 2,960.0 | 8.49× faster |
| indices | 2 × 2 | 1,534.2 | 180.7 | 8.49× faster |
| amax | 3 elements | 845.1 | 98.9 | 8.54× faster |
| cumprod | 3 elements | 874.3 | 102.3 | 8.55× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,134.8 | 2,940.0 | 8.55× faster |
| prod | 3 elements | 944.6 | 109.8 | 8.60× faster |
| amin | 3 elements | 846.1 | 97.7 | 8.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,424.8 | 2,935.0 | 8.66× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,085.0 | 240.0 | 8.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,095.0 | 240.0 | 8.73× faster |
| roll | 1,024 elements | 4,121.9 | 470.8 | 8.76× faster |
| sum | 3 elements | 879.8 | 99.6 | 8.83× faster |
| interp.periodic | 3 elements | 4,965.7 | 561.2 | 8.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,454.8 | 2,980.0 | 8.88× faster |
| 2D vector squared distance | pre-existing rows | 604.4 | 68.0 | 8.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,859.8 | 2,990.0 | 8.98× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,644.8 | 2,965.0 | 8.99× faster |
| Output reuse: mean | 8 × 3, float64 | 2,000.5 | 219.0 | 9.13× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,944.7 | 2,930.0 | 9.20× faster |
| Output reuse: any | 512 × 3, float64 | 4,170.2 | 452.8 | 9.21× faster |
| fabs | 1,024 elements | 1,846.8 | 199.7 | 9.25× faster |
| clip | 3 elements | 1,233.7 | 133.2 | 9.26× faster |
| linalg.norm | 3 elements | 679.7 | 72.6 | 9.36× faster |
| cross | 1,024 × 3 | 14,608.4 | 1,558.7 | 9.37× faster |
| 3D vector length (norm) | pre-existing rows | 698.2 | 74.1 | 9.42× faster |
| 2D vector length (norm) | pre-existing rows | 697.8 | 74.0 | 9.43× faster |
| nansum | 3 elements, finite/NaN | 2,161.8 | 227.7 | 9.49× faster |
| isposinf | 3 elements | 1,035.5 | 108.3 | 9.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,841.7 | 1,755.4 | 9.59× faster |
| 3D vector distance | pre-existing rows | 948.1 | 96.9 | 9.78× faster |
| 2D vector distance | pre-existing rows | 961.9 | 97.3 | 9.89× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,780.0 | 180.0 | 9.89× faster |
| distance | 3 elements | 955.7 | 96.3 | 9.92× faster |
| all | 3 elements | 1,043.8 | 103.4 | 10.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,627.5 | 258.8 | 10.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,269.9 | 700.0 | 10.39× faster |
| Output reuse: std | 8 × 3, float64 | 5,036.1 | 477.8 | 10.54× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,388.7 | 209.1 | 11.42× faster |
| mean | 3 elements | 1,582.7 | 135.8 | 11.65× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,435.8 | 1,401.9 | 11.72× faster |
| Output reuse: all | 512 × 3, float64 | 4,946.5 | 418.1 | 11.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,702.7 | 383.2 | 12.27× faster |
| random.randint | 3 elements | 2,418.7 | 195.8 | 12.35× faster |
| linspace | 3 elements | 2,077.9 | 168.1 | 12.36× faster |
| determinant | 3 × 3 | 1,279.0 | 103.3 | 12.38× faster |
| normalize | 3 elements | 1,064.9 | 85.2 | 12.50× faster |
| Output reuse: var | 8 × 3, float64 | 4,623.0 | 368.2 | 12.56× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,394.8 | 2,170.0 | 12.62× faster |
| linalg.det | 3 × 3 | 1,294.8 | 101.9 | 12.71× faster |
| 2D vector normalization | pre-existing rows | 1,105.3 | 84.7 | 13.05× faster |
| Arguments: unique equal nan | 8 elements | 4,364.3 | 328.4 | 13.29× faster |
| 3D vector normalization | pre-existing rows | 1,166.6 | 87.7 | 13.30× faster |
| unique: return counts | 8 elements | 4,400.0 | 330.0 | 13.33× faster |
| nanmax | 3 elements, finite/NaN | 1,530.2 | 112.3 | 13.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,720.0 | 490.0 | 13.71× faster |
| nanmin | 3 elements, finite/NaN | 1,546.7 | 112.3 | 13.77× faster |
| argwhere | 3 elements | 1,408.8 | 101.9 | 13.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,119.7 | 2,160.0 | 13.94× faster |
| Arguments: std correction | 8 × 3, float64 | 5,170.4 | 368.2 | 14.04× faster |
| roll | 3 elements | 3,862.3 | 274.6 | 14.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,274.7 | 2,125.0 | 14.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,724.8 | 1,810.0 | 14.77× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,794.8 | 1,810.0 | 14.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,589.9 | 510.0 | 14.88× faster |
| Arguments: var correction | 8 × 3, float64 | 4,613.1 | 308.5 | 14.95× faster |
| Array protocol: contains | 3 int64 elements | 890.1 | 59.3 | 15.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,259.8 | 1,770.0 | 15.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,289.8 | 1,770.0 | 15.42× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,515.1 | 1,840.0 | 15.50× faster |
| tile | 3 elements | 1,881.2 | 121.3 | 15.51× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,802.1 | 308.5 | 15.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,573.3 | 288.6 | 15.85× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,294.8 | 328.4 | 16.12× faster |
| Arguments: unique options | 8 elements | 8,111.4 | 487.6 | 16.64× faster |
| unique | 1,024 elements | 7,282.3 | 402.6 | 18.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,209.7 | 1,370.0 | 18.40× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,089.8 | 1,360.0 | 18.45× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,860.1 | 1,340.0 | 19.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,040.1 | 1,340.0 | 19.43× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,754.6 | 706.6 | 19.47× faster |
| std | 3 elements | 4,736.0 | 215.7 | 21.96× faster |
| unique | 3 elements | 4,347.0 | 188.3 | 23.09× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,262.9 | 557.3 | 30.98× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 125,629.0 | 3,879.9 | 32.38× faster |
| unique: axis=0, return index | 8 × 2 | 13,759.9 | 420.0 | 32.76× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,854.8 | 560.0 | 33.67× faster |
| isclose | 3 elements | 7,796.0 | 230.7 | 33.79× faster |
| unique: axis=0, return counts | 512 × 2 | 127,873.9 | 3,679.9 | 34.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 179,422.1 | 4,926.6 | 36.42× faster |
| unique: axis=0, return counts | 8 × 2 | 15,939.9 | 430.0 | 37.07× faster |
| unique: axis=0, return index | 512 × 2 | 135,363.8 | 3,299.9 | 41.02× faster |
| allclose | 3 elements | 8,867.9 | 152.8 | 58.04× faster |
| 3D vector cross product | pre-existing rows | 10,079.0 | 88.6 | 113.76× faster |
| Array protocol: repr | 3 int64 elements | 11,440.9 | 95.9 | 119.30× faster |
| cross | 3 elements | 10,879.9 | 83.8 | 129.83× faster |
| coplanar | 4 points | 12,064.5 | 54.0 | 223.42× faster |
| coplanar | 1,024 points | 659,625.4 | 905.6 | 728.38× faster |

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
