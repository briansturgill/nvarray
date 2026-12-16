# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:44 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.28× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.5 | 71.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 72.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 68.0 | 70.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 69.0 | 71.0 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 56.2 | 56.2 | same speed |
| Array method: tolist | 3 elements | 127.9 | 124.8 | 1.02× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 211.3 | 202.6 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 53.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,717.4 | 72,118.4 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,211.1 | 15,390.1 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,956.0 | 83,005.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 96.7 | 88.6 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.5 | 202.5 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,167.9 | 64,554.4 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,175.8 | 51,886.3 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,282.3 | 1,123.2 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,396.2 | 1,217.6 | 1.15× faster |
| Array method: transpose | 1,024 elements | 186.5 | 162.0 | 1.15× faster |
| Array method: transpose | 3 elements | 194.0 | 165.0 | 1.18× faster |
| Array method: reshape | 1,024 elements | 168.5 | 143.3 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 269.3 | 228.7 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.0 | 124.0 | 1.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,690.1 | 11,135.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| zeros | 1,024 elements | 199.9 | 161.3 | 1.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,940.0 | 11,110.1 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,960.0 | 11,065.1 | 1.26× faster |
| Array method: ravel | 1,024 elements | 119.2 | 93.6 | 1.27× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,150.0 | 900.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 114.1 | 88.7 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| Array method: reshape | 3 elements | 170.9 | 131.4 | 1.30× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| nvarray | 3 elements | 129.1 | 91.5 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| empty | 1,024 elements | 157.2 | 109.7 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,691.1 | 1,872.9 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| sqrt | 1,024 elements | 576.7 | 397.1 | 1.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,020.0 | 3,435.0 | 1.46× faster |
| empty | 3 elements | 130.8 | 89.3 | 1.46× faster |
| integer equal | 1,024 elements, int64 | 399.8 | 267.8 | 1.49× faster |
| zeros | 3 elements | 128.4 | 85.8 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| float64 | scalar 1,024 | 123.5 | 82.0 | 1.51× faster |
| multiply | 1,024 elements | 464.3 | 306.7 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 81.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| iterable | 3 elements | 112.0 | 73.0 | 1.53× faster |
| iterable | 1,024 elements | 113.0 | 73.5 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,175.1 | 4,655.0 | 1.54× faster |
| greater equal | 1,024 elements | 403.8 | 261.9 | 1.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| arctan | 1,024 elements | 3,479.0 | 2,226.5 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| fmax | 1,024 elements | 447.5 | 285.5 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,110.0 | 3,890.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,130.0 | 3,900.0 | 1.57× faster |
| integer subtract | 1,024 elements, int64 | 461.4 | 293.2 | 1.57× faster |
| integer less | 1,024 elements, int64 | 422.4 | 267.4 | 1.58× faster |
| indices | 32 × 32 | 2,321.0 | 1,468.0 | 1.58× faster |
| Array method: flatten | 1,024 elements | 311.0 | 196.6 | 1.58× faster |
| radians | 3 elements | 218.3 | 137.2 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 419.4 | 263.5 | 1.59× faster |
| Array method: copy | 1,024 elements | 310.1 | 194.4 | 1.60× faster |
| random.rand | 1,024 elements | 3,963.0 | 2,484.0 | 1.60× faster |
| fmin | 1,024 elements | 454.0 | 284.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 397.9 | 248.5 | 1.60× faster |
| isinf | 1,024 elements | 366.5 | 227.5 | 1.61× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 900.0 | 1.61× faster |
| equal | 1,024 elements | 403.0 | 249.9 | 1.61× faster |
| isnan | 1,024 elements | 368.5 | 228.0 | 1.62× faster |
| less equal | 1,024 elements | 403.4 | 249.1 | 1.62× faster |
| less | 1,024 elements | 403.6 | 248.9 | 1.62× faster |
| greater | 1,024 elements | 402.3 | 248.0 | 1.62× faster |
| integer multiply | 1,024 elements, int64 | 603.5 | 372.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,863.0 | 2,997.1 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.5 | 800.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 9,200.0 | 1.63× faster |
| Output reuse: isfinite | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| trunc | 3 elements | 241.0 | 147.5 | 1.63× faster |
| Array method: all | 1,024 elements | 779.5 | 476.4 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 415.2 | 253.2 | 1.64× faster |
| array | 3 elements | 232.2 | 141.4 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 436.4 | 265.5 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 225.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 415.7 | 250.8 | 1.66× faster |
| Arguments: bincount weights | 512 elements | 945.0 | 570.0 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 436.6 | 263.3 | 1.66× faster |
| Array method: copy | 3 elements | 170.9 | 103.0 | 1.66× faster |
| deg2rad | 3 elements | 229.6 | 138.2 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,260.0 | 3,160.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 421.1 | 252.8 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 436.0 | 261.6 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| sqrt out | 512 elements | 500.0 | 300.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,350.0 | 5,600.0 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 437.9 | 262.2 | 1.67× faster |
| bitwise and | 1,024 elements | 495.7 | 296.2 | 1.67× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 400.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,550.0 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| bitwise xor | 1,024 elements | 498.4 | 296.9 | 1.68× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 405.0 | 1.68× faster |
| fabs | 3 elements | 238.5 | 141.5 | 1.69× faster |
| Array method: flatten | 3 elements | 174.0 | 103.2 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,481.5 | 1,469.1 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 628.5 | 371.9 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| operator.xor | 1,024 elements | 514.2 | 303.6 | 1.69× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| fmax | 3 elements | 267.0 | 157.0 | 1.70× faster |
| trunc | 1,024 elements | 383.0 | 225.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,853.1 | 4,020.5 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,500.0 | 1.71× faster |
| fmin.different | 1,024 elements | 423.0 | 247.5 | 1.71× faster |
| divide | 1,024 elements | 479.4 | 279.7 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| fmin | 3 elements | 268.0 | 156.0 | 1.72× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.1 | 3,390.0 | 1.72× faster |
| isfinite | 1,024 elements | 360.5 | 209.5 | 1.72× faster |
| remainder | 3 elements | 249.8 | 145.1 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| not equal | 1,024 elements | 457.7 | 264.5 | 1.73× faster |
| Output reuse: add | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| mod | 3 elements | 250.1 | 144.3 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,150.0 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 700.0 | 1.74× faster |
| bitwise or | 1,024 elements | 487.2 | 279.4 | 1.74× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| subtract | 1,024 elements | 427.2 | 243.6 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 511.1 | 291.4 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.1 | 1,060.0 | 1.75× faster |
| sinh | 3 elements | 250.5 | 142.5 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.5 | 5,200.0 | 1.76× faster |
| rint | 1,024 elements | 380.0 | 215.5 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 503.1 | 284.7 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| arcsinh | 3 elements | 254.5 | 143.5 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 310.0 | 1.77× faster |
| Output reuse: maximum | 512 × 3, float64 | 870.0 | 490.1 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 495.0 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,150.0 | 1.78× faster |
| Output reuse: isnan | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: isinf | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| logical and | 1,024 elements | 750.1 | 420.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,850.0 | 1.79× faster |
| Output reuse: radians | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| concatenate | 1,024 elements | 702.0 | 392.0 | 1.79× faster |
| true divide | 1,024 elements | 458.3 | 255.8 | 1.79× faster |
| random.seed | seed value | 1,705.0 | 951.5 | 1.79× faster |
| fromiter | 3 elements | 436.5 | 243.5 | 1.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 730.0 | 1.79× faster |
| logical or | 1,024 elements | 745.5 | 415.3 | 1.80× faster |
| integer minimum | 1,024 elements, int64 | 437.1 | 243.4 | 1.80× faster |
| ndim | 3 elements | 159.0 | 88.5 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,244.8 | 2,362.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 450.0 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 507.9 | 281.9 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| expm1 | 3 elements | 240.5 | 133.0 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| ndim | 1,024 elements | 160.0 | 88.0 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.8 | 120.8 | 1.82× faster |
| rad2deg | 3 elements | 226.6 | 124.4 | 1.82× faster |
| floor divide | 3 elements | 248.0 | 136.0 | 1.82× faster |
| integer add | 3 elements, int64 | 240.9 | 132.1 | 1.82× faster |
| degrees | 3 elements | 220.0 | 120.6 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 980.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 438.7 | 239.8 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.3 | 262.4 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 485.0 | 1.84× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| arcsin | 3 elements | 243.5 | 132.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| rint | 3 elements | 236.0 | 127.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,050.0 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 205.0 | 1.85× faster |
| frombuffer.writable | 3 elements | 184.5 | 99.5 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| log1p | 3 elements | 260.0 | 140.0 | 1.86× faster |
| Output reuse: square | 512 × 3, float64 | 520.1 | 280.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,600.0 | 860.1 | 1.86× faster |
| empty like | 3 elements | 213.0 | 114.5 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 1,187.0 | 637.8 | 1.86× faster |
| nvarray | 1,024 elements | 270.5 | 145.3 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 185.5 | 99.5 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,130.1 | 5,955.1 | 1.87× faster |
| exp | 1,024 elements | 3,162.0 | 1,690.5 | 1.87× faster |
| true divide | 3 elements | 251.9 | 134.6 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.5 | 5,100.0 | 1.87× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 620.1 | 330.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 335.0 | 1.88× faster |
| log10 | 3 elements | 252.0 | 134.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| copy | 1,024 elements | 467.0 | 248.0 | 1.88× faster |
| arctan | 3 elements | 243.0 | 129.0 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 1,202.5 | 637.3 | 1.89× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| sin out | 8 elements | 340.1 | 180.0 | 1.89× faster |
| concatenate | 3 elements | 394.0 | 208.5 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| Output reuse: trunc | 512 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| Output reuse: floor | 512 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| log | 3 elements | 243.0 | 128.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| divide | 3 elements | 252.6 | 132.7 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| unique: return counts | 512 elements | 7,605.1 | 3,970.0 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| square | 1,024 elements | 397.0 | 206.5 | 1.92× faster |
| Array method: min | 1,024 elements | 453.2 | 235.7 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,224.1 | 635.2 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 405.0 | 210.0 | 1.93× faster |
| log2 | 3 elements | 244.0 | 126.5 | 1.93× faster |
| integer floor divide | 3 elements, int64 | 238.1 | 123.4 | 1.93× faster |
| integer multiply | 3 elements, int64 | 251.5 | 130.3 | 1.93× faster |
| integer subtract | 3 elements, int64 | 240.8 | 124.7 | 1.93× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 585.0 | 1.93× faster |
| exp | 3 elements | 243.0 | 125.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| sqrt out | 8 elements | 310.0 | 160.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 512 × 3, float64 | 535.0 | 275.0 | 1.95× faster |
| Output reuse: exp | 512 × 3, float64 | 4,890.0 | 2,510.0 | 1.95× faster |
| arctan2 | 3 elements | 270.9 | 139.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 410.0 | 1.95× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 810.0 | 415.0 | 1.95× faster |
| Array method: astype | 3 elements | 222.4 | 113.9 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Output reuse: rint | 512 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| logical not | 1,024 elements | 675.3 | 343.9 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 238.5 | 121.0 | 1.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| operator.divmod | 3 elements | 566.8 | 287.4 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,700.0 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 810.0 | 410.0 | 1.98× faster |
| fmin.different | 3 elements | 239.0 | 120.5 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,600.5 | 1.98× faster |
| integer divmod | 3 elements, int64 | 545.8 | 274.6 | 1.99× faster |
| expm1 | 1,024 elements | 3,843.5 | 1,932.0 | 1.99× faster |
| logical xor | 3 elements | 245.6 | 123.2 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.0 | 190.5 | 1.99× faster |
| maximum | 1,024 elements | 429.8 | 215.3 | 2.00× faster |
| minimum | 1,024 elements | 431.0 | 215.9 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 135.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| copy | 3 elements | 310.0 | 155.0 | 2.00× faster |
| column stack | 1,024 elements | 1,683.0 | 840.0 | 2.00× faster |
| add | 1,024 elements | 440.5 | 219.2 | 2.01× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 905.0 | 450.0 | 2.01× faster |
| signbit | 1,024 elements | 330.0 | 164.0 | 2.01× faster |
| integer power | 3 elements, int64 | 240.0 | 118.8 | 2.02× faster |
| integer pow | 3 elements, int64 | 253.2 | 125.2 | 2.02× faster |
| floor | 1,024 elements | 377.3 | 186.4 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 375.0 | 184.8 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| right shift | 3 elements | 256.4 | 126.1 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| empty like | 1,024 elements | 242.5 | 119.0 | 2.04× faster |
| tan | 3 elements | 221.4 | 108.6 | 2.04× faster |
| Array method: max | 1,024 elements | 480.8 | 235.4 | 2.04× faster |
| log1p | 1,024 elements | 5,207.0 | 2,547.0 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 259.7 | 126.7 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| random.uniform | 1,024 elements | 5,311.0 | 2,584.5 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.5 | 6,900.0 | 2.06× faster |
| left shift | 3 elements | 242.8 | 117.7 | 2.06× faster |
| integer operator.add | 3 elements, int64 | 267.7 | 129.6 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 397.7 | 191.9 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 266.6 | 128.6 | 2.07× faster |
| sign | 1,024 elements | 707.5 | 341.1 | 2.07× faster |
| isnan | 3 elements | 246.0 | 118.5 | 2.08× faster |
| logical and | 3 elements | 259.4 | 124.9 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,160.0 | 4,870.0 | 2.09× faster |
| bitwise xor | 3 elements | 240.8 | 115.3 | 2.09× faster |
| abs | 1,024 elements | 367.0 | 175.6 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| isscalar | 3 elements | 537.0 | 256.5 | 2.09× faster |
| sin | 3 elements | 222.7 | 106.3 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.5 | 500.5 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: tan | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: sign | 512 × 3, float64 | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,750.1 | 3,690.0 | 2.10× faster |
| integer positive | 3 elements, int64 | 213.4 | 101.6 | 2.10× faster |
| size | 1,024 elements | 196.5 | 93.5 | 2.10× faster |
| integer operator.subtract | 3 elements, int64 | 271.0 | 128.7 | 2.11× faster |
| Output reuse: cos | 512 × 3, float64 | 5,550.1 | 2,630.0 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| isscalar | 1,024 elements | 535.0 | 253.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.5 | 2.12× faster |
| integer minimum | 3 elements, int64 | 254.3 | 120.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| Array method: astype | 1,024 elements | 459.6 | 216.2 | 2.13× faster |
| arccos | 3 elements | 220.3 | 103.6 | 2.13× faster |
| logical or | 3 elements | 259.1 | 121.8 | 2.13× faster |
| signbit | 3 elements | 239.5 | 112.5 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 3,873.7 | 1,819.5 | 2.13× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: rint | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| square | 3 elements | 240.0 | 112.5 | 2.13× faster |
| bitwise not | 3 elements | 215.5 | 101.0 | 2.13× faster |
| size | 3 elements | 199.5 | 93.5 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 940.0 | 440.0 | 2.14× faster |
| Output reuse: signbit | 512 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,325.0 | 620.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 253.5 | 118.4 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: log1p | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 280.0 | 2.14× faster |
| integer mod | 3 elements, int64 | 240.1 | 112.0 | 2.14× faster |
| isfinite | 3 elements | 244.5 | 114.0 | 2.14× faster |
| absolute | 1,024 elements | 377.2 | 175.5 | 2.15× faster |
| cos | 3 elements | 234.1 | 108.9 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 273.1 | 126.8 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,350.0 | 1,090.0 | 2.16× faster |
| arcsin | 1,024 elements | 4,043.5 | 1,875.0 | 2.16× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| isinf | 3 elements | 247.5 | 114.5 | 2.16× faster |
| minimum | 3 elements | 244.5 | 113.0 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 325.0 | 150.0 | 2.17× faster |
| Output reuse: exp | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.5 | 600.0 | 2.17× faster |
| bitwise or | 3 elements | 245.7 | 113.3 | 2.17× faster |
| bitwise and | 3 elements | 245.4 | 113.1 | 2.17× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,050.1 | 5,080.0 | 2.18× faster |
| hypot | 3 elements | 257.4 | 118.2 | 2.18× faster |
| ceil | 1,024 elements | 403.0 | 184.8 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| integer abs | 3 elements, int64 | 215.6 | 98.8 | 2.18× faster |
| Output reuse: expm1 | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,530.1 | 700.0 | 2.19× faster |
| Output reuse: square | 8 × 3, float64 | 350.0 | 160.0 | 2.19× faster |
| Output reuse: logical not | 8 × 3, float64 | 350.0 | 160.0 | 2.19× faster |
| left shift | 1,024 elements | 506.9 | 231.6 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| Output reuse: sign | 8 × 3, float64 | 340.0 | 155.0 | 2.19× faster |
| greater equal | 3 elements | 250.1 | 113.9 | 2.20× faster |
| integer add | 1,024 elements, int64 | 484.5 | 220.6 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: trunc | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: ceil | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| log2 | 1,024 elements | 3,656.0 | 1,658.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 24,642.6 | 11,169.1 | 2.21× faster |
| right shift | 1,024 elements | 579.6 | 262.6 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| Output reuse: log | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| copysign | 1,024 elements | 723.0 | 327.0 | 2.21× faster |
| operator.left shift | 1,024 elements | 531.7 | 240.3 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| integer less | 3 elements, int64 | 253.4 | 114.5 | 2.21× faster |
| integer equal | 3 elements, int64 | 242.8 | 109.5 | 2.22× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 230.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 180.0 | 2.22× faster |
| vstack | 1,024 elements | 1,570.5 | 706.5 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,180.0 | 2,780.0 | 2.22× faster |
| bitwise invert | 3 elements | 214.7 | 96.4 | 2.23× faster |
| copysign | 3 elements | 259.5 | 116.5 | 2.23× faster |
| integer greater | 3 elements, int64 | 242.2 | 108.6 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| maximum | 3 elements | 245.7 | 110.1 | 2.23× faster |
| Output reuse: negative | 8 × 3, float64 | 335.0 | 150.0 | 2.23× faster |
| integer less equal | 3 elements, int64 | 258.8 | 115.8 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| Output reuse: invert | 8 × 3, int64 | 325.0 | 145.0 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 244.5 | 109.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 4,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.5 | 4,700.0 | 2.24× faster |
| integer maximum | 3 elements, int64 | 252.8 | 112.4 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.5 | 1,200.0 | 2.25× faster |
| less equal | 3 elements | 247.7 | 109.9 | 2.25× faster |
| operator.xor | 3 elements | 270.2 | 119.8 | 2.26× faster |
| sign | 3 elements | 233.0 | 103.1 | 2.26× faster |
| invert | 3 elements | 229.0 | 101.2 | 2.26× faster |
| operator.right shift | 1,024 elements | 562.5 | 248.4 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.0 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| Output reuse: isfinite | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| bincount | 3 elements | 241.5 | 106.5 | 2.27× faster |
| integer negative | 3 elements, int64 | 225.7 | 99.1 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 900.0 | 2.28× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,470.1 | 2,840.1 | 2.28× faster |
| Output reuse: floor divide | 8 × 3, float64 | 570.1 | 250.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| less | 3 elements | 249.1 | 108.8 | 2.29× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 6,200.0 | 2.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 205.0 | 2.29× faster |
| integer absolute | 3 elements, int64 | 216.5 | 94.3 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| greater | 3 elements | 248.0 | 107.8 | 2.30× faster |
| atleast 1d | 3 elements | 207.5 | 90.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 265.4 | 115.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 208.0 | 90.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: remainder | 8 × 3, float64 | 555.0 | 240.0 | 2.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,180.0 | 510.0 | 2.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,025.0 | 440.0 | 2.33× faster |
| sqrt | 3 elements | 212.4 | 91.1 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.8 | 114.4 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: log2 | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| column stack | 3 elements | 1,137.5 | 487.5 | 2.33× faster |
| negative | 1,024 elements | 428.9 | 183.8 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.5 | 900.0 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 499.6 | 213.7 | 2.34× faster |
| equal | 3 elements | 255.8 | 109.4 | 2.34× faster |
| integer not equal | 3 elements, int64 | 256.3 | 109.6 | 2.34× faster |
| unravel index | 3 elements | 503.0 | 215.0 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,700.0 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| negative | 3 elements | 219.1 | 93.1 | 2.35× faster |
| integer operator.less | 3 elements, int64 | 265.5 | 112.7 | 2.36× faster |
| Output reuse: abs | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 670.0 | 2.36× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 195.0 | 2.36× faster |
| positive | 3 elements | 227.9 | 96.6 | 2.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,000.0 | 2.36× faster |
| operator.divmod | 1,024 elements | 1,932.7 | 818.9 | 2.36× faster |
| operator.left shift | 3 elements | 274.7 | 116.3 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 274.3 | 116.1 | 2.36× faster |
| atleast 2d | 3 elements | 387.5 | 164.0 | 2.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: arccos | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 279.0 | 117.7 | 2.37× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,940.1 | 1,240.1 | 2.37× faster |
| integer abs | 1,024 elements, int64 | 468.7 | 197.6 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.5 | 1,200.0 | 2.38× faster |
| round.decimals | 3 elements | 1,589.5 | 669.0 | 2.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.8 | 114.2 | 2.38× faster |
| integer operator.invert | 3 elements, int64 | 234.7 | 98.6 | 2.38× faster |
| diag | 32 elements | 953.5 | 400.0 | 2.38× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.1 | 3,130.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| power | 1,024 elements | 6,803.8 | 2,845.2 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| pow | 1,024 elements | 7,151.8 | 2,983.4 | 2.40× faster |
| integer operator.less equal | 3 elements, int64 | 266.5 | 111.1 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 720.0 | 300.0 | 2.40× faster |
| Output reuse: fmax | 8 × 3, float64 | 480.1 | 200.0 | 2.40× faster |
| atleast 2d | 1,024 elements | 395.0 | 164.5 | 2.40× faster |
| result type | 1,024 elements | 165.8 | 69.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,350.5 | 3,050.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 230.9 | 95.8 | 2.41× faster |
| Output reuse: log | 512 × 3, float64 | 5,315.0 | 2,205.1 | 2.41× faster |
| integer operator.greater equal | 3 elements, int64 | 279.5 | 115.9 | 2.41× faster |
| Array method: prod | 3 elements | 447.5 | 185.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,650.0 | 4,000.0 | 2.41× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,475.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,800.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| bitwise not | 1,024 elements | 465.0 | 192.1 | 2.42× faster |
| 2D vector unary plus | pre-existing rows | 234.2 | 96.6 | 2.42× faster |
| not equal | 3 elements | 267.1 | 110.1 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,950.0 | 4,100.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| operator.right shift | 3 elements | 281.1 | 115.7 | 2.43× faster |
| integer absolute | 1,024 elements, int64 | 449.1 | 184.8 | 2.43× faster |
| arccos | 1,024 elements | 4,446.7 | 1,825.7 | 2.44× faster |
| integer positive | 1,024 elements, int64 | 457.0 | 187.6 | 2.44× faster |
| integer operator.greater | 3 elements, int64 | 267.4 | 109.7 | 2.44× faster |
| absolute | 3 elements | 222.4 | 91.2 | 2.44× faster |
| logical not | 3 elements | 235.4 | 96.5 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,183.7 | 484.9 | 2.44× faster |
| searchsorted | 1,024 elements | 9,190.6 | 3,764.0 | 2.44× faster |
| abs | 3 elements | 222.3 | 91.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,050.5 | 8,200.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| result type | 3 elements | 170.1 | 69.3 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,950.0 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.1 | 460.0 | 2.46× faster |
| hypot | 1,024 elements | 4,276.1 | 1,737.7 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| nonzero | 3 elements | 416.0 | 169.0 | 2.46× faster |
| floor | 3 elements | 221.6 | 90.0 | 2.46× faster |
| ceil | 3 elements | 234.3 | 95.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,850.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,450.5 | 2.47× faster |
| operator.floordiv | 1,024 elements | 1,273.2 | 514.9 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| shape | 1,024 elements | 182.0 | 73.5 | 2.48× faster |
| divmod | 1,024 elements | 5,471.3 | 2,204.0 | 2.48× faster |
| frombuffer | 1,024 elements | 221.0 | 89.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,950.0 | 4,000.0 | 2.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,070.0 | 430.0 | 2.49× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| bool | scalar 1,024 | 183.0 | 73.5 | 2.49× faster |
| bitwise invert | 1,024 elements | 448.3 | 180.0 | 2.49× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,370.1 | 550.0 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 278.6 | 111.6 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.5 | 2.50× faster |
| power | 3 elements | 259.8 | 104.0 | 2.50× faster |
| around.decimals | 3 elements | 1,604.0 | 642.0 | 2.50× faster |
| vstack | 3 elements | 1,229.5 | 492.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 225.2 | 89.8 | 2.51× faster |
| operator.floordiv | 3 elements | 305.2 | 121.6 | 2.51× faster |
| arange | 3 elements | 291.7 | 116.2 | 2.51× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,580.1 | 2,620.0 | 2.51× faster |
| integer operator.negative | 3 elements, int64 | 238.1 | 94.8 | 2.51× faster |
| Output reuse: sin | 512 × 3, float64 | 5,885.0 | 2,340.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,450.0 | 2.52× faster |
| bool | scalar 3 | 185.0 | 73.5 | 2.52× faster |
| shape | 3 elements | 182.5 | 72.5 | 2.52× faster |
| around.decimals | 1,024 elements | 2,154.5 | 855.0 | 2.52× faster |
| pow | 3 elements | 276.9 | 109.8 | 2.52× faster |
| array equiv | 1,024 elements | 1,278.5 | 506.5 | 2.52× faster |
| integer divmod | 1,024 elements, int64 | 1,906.4 | 752.5 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 235.8 | 93.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,100.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| invert | 1,024 elements | 484.6 | 189.9 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 474.0 | 185.7 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.5 | 3,700.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 236.4 | 92.5 | 2.56× faster |
| unravel index | 1,024 elements | 1,814.5 | 709.5 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,100.0 | 2.56× faster |
| integer operator.positive | 3 elements, int64 | 239.3 | 93.3 | 2.56× faster |
| full | 1,024 elements | 739.0 | 288.0 | 2.57× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,600.0 | 2,180.0 | 2.57× faster |
| add | 3 elements | 243.5 | 94.7 | 2.57× faster |
| frombuffer | 3 elements | 229.0 | 89.0 | 2.57× faster |
| round.decimals | 1,024 elements | 2,383.0 | 925.0 | 2.58× faster |
| diag | 3 elements | 757.5 | 294.0 | 2.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 490.0 | 190.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 7,015.1 | 2,715.1 | 2.58× faster |
| integer operator.positive | 1,024 elements, int64 | 501.3 | 193.9 | 2.59× faster |
| array equal | 1,024 elements | 1,069.0 | 413.0 | 2.59× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 474.1 | 181.9 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: log10 | 8 × 3, float64 | 470.1 | 180.0 | 2.61× faster |
| Output reuse: power | 8 × 3, float64 | 640.0 | 245.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| reshape | 3 elements | 518.5 | 198.0 | 2.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 550.0 | 210.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 252.1 | 96.1 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| Array method: max | 3 elements | 369.4 | 140.6 | 2.63× faster |
| transpose | 16 × 64 | 306.5 | 116.5 | 2.63× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,900.0 | 2.63× faster |
| Array method: min | 3 elements | 369.8 | 140.5 | 2.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,500.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| transpose | 1 × 3 | 308.5 | 117.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,050.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 370.1 | 140.0 | 2.64× faster |
| Array method: any | 3 elements | 745.5 | 282.0 | 2.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,050.0 | 2.65× faster |
| multiply | 3 elements | 250.1 | 94.3 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 4,100.0 | 2.66× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,050.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 300.0 | 2.67× faster |
| sinh | 1,024 elements | 6,428.6 | 2,408.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,600.0 | 2.67× faster |
| log | 1,024 elements | 3,723.5 | 1,392.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,700.0 | 2.68× faster |
| subtract | 3 elements | 243.9 | 91.1 | 2.68× faster |
| diagonal | 1 × 3 | 522.0 | 194.5 | 2.68× faster |
| where(condition): 2d | 512 × 2 | 4,215.0 | 1,570.0 | 2.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,210.0 | 450.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| diagonal | 32 × 32 | 525.5 | 195.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: right shift | 512 × 3, int64 | 810.0 | 300.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,350.0 | 4,200.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| eye | 32 × 32 | 991.5 | 366.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 235.9 | 86.9 | 2.71× faster |
| arctan2 | 1,024 elements | 8,558.1 | 3,150.2 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.5 | 4,600.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| reshape | 1,024 elements | 596.0 | 218.0 | 2.73× faster |
| array equiv | 3 elements | 1,022.0 | 373.0 | 2.74× faster |
| full like | 1,024 elements | 861.0 | 314.0 | 2.74× faster |
| 2D vector addition | pre-existing rows | 266.3 | 96.9 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 680.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.5 | 1,400.0 | 2.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 830.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: subtract | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| eye | 2 × 2 | 756.5 | 273.5 | 2.77× faster |
| sin out | 512 elements | 2,270.0 | 820.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,100.0 | 2.78× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,005.1 | 720.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 830.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,925.0 | 690.0 | 2.79× faster |
| Arguments: index range | 512 × 3, float64 | 17,665.1 | 6,330.1 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 4,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| outer | 1,024 elements | 6,402.1 | 2,279.5 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 270.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,250.0 | 4,700.0 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: divide | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| flip | 3 elements | 345.5 | 122.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,550.0 | 900.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 420.0 | 2.83× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,730.0 | 610.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,680.0 | 590.0 | 2.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 840.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.5 | 700.0 | 2.86× faster |
| ones | 1,024 elements | 788.8 | 275.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,400.0 | 2.86× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,175.0 | 410.0 | 2.87× faster |
| Output reuse: sum | 512 × 3, float64 | 5,160.0 | 1,800.0 | 2.87× faster |
| flip | 1,024 elements | 345.5 | 120.5 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,150.0 | 2.87× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,350.0 | 470.0 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,140.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 4,100.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| Arguments: interp period | 512 elements | 9,505.1 | 3,300.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| Output reuse: maximum | 8 × 3, float64 | 490.0 | 170.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,545.0 | 880.1 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 825.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 3D vector addition | pre-existing rows | 282.2 | 97.3 | 2.90× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,300.1 | 3,550.0 | 2.90× faster |
| all | 1,024 elements | 1,289.8 | 443.1 | 2.91× faster |
| count nonzero | 3 elements | 230.0 | 79.0 | 2.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,950.0 | 4,100.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 306.5 | 105.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,794.5 | 613.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 4,200.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,803.0 | 614.5 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,150.0 | 2.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,387.8 | 471.7 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.6 | 128.1 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,000.0 | 2.95× faster |
| intp | scalar 3 | 212.5 | 72.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.5 | 4,300.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,150.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| normalize | 1,024 elements | 1,841.8 | 622.5 | 2.96× faster |
| logical xor | 1,024 elements | 851.9 | 287.8 | 2.96× faster |
| trace | 32 × 32 | 761.0 | 257.0 | 2.96× faster |
| trace | 1 × 3 | 736.0 | 248.5 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 290.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,000.0 | 2.97× faster |
| intp | scalar 1,024 | 217.5 | 73.0 | 2.98× faster |
| int64 | scalar 3 | 215.0 | 72.0 | 2.99× faster |
| integer power | 1,024 elements, int64 | 1,493.1 | 498.4 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| int64 | scalar 1,024 | 216.0 | 72.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.5 | 4,000.0 | 3.00× faster |
| random.randint | 1,024 elements | 8,687.5 | 2,893.0 | 3.00× faster |
| squeeze | 1 × 3 | 234.5 | 78.0 | 3.01× faster |
| fliplr | 3 elements | 271.5 | 90.0 | 3.02× faster |
| fliplr | 1,024 elements | 275.5 | 91.0 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 15,495.1 | 5,110.1 | 3.03× faster |
| sort | 3 elements, non-monotonic | 592.5 | 195.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.6 | 87.7 | 3.05× faster |
| divmod | 3 elements | 570.5 | 186.8 | 3.05× faster |
| take | 1,024 elements | 1,370.0 | 448.5 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 700.0 | 3.06× faster |
| frombuffer.offset | 1,024 elements | 413.0 | 135.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,000.0 | 3.06× faster |
| Output reuse: equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: less equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: greater equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,250.5 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,950.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| positive | 1,024 elements | 608.5 | 197.3 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,095.0 | 354.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 805.0 | 260.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| stack | 1,024 elements | 1,750.4 | 563.4 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| 2D vector subtraction | pre-existing rows | 272.0 | 87.2 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,250.0 | 3.12× faster |
| integer pow | 1,024 elements, int64 | 1,487.7 | 476.6 | 3.12× faster |
| Output reuse: less | 8 × 3, float64 | 500.0 | 160.0 | 3.12× faster |
| array equal | 3 elements | 861.0 | 275.5 | 3.13× faster |
| frombuffer.offset | 3 elements | 421.0 | 134.5 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.5 | 4,900.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| arange | 1,024 elements | 660.9 | 210.8 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,800.0 | 3.15× faster |
| Array method: sum | 1,024 elements | 533.6 | 169.6 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,050.0 | 3.15× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.5 | 87.1 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 450.0 | 3.16× faster |
| Output reuse: not equal | 8 × 3, float64 | 505.0 | 160.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,100.0 | 3.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.5 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,680.1 | 4,955.1 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| integer operator.power | 1,024 elements, int64 | 1,510.0 | 476.8 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,700.0 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 605.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| linspace: retstep=True | 512 samples | 3,210.0 | 1,010.0 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,950.0 | 2,500.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| Output reuse: greater | 8 × 3, float64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,020.0 | 320.0 | 3.19× faster |
| matmul | 3 elements | 447.7 | 140.1 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| 3D vector subtraction | pre-existing rows | 282.7 | 87.9 | 3.22× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 515.0 | 160.0 | 3.22× faster |
| flatnonzero | 3 elements | 753.0 | 233.5 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,647.6 | 5,467.1 | 3.23× faster |
| integer mod | 1,024 elements, int64 | 1,618.1 | 497.9 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,400.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 520.0 | 160.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.5 | 4,800.0 | 3.25× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,610.1 | 2,335.1 | 3.26× faster |
| count nonzero | 1,024 elements | 518.5 | 159.0 | 3.26× faster |
| Output reuse: stack | 8 × 3, float64 | 1,800.0 | 550.1 | 3.27× faster |
| Array method: prod | 1,024 elements | 1,666.0 | 509.0 | 3.27× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 290.0 | 3.28× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,150.0 | 655.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,850.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,000.0 | 3.30× faster |
| random.rand | 3 elements | 432.5 | 131.0 | 3.30× faster |
| diff | 1,024 elements | 1,611.5 | 488.0 | 3.30× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 1,080.0 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 400.0 | 3.33× faster |
| moveaxis | 1 × 3 | 1,984.5 | 596.0 | 3.33× faster |
| Arguments: std correction | 512 × 3, float64 | 15,665.1 | 4,700.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| argmax | 1,024 elements | 1,077.5 | 323.0 | 3.34× faster |
| Array protocol: iter | 3 int64 elements | 456.4 | 136.8 | 3.34× faster |
| cumprod | 1,024 elements | 4,630.3 | 1,386.6 | 3.34× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,750.2 | 4,715.1 | 3.34× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 430.0 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,115.1 | 2,120.0 | 3.36× faster |
| Array method: sum | 3 elements | 353.6 | 105.3 | 3.36× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,650.1 | 490.8 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| broadcast arrays | 1,024 elements | 983.0 | 291.0 | 3.38× faster |
| Array method: any | 1,024 elements | 868.0 | 256.5 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 360.0 | 3.39× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,170.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 630.0 | 3.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| moveaxis | 16 × 64 | 2,029.5 | 592.0 | 3.43× faster |
| identity | 32 × 32 | 1,386.0 | 404.0 | 3.43× faster |
| diff | 3 elements | 1,361.0 | 395.5 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 180.0 | 3.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 560.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,450.5 | 1,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 650.0 | 3.48× faster |
| meshgrid | two 32-element vectors | 7,927.6 | 2,274.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| log10 | 1,024 elements | 5,266.5 | 1,500.5 | 3.51× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.6 | 143.2 | 3.52× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,020.0 | 290.0 | 3.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 610.0 | 3.52× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,585.0 | 3.53× faster |
| Output reuse: mean | 512 × 3, float64 | 6,350.1 | 1,800.0 | 3.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 600.0 | 3.53× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.1 | 280.0 | 3.54× faster |
| ones like | 1,024 elements | 1,022.5 | 289.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.1 | 530.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| integer remainder | 1,024 elements, int64 | 1,699.3 | 478.3 | 3.55× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,320.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.7 | 143.6 | 3.56× faster |
| broadcast arrays | 3 elements | 980.5 | 275.5 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 522.7 | 146.8 | 3.56× faster |
| ix  | 1,024 elements | 1,748.1 | 490.4 | 3.56× faster |
| mod | 1,024 elements | 5,121.7 | 1,432.5 | 3.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,895.0 | 530.0 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.2 | 142.8 | 3.58× faster |
| remainder | 1,024 elements | 4,894.1 | 1,365.5 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.6 | 142.7 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| ravel multi index | 3 elements | 614.0 | 171.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| stack | 3 elements | 1,297.7 | 360.8 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 865.0 | 240.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,145.0 | 590.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,300.0 | 3.65× faster |
| linalg.norm | 1,024 elements | 1,194.5 | 327.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 536.9 | 146.1 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 538.0 | 145.8 | 3.69× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.8 | 137.9 | 3.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.1 | 2,420.1 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 1,400.0 | 3.71× faster |
| identity | 2 × 2 | 1,108.0 | 297.5 | 3.72× faster |
| where | 3 elements | 484.2 | 130.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.4 | 136.5 | 3.73× faster |
| vecdot | 3 elements | 418.0 | 112.0 | 3.73× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| Arguments: fromiter count | 512 Python integers | 7,310.1 | 1,950.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| in-place mod | 1,024 elements | 2,250.0 | 600.0 | 3.75× faster |
| fromiter | 1,024 elements | 13,693.6 | 3,651.5 | 3.75× faster |
| take | 3 elements | 684.5 | 182.0 | 3.76× faster |
| 2D vector addition | existing row, tuple as right operand | 430.7 | 114.5 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,770.1 | 470.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.1 | 138.8 | 3.77× faster |
| rollaxis | 1 × 3 | 501.5 | 133.0 | 3.77× faster |
| integer true divide | 3 elements, int64 | 519.5 | 137.7 | 3.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 1,100.0 | 3.77× faster |
| rollaxis | 16 × 64 | 500.5 | 132.5 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 942.0 | 249.0 | 3.78× faster |
| ix  | 3 elements | 1,775.2 | 469.0 | 3.79× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.1 | 134.7 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,200.0 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.0 | 138.4 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| squared distance | 1,024 elements | 1,245.5 | 326.8 | 3.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| where | 1,024 elements | 1,063.7 | 278.8 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.6 | 138.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.0 | 490.0 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| isposinf | 1,024 elements | 1,364.0 | 354.5 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.3 | 137.3 | 3.86× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 521.6 | 135.1 | 3.86× faster |
| broadcast shapes | 3 elements | 961.5 | 249.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 559.2 | 144.4 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.8 | 112.6 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 575.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.5 | 107.0 | 3.91× faster |
| hstack | 1,024 elements | 1,443.2 | 368.3 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| integer divide | 3 elements, int64 | 526.5 | 133.2 | 3.95× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,585.0 | 400.0 | 3.96× faster |
| repeat | 1,024 elements | 1,953.5 | 490.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| Output reuse: argmin | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.1 | 2,110.0 | 4.01× faster |
| deg2rad | 1,024 elements | 1,256.1 | 312.3 | 4.02× faster |
| radians | 1,024 elements | 1,243.1 | 308.9 | 4.02× faster |
| 2D vector addition | existing row, tuple as left operand | 434.2 | 107.5 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,040.1 | 1,240.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 434.8 | 106.9 | 4.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,010.0 | 1,230.0 | 4.07× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 447.3 | 109.8 | 4.07× faster |
| integer operator.matmul | 3 elements, int64 | 486.3 | 119.3 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 436.6 | 106.9 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 15,080.1 | 3,690.0 | 4.09× faster |
| expand dims | 3 elements | 1,191.5 | 290.5 | 4.10× faster |
| expand dims | 1,024 elements | 1,179.0 | 287.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 449.9 | 109.4 | 4.11× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 590.0 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 440.3 | 106.8 | 4.12× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,300.0 | 1,770.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| rad2deg | 1,024 elements | 1,186.7 | 287.4 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 442.6 | 106.8 | 4.14× faster |
| degrees | 1,024 elements | 1,252.4 | 301.8 | 4.15× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,870.0 | 450.0 | 4.16× faster |
| 3D vector addition | existing row, tuple as left operand | 471.1 | 113.1 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| integer operator.true divide | 3 elements, int64 | 536.1 | 128.5 | 4.17× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 870.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 950.0 | 4.20× faster |
| full | 3 elements | 481.0 | 114.5 | 4.20× faster |
| broadcast to | 1,024 elements | 1,630.5 | 388.0 | 4.20× faster |
| ptp | 1,024 elements | 1,674.0 | 398.0 | 4.21× faster |
| broadcast to | 3 elements | 1,622.5 | 385.5 | 4.21× faster |
| Output reuse: radians | 512 × 3, float64 | 1,810.0 | 430.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 450.5 | 107.0 | 4.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 950.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| full like | 3 elements | 616.0 | 146.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,650.0 | 1,100.0 | 4.23× faster |
| Array method: all | 3 elements | 652.2 | 153.6 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 455.3 | 107.2 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,250.2 | 3,560.0 | 4.28× faster |
| around | 1,024 elements | 902.0 | 210.5 | 4.29× faster |
| matmul | 1,024 elements | 931.6 | 217.4 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 474.6 | 110.6 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.1 | 1,000.0 | 4.30× faster |
| 3D vector subtraction | existing row, tuple as right operand | 461.0 | 107.0 | 4.31× faster |
| array split | 1,024 elements | 4,432.5 | 1,028.5 | 4.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 290.0 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,410.2 | 6,770.1 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| cumsum | 1,024 elements | 4,440.5 | 1,020.0 | 4.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,096.1 | 5,075.2 | 4.35× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 2,800.0 | 4.36× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,795.0 | 410.0 | 4.38× faster |
| meshgrid | two 3-element vectors | 7,241.1 | 1,651.0 | 4.39× faster |
| operator.matmul | 3 elements | 440.5 | 100.0 | 4.41× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,675.0 | 380.0 | 4.41× faster |
| unique: return index | 512 elements | 8,970.1 | 2,030.1 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.9 | 107.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,930.2 | 6,290.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 550.0 | 4.45× faster |
| interp | 3 elements | 550.0 | 123.0 | 4.47× faster |
| Array protocol: iter | 1,024 int64 elements | 22,166.1 | 4,951.0 | 4.48× faster |
| interp.unordered | 3 elements | 549.0 | 122.5 | 4.48× faster |
| repeat | 3 elements | 677.0 | 151.0 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.1 | 890.0 | 4.49× faster |
| split | 1,024 elements | 4,946.0 | 1,100.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| linspace: endpoint=False | 512 samples | 3,000.1 | 665.0 | 4.51× faster |
| array split | 3 elements | 3,840.0 | 849.5 | 4.52× faster |
| Output reuse: stack | 512 × 3, float64 | 4,870.0 | 1,075.0 | 4.53× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,125.1 | 3,330.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,385.2 | 6,645.0 | 4.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 850.0 | 4.59× faster |
| clip | 1,024 elements | 1,667.3 | 362.8 | 4.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,990.0 | 650.0 | 4.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.1 | 1,020.0 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,450.0 | 530.0 | 4.62× faster |
| 2D vector dot product | pre-existing rows | 350.4 | 75.8 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 395.0 | 4.63× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,040.0 | 440.0 | 4.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 390.0 | 4.64× faster |
| Output reuse: take | 512 × 3, float64 | 2,090.0 | 450.0 | 4.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,150.0 | 2,400.0 | 4.65× faster |
| round | 1,024 elements | 865.5 | 185.5 | 4.67× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,580.0 | 980.0 | 4.67× faster |
| Arguments: var correction | 512 × 3, float64 | 15,750.1 | 3,370.0 | 4.67× faster |
| 2D vector cross product | pre-existing rows | 345.5 | 73.9 | 4.68× faster |
| vecdot | 1,024 elements | 866.5 | 184.0 | 4.71× faster |
| 3D vector dot product | pre-existing rows | 348.9 | 73.9 | 4.72× faster |
| interp | 1,024 elements | 3,298.0 | 698.5 | 4.72× faster |
| argwhere | 1,024 elements | 3,661.0 | 774.7 | 4.73× faster |
| zeros like: dtype=float | 8 elements | 805.0 | 170.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| dot | 3 elements | 350.2 | 73.0 | 4.80× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 310.0 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,960.2 | 5,605.0 | 4.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 800.0 | 4.81× faster |
| inner | 3 elements | 455.5 | 94.0 | 4.85× faster |
| distance | 1,024 elements | 1,706.2 | 351.5 | 4.85× faster |
| prod | 1,024 elements | 2,195.0 | 452.0 | 4.86× faster |
| operator.matmul | 1,024 elements | 880.5 | 181.0 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,300.0 | 4.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 450.0 | 4.89× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 200.0 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| split | 3 elements | 4,647.5 | 945.0 | 4.92× faster |
| Array method: mean | 1,024 elements | 1,590.0 | 322.5 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| array | 1,024 elements | 18,718.2 | 3,758.0 | 4.98× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| inner | 1,024 elements | 896.0 | 179.0 | 5.01× faster |
| dot | 1,024 elements | 825.8 | 164.9 | 5.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.1 | 1,790.0 | 5.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 800.0 | 5.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,345.0 | 460.0 | 5.10× faster |
| Output reuse: round | 8 × 3, float64 | 765.1 | 150.0 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,450.1 | 480.0 | 5.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,500.0 | 5.12× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,925.0 | 375.0 | 5.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 210.0 | 5.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,545.1 | 300.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| zeros like: dtype=bool | 512 elements | 930.0 | 180.0 | 5.17× faster |
| linalg.det | 32 × 32 | 6,329.1 | 1,217.5 | 5.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| nonzero | 1,024 elements | 2,296.0 | 440.5 | 5.21× faster |
| 3D vector squared length | pre-existing rows | 378.6 | 72.6 | 5.21× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.1 | 900.0 | 5.24× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 440.0 | 5.25× faster |
| bincount | 1,024 elements | 1,268.5 | 241.5 | 5.25× faster |
| 2D vector squared length | pre-existing rows | 378.1 | 71.6 | 5.28× faster |
| squared length | 1,024 elements | 814.4 | 153.9 | 5.29× faster |
| Array method: mean | 3 elements | 1,376.5 | 259.5 | 5.30× faster |
| flatnonzero | 1,024 elements | 2,695.5 | 504.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,710.0 | 500.0 | 5.42× faster |
| determinant | 32 × 32 | 6,314.5 | 1,164.3 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,320.1 | 980.0 | 5.43× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,220.0 | 590.0 | 5.46× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 690.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| squared length | 3 elements | 379.2 | 68.8 | 5.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,765.0 | 320.0 | 5.52× faster |
| amax | 1,024 elements | 1,032.6 | 187.2 | 5.52× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,285.1 | 1,320.0 | 5.52× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,550.0 | 460.0 | 5.54× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,275.0 | 230.0 | 5.54× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,995.0 | 540.0 | 5.55× faster |
| diagflat | 32 elements | 2,529.5 | 455.5 | 5.55× faster |
| argmin | 1,024 elements | 1,051.5 | 189.0 | 5.56× faster |
| amin | 1,024 elements | 1,103.0 | 198.1 | 5.57× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,225.0 | 220.0 | 5.57× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,790.0 | 320.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 1,700.0 | 5.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 500.0 | 5.70× faster |
| Array protocol: contains | 1,024 int64 elements | 1,225.5 | 214.6 | 5.71× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.1 | 1,480.0 | 5.73× faster |
| isclose | 1,024 elements | 10,332.6 | 1,796.0 | 5.75× faster |
| Arguments: unique options | 512 elements | 16,535.2 | 2,870.1 | 5.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,095.0 | 190.0 | 5.76× faster |
| ravel multi index | 1,024 elements | 3,709.5 | 642.5 | 5.77× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.1 | 870.0 | 5.94× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,900.5 | 2,000.0 | 5.95× faster |
| hstack | 3 elements | 938.0 | 157.4 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,900.1 | 2,975.0 | 6.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,410.1 | 1,730.0 | 6.02× faster |
| around | 3 elements | 740.0 | 122.5 | 6.04× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 440.0 | 6.09× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,730.0 | 1,750.0 | 6.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| argmax | 3 elements | 769.0 | 125.0 | 6.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,835.1 | 1,760.0 | 6.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| zeros like | 1,024 elements | 907.1 | 147.0 | 6.17× faster |
| ones | 3 elements | 547.7 | 88.7 | 6.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,905.1 | 1,110.0 | 6.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 270.0 | 6.26× faster |
| argmin | 3 elements | 780.0 | 124.0 | 6.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,080.1 | 170.1 | 6.35× faster |
| outer | 3 elements | 1,089.5 | 171.0 | 6.37× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| diagflat | 3 elements | 2,270.0 | 355.0 | 6.39× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,090.0 | 170.0 | 6.41× faster |
| ones like | 3 elements | 774.5 | 120.5 | 6.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,420.0 | 220.0 | 6.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,905.1 | 450.0 | 6.46× faster |
| sum | 1,024 elements | 1,103.0 | 170.7 | 6.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,780.0 | 430.0 | 6.47× faster |
| random.uniform | 3 elements | 1,228.0 | 189.0 | 6.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 160.0 | 6.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 210.0 | 6.52× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,270.1 | 1,110.0 | 6.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 1,900.0 | 6.58× faster |
| argsort | 3 elements, non-monotonic | 908.5 | 138.0 | 6.58× faster |
| unique: return index | 8 elements | 2,910.0 | 440.0 | 6.61× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,350.1 | 1,110.0 | 6.62× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,995.0 | 450.0 | 6.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,050.0 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,710.1 | 2,350.0 | 6.69× faster |
| Output reuse: amin | 8 × 3, float64 | 1,475.0 | 220.0 | 6.70× faster |
| searchsorted | 3 elements | 662.0 | 98.5 | 6.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 1,900.0 | 6.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,370.0 | 200.0 | 6.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,050.0 | 6.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 29,405.2 | 4,240.0 | 6.94× faster |
| allclose | 1,024 elements | 11,481.6 | 1,647.5 | 6.97× faster |
| round | 3 elements | 706.1 | 101.1 | 6.98× faster |
| tile | 1,024 elements | 2,446.0 | 347.5 | 7.04× faster |
| ptp | 3 elements | 1,395.5 | 198.0 | 7.05× faster |
| linspace | 1,024 elements | 3,292.8 | 466.4 | 7.06× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.1 | 150.0 | 7.07× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 405.0 | 7.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 1,700.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,385.0 | 195.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.5 | 1,000.0 | 7.20× faster |
| isneginf | 3 elements | 821.5 | 113.0 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| any | 3 elements | 1,239.0 | 169.5 | 7.31× faster |
| linspace: dtype=int64 | 8 samples | 3,290.0 | 450.0 | 7.31× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,755.0 | 240.0 | 7.31× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 380.0 | 7.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 1,700.0 | 7.44× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 410.0 | 7.51× faster |
| linspace: endpoint=False | 8 samples | 2,590.0 | 340.0 | 7.62× faster |
| prod | 3 elements | 970.0 | 126.0 | 7.70× faster |
| cumsum | 3 elements | 1,051.0 | 136.0 | 7.73× faster |
| nansum | 1,024 elements, finite/NaN | 4,404.0 | 569.0 | 7.74× faster |
| zeros like | 3 elements | 689.9 | 89.1 | 7.74× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,285.0 | 420.0 | 7.82× faster |
| Arguments: interp period | 8 elements | 5,730.0 | 720.0 | 7.96× faster |
| interp.unordered | 1,024 elements | 42,400.7 | 5,316.0 | 7.98× faster |
| indices | 2 × 2 | 1,703.0 | 213.5 | 7.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,750.2 | 3,600.0 | 7.99× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 220.0 | 8.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,860.2 | 3,580.1 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| 3D vector squared distance | pre-existing rows | 633.1 | 78.4 | 8.08× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,490.1 | 3,640.0 | 8.10× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 170.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| squared distance | 3 elements | 604.9 | 73.3 | 8.25× faster |
| any | 1,024 elements | 1,384.5 | 167.5 | 8.27× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,540.1 | 1,150.0 | 8.30× faster |
| mean | 1,024 elements | 1,824.5 | 219.5 | 8.31× faster |
| isposinf | 3 elements | 1,002.0 | 120.0 | 8.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| cumprod | 3 elements | 968.9 | 114.9 | 8.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,925.2 | 3,650.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| interp.periodic | 3 elements | 5,578.5 | 655.5 | 8.51× faster |
| cross | 1,024 × 3 | 16,075.2 | 1,874.6 | 8.58× faster |
| 2D vector squared distance | pre-existing rows | 634.0 | 73.6 | 8.61× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.1 | 210.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,880.2 | 3,455.0 | 8.65× faster |
| amax | 3 elements | 918.6 | 105.7 | 8.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,570.2 | 3,630.0 | 8.70× faster |
| amin | 3 elements | 956.9 | 110.0 | 8.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,405.1 | 1,540.0 | 8.70× faster |
| sum | 3 elements | 936.1 | 107.3 | 8.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,050.0 | 800.0 | 8.81× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| 3D vector length (norm) | pre-existing rows | 739.5 | 83.4 | 8.87× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,455.2 | 3,430.0 | 8.88× faster |
| std | 1,024 elements | 5,898.1 | 661.0 | 8.92× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.1 | 210.0 | 8.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 205.0 | 8.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| var | 1,024 elements | 5,637.5 | 619.0 | 9.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| clip | 3 elements | 1,307.1 | 141.7 | 9.22× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.1 | 530.0 | 9.26× faster |
| 2D vector length (norm) | pre-existing rows | 738.1 | 79.6 | 9.27× faster |
| fabs | 1,024 elements | 2,126.0 | 226.5 | 9.39× faster |
| linalg.norm | 3 elements | 752.4 | 79.6 | 9.45× faster |
| roll | 1,024 elements | 4,581.5 | 482.0 | 9.51× faster |
| sin | 1,024 elements | 3,971.9 | 416.8 | 9.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 700.0 | 9.64× faster |
| 3D vector distance | pre-existing rows | 1,033.5 | 107.0 | 9.66× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| distance | 3 elements | 1,022.2 | 101.9 | 10.03× faster |
| 2D vector distance | pre-existing rows | 1,083.1 | 106.2 | 10.20× faster |
| all | 3 elements | 1,129.0 | 110.6 | 10.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,300.1 | 1,200.0 | 10.25× faster |
| nansum | 3 elements, finite/NaN | 2,307.0 | 224.0 | 10.30× faster |
| Output reuse: all | 512 × 3, float64 | 5,050.1 | 490.0 | 10.31× faster |
| cos | 1,024 elements | 4,424.2 | 425.4 | 10.40× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 200.0 | 10.45× faster |
| mean | 3 elements | 1,651.0 | 155.5 | 10.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,720.1 | 1,841.0 | 10.71× faster |
| tan | 1,024 elements | 4,627.4 | 429.7 | 10.77× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 230.0 | 10.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,395.0 | 765.0 | 10.97× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.5 | 600.5 | 11.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,892.6 | 1,650.0 | 11.45× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,150.5 | 600.0 | 11.92× faster |
| Output reuse: std | 8 × 3, float64 | 5,495.1 | 460.0 | 11.95× faster |
| random.randint | 3 elements | 2,763.0 | 228.0 | 12.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,275.0 | 270.0 | 12.13× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 430.0 | 12.23× faster |
| normalize | 3 elements | 1,132.3 | 89.5 | 12.65× faster |
| linalg.det | 3 × 3 | 1,487.2 | 116.7 | 12.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,860.0 | 220.0 | 13.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,785.2 | 2,260.0 | 13.18× faster |
| 2D vector normalization | pre-existing rows | 1,177.0 | 89.3 | 13.18× faster |
| roll | 3 elements | 4,238.5 | 318.5 | 13.31× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,115.2 | 2,110.0 | 13.32× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,090.1 | 2,090.0 | 13.44× faster |
| determinant | 3 × 3 | 1,577.1 | 116.8 | 13.50× faster |
| linspace | 3 elements | 2,537.3 | 187.3 | 13.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,360.2 | 2,230.0 | 13.61× faster |
| Arguments: unique equal nan | 8 elements | 5,195.0 | 380.0 | 13.67× faster |
| 3D vector normalization | pre-existing rows | 1,233.3 | 89.8 | 13.73× faster |
| tile | 3 elements | 2,075.5 | 151.0 | 13.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,510.2 | 2,070.0 | 13.77× faster |
| unique: return counts | 8 elements | 5,425.1 | 390.0 | 13.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,075.2 | 2,155.0 | 13.96× faster |
| Arguments: var correction | 8 × 3, float64 | 5,360.0 | 380.0 | 14.11× faster |
| argwhere | 3 elements | 1,628.2 | 114.3 | 14.24× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,540.2 | 2,135.0 | 14.30× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,030.2 | 2,110.1 | 14.71× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,475.0 | 370.0 | 14.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,875.1 | 520.0 | 15.14× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,735.1 | 510.0 | 15.17× faster |
| nanmax | 3 elements, finite/NaN | 1,680.0 | 110.5 | 15.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,200.0 | 600.0 | 15.33× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,705.0 | 370.0 | 15.42× faster |
| Array protocol: contains | 3 int64 elements | 1,013.3 | 65.0 | 15.59× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,315.1 | 340.0 | 15.63× faster |
| Arguments: unique options | 8 elements | 8,835.0 | 565.0 | 15.64× faster |
| nanmin | 3 elements, finite/NaN | 1,719.0 | 108.0 | 15.92× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.1 | 340.0 | 16.50× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.1 | 340.1 | 16.52× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,095.1 | 1,670.0 | 16.82× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,970.2 | 1,640.0 | 17.66× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,945.2 | 1,580.0 | 17.69× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 29,150.2 | 1,640.0 | 17.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,210.1 | 840.0 | 19.30× faster |
| unique | 1,024 elements | 8,170.3 | 420.7 | 19.42× faster |
| unique | 3 elements | 4,800.0 | 201.5 | 23.82× faster |
| isclose | 3 elements | 8,446.1 | 272.0 | 31.05× faster |
| unique: axis=0, return counts | 512 × 2 | 135,255.8 | 4,280.0 | 31.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,625.2 | 620.0 | 31.65× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,320.9 | 4,725.0 | 32.03× faster |
| std | 3 elements | 5,099.0 | 157.0 | 32.48× faster |
| unique: axis=0, return index | 8 × 2 | 16,855.2 | 500.0 | 33.71× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,040.2 | 630.0 | 34.98× faster |
| unique: axis=0, return counts | 8 × 2 | 18,075.1 | 510.0 | 35.44× faster |
| unique: axis=0, return index | 512 × 2 | 147,100.9 | 3,860.0 | 38.11× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 201,496.7 | 4,990.1 | 40.38× faster |
| var | 3 elements | 4,750.0 | 116.5 | 40.77× faster |
| allclose | 3 elements | 9,677.6 | 151.0 | 64.09× faster |
| cross | 3 elements | 11,045.1 | 93.3 | 118.38× faster |
| 3D vector cross product | pre-existing rows | 11,495.6 | 92.6 | 124.14× faster |
| Array protocol: repr | 3 int64 elements | 13,018.1 | 104.2 | 124.93× faster |
| coplanar | 4 points | 13,569.1 | 51.0 | 266.06× faster |
| coplanar | 1,024 points | 689,971.8 | 1,025.5 | 672.82× faster |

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
