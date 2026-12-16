# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **2.74× faster** · Average nvarray vs NumPy: **4.36× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.0 | 68.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 68.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 213.7 | 213.2 | 1.00× faster |
| Array method: tolist | 3 elements | 134.4 | 132.9 | 1.01× faster |
| Array method: tolist | 1,024 elements | 17,175.1 | 16,326.1 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 53.4 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,762.6 | 82,488.6 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,173.0 | 72,242.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,380.5 | 1,280.9 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.5 | 207.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.5 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,217.4 | 1,065.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 271.1 | 237.2 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 167.4 | 140.0 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 79,277.0 | 65,908.5 | 1.20× faster |
| Array method: transpose | 1,024 elements | 191.5 | 158.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.0 | 123.5 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 650.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 113.2 | 91.2 | 1.24× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 64,266.4 | 51,542.4 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 201.0 | 159.7 | 1.26× faster |
| Array method: transpose | 3 elements | 211.5 | 165.5 | 1.28× faster |
| Array method: ravel | 3 elements | 113.3 | 86.7 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.5 | 700.0 | 1.36× faster |
| Array method: reshape | 3 elements | 175.2 | 128.5 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,880.1 | 9,870.0 | 1.41× faster |
| random.seed | seed value | 1,379.0 | 976.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,725.1 | 9,690.1 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,260.0 | 9,360.1 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| sqrt | 1,024 elements | 587.0 | 402.4 | 1.46× faster |
| empty | 1,024 elements | 149.3 | 102.2 | 1.46× faster |
| empty | 3 elements | 124.5 | 84.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,716.7 | 1,819.7 | 1.49× faster |
| nvarray | 1,024 elements | 204.2 | 136.4 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| nvarray | 3 elements | 130.3 | 86.4 | 1.51× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 250.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| zeros | 3 elements | 130.1 | 85.0 | 1.53× faster |
| equal | 1,024 elements | 408.6 | 266.6 | 1.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,150.0 | 750.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 394.6 | 256.6 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| multiply | 1,024 elements | 455.3 | 294.2 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,080.0 | 3,880.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,900.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| arctan | 1,024 elements | 3,592.5 | 2,284.5 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,250.0 | 3,335.1 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,115.0 | 3,880.1 | 1.58× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.1 | 303.8 | 1.58× faster |
| random.rand | 1,024 elements | 4,040.0 | 2,551.0 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 392.9 | 248.0 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 396.5 | 250.2 | 1.58× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 195.0 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 415.2 | 261.1 | 1.59× faster |
| Array method: all | 1,024 elements | 774.7 | 485.2 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| array | 3 elements | 215.8 | 134.8 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 468.9 | 292.4 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 399.3 | 248.2 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,495.1 | 4,655.0 | 1.61× faster |
| float64 | scalar 1,024 | 130.5 | 81.0 | 1.61× faster |
| iterable | 1,024 elements | 112.0 | 69.5 | 1.61× faster |
| sqrt out | 512 elements | 500.1 | 310.0 | 1.61× faster |
| iterable | 3 elements | 111.5 | 69.0 | 1.62× faster |
| arcsinh | 1,024 elements | 6,935.0 | 4,291.5 | 1.62× faster |
| greater equal | 1,024 elements | 403.3 | 249.1 | 1.62× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| less | 1,024 elements | 424.0 | 261.1 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| greater | 1,024 elements | 424.2 | 260.3 | 1.63× faster |
| floor divide | 1,024 elements | 4,873.6 | 2,986.4 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| float64 | scalar 3 | 131.0 | 80.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| less equal | 1,024 elements | 430.0 | 261.0 | 1.65× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 570.0 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| bincount | 3 elements | 269.5 | 163.0 | 1.65× faster |
| integer less | 1,024 elements, int64 | 413.4 | 250.0 | 1.65× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 405.0 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,160.0 | 1.66× faster |
| deg2rad | 3 elements | 213.1 | 128.5 | 1.66× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 414.3 | 249.7 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 415.8 | 250.3 | 1.66× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 740.0 | 1.66× faster |
| integer operator.less | 1,024 elements, int64 | 413.5 | 248.6 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 480.0 | 1.67× faster |
| indices | 32 × 32 | 2,480.5 | 1,484.5 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 414.6 | 248.0 | 1.67× faster |
| radians | 3 elements | 216.5 | 129.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 612.7 | 364.0 | 1.68× faster |
| fmin | 1,024 elements | 480.5 | 285.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.5 | 5,500.5 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,950.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 342.9 | 201.9 | 1.70× faster |
| fmax | 1,024 elements | 481.5 | 283.5 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| log1p | 1,024 elements | 5,025.5 | 2,935.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Array method: copy | 3 elements | 174.1 | 101.3 | 1.72× faster |
| trunc | 3 elements | 269.5 | 156.5 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 479.9 | 278.5 | 1.72× faster |
| bitwise xor | 1,024 elements | 492.3 | 285.1 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 481.6 | 277.8 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 365.0 | 210.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,050.5 | 5,200.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 2,454.0 | 1,406.7 | 1.74× faster |
| not equal | 1,024 elements | 445.5 | 254.7 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| bitwise or | 1,024 elements | 493.7 | 282.1 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 770.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 432.6 | 246.5 | 1.75× faster |
| fmin.different | 1,024 elements | 441.5 | 251.5 | 1.76× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 500.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 370.0 | 210.0 | 1.76× faster |
| remainder | 3 elements | 252.5 | 143.2 | 1.76× faster |
| isinf | 1,024 elements | 395.0 | 224.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.1 | 6,285.0 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| mod | 3 elements | 253.5 | 143.6 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,600.0 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 310.0 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Array method: flatten | 3 elements | 178.5 | 100.3 | 1.78× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| operator.xor | 1,024 elements | 527.1 | 296.1 | 1.78× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 410.0 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 649.0 | 363.9 | 1.78× faster |
| isnan | 1,024 elements | 396.0 | 222.0 | 1.78× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 390.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,400.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| integer subtract | 3 elements, int64 | 239.4 | 132.9 | 1.80× faster |
| divide | 1,024 elements | 459.6 | 254.4 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| true divide | 3 elements | 237.9 | 131.2 | 1.81× faster |
| Array method: copy | 1,024 elements | 348.6 | 192.2 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 1,080.0 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| trunc | 1,024 elements | 431.5 | 237.5 | 1.82× faster |
| divide | 3 elements | 239.5 | 131.8 | 1.82× faster |
| Output reuse: tan | 512 × 3, float64 | 6,170.0 | 3,395.1 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 437.4 | 240.1 | 1.82× faster |
| fabs | 3 elements | 254.5 | 139.5 | 1.82× faster |
| logical or | 1,024 elements | 782.9 | 429.1 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 365.0 | 200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.5 | 1.83× faster |
| bitwise and | 1,024 elements | 515.8 | 281.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,650.0 | 900.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| random.uniform | 1,024 elements | 4,812.0 | 2,612.5 | 1.84× faster |
| concatenate | 1,024 elements | 723.5 | 392.5 | 1.84× faster |
| Output reuse: invert | 8 × 3, int64 | 295.0 | 160.0 | 1.84× faster |
| integer negative | 1,024 elements, int64 | 355.7 | 192.9 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| fromiter | 3 elements | 453.5 | 245.5 | 1.85× faster |
| degrees | 3 elements | 215.0 | 116.3 | 1.85× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| fmax | 3 elements | 290.5 | 155.5 | 1.87× faster |
| logical and | 1,024 elements | 778.6 | 416.2 | 1.87× faster |
| fmin | 3 elements | 291.0 | 155.5 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.5 | 5,100.0 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| true divide | 1,024 elements | 482.9 | 257.2 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| integer add | 3 elements, int64 | 244.1 | 129.4 | 1.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.2 | 117.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 478.2 | 252.5 | 1.89× faster |
| sinh | 3 elements | 281.5 | 148.5 | 1.90× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,380.1 | 3,890.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,473.8 | 2,354.1 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,635.0 | 860.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,050.0 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,211.3 | 635.9 | 1.90× faster |
| isfinite | 1,024 elements | 384.0 | 201.5 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 435.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.5 | 1.91× faster |
| ndim | 1,024 elements | 163.5 | 85.5 | 1.91× faster |
| integer maximum | 1,024 elements, int64 | 462.1 | 241.4 | 1.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| signbit | 1,024 elements | 357.5 | 186.5 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| rint | 1,024 elements | 408.0 | 212.5 | 1.92× faster |
| Output reuse: equal | 512 × 3, float64 | 615.0 | 320.0 | 1.92× faster |
| arcsinh | 3 elements | 273.0 | 142.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 650.0 | 1.92× faster |
| ndim | 3 elements | 163.5 | 85.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| copy | 1,024 elements | 483.5 | 250.0 | 1.93× faster |
| Array method: astype | 3 elements | 221.1 | 114.3 | 1.93× faster |
| floor divide | 3 elements | 266.4 | 137.6 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| integer multiply | 3 elements, int64 | 244.6 | 125.9 | 1.94× faster |
| Arguments: take clip | 512 × 3, float64 | 1,965.0 | 1,010.0 | 1.95× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 185.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| arctan2 | 3 elements | 260.3 | 133.6 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,229.4 | 629.4 | 1.95× faster |
| Output reuse: greater | 512 × 3, float64 | 635.0 | 325.0 | 1.95× faster |
| operator.divmod | 3 elements | 565.6 | 289.4 | 1.95× faster |
| expm1 | 1,024 elements | 3,884.5 | 1,987.5 | 1.95× faster |
| integer divmod | 3 elements, int64 | 539.8 | 275.9 | 1.96× faster |
| empty like | 3 elements | 225.0 | 115.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| unique: return counts | 512 elements | 7,260.0 | 3,700.1 | 1.96× faster |
| frombuffer.writable | 3 elements | 189.5 | 96.5 | 1.96× faster |
| rad2deg | 3 elements | 229.1 | 116.5 | 1.97× faster |
| concatenate | 3 elements | 412.0 | 209.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| subtract | 1,024 elements | 456.0 | 231.5 | 1.97× faster |
| logical not | 1,024 elements | 705.1 | 357.8 | 1.97× faster |
| log1p | 3 elements | 259.5 | 131.5 | 1.97× faster |
| Output reuse: cos | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| integer true divide | 1,024 elements, int64 | 1,254.0 | 635.3 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| right shift | 3 elements | 244.0 | 123.4 | 1.98× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 505.0 | 1.98× faster |
| frombuffer.writable | 1,024 elements | 190.5 | 96.0 | 1.98× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 7,700.0 | 1.99× faster |
| Output reuse: fmin | 512 × 3, float64 | 865.0 | 435.0 | 1.99× faster |
| logical or | 3 elements | 254.0 | 127.3 | 2.00× faster |
| minimum | 1,024 elements | 435.7 | 217.9 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 120.0 | 2.00× faster |
| sign | 1,024 elements | 704.3 | 351.6 | 2.00× faster |
| logical xor | 3 elements | 256.0 | 127.8 | 2.00× faster |
| log10 | 3 elements | 262.5 | 131.0 | 2.00× faster |
| rint | 3 elements | 251.5 | 125.0 | 2.01× faster |
| add | 1,024 elements | 450.2 | 223.4 | 2.02× faster |
| maximum | 1,024 elements | 453.5 | 224.9 | 2.02× faster |
| arctan | 3 elements | 270.5 | 134.0 | 2.02× faster |
| Array method: max | 1,024 elements | 459.1 | 226.9 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,779.3 | 1,866.3 | 2.03× faster |
| Array method: min | 1,024 elements | 455.4 | 224.8 | 2.03× faster |
| arcsin | 3 elements | 264.5 | 130.5 | 2.03× faster |
| exp | 1,024 elements | 3,415.5 | 1,684.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| log | 3 elements | 257.0 | 126.5 | 2.03× faster |
| expm1 | 3 elements | 263.5 | 129.5 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| Output reuse: clip | 512 × 3, float64 | 1,920.0 | 940.0 | 2.04× faster |
| column stack | 1,024 elements | 1,717.5 | 840.5 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 460.0 | 2.04× faster |
| Array method: astype | 1,024 elements | 441.3 | 215.1 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| ceil | 1,024 elements | 370.4 | 180.4 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 335.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 238.9 | 115.4 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 275.0 | 2.07× faster |
| fmin.different | 3 elements | 254.0 | 122.5 | 2.07× faster |
| logical and | 3 elements | 258.0 | 124.4 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| integer power | 3 elements, int64 | 239.2 | 115.3 | 2.07× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| left shift | 1,024 elements | 509.1 | 244.7 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,310.0 | 1,110.0 | 2.08× faster |
| square | 1,024 elements | 417.5 | 200.5 | 2.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 383.4 | 183.9 | 2.08× faster |
| integer pow | 3 elements, int64 | 239.2 | 114.7 | 2.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 350.0 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.1 | 2,640.0 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,160.0 | 2,950.0 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 272.2 | 130.1 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,919.5 | 917.0 | 2.09× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,215.0 | 580.0 | 2.09× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| exp | 3 elements | 275.0 | 131.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: fabs | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| floor | 1,024 elements | 396.6 | 188.8 | 2.10× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 395.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| integer less | 3 elements, int64 | 241.5 | 114.4 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.add | 3 elements, int64 | 265.3 | 125.2 | 2.12× faster |
| left shift | 3 elements | 248.1 | 117.0 | 2.12× faster |
| hypot | 3 elements | 246.0 | 115.9 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| absolute | 1,024 elements | 375.0 | 176.3 | 2.13× faster |
| sin | 3 elements | 231.3 | 108.7 | 2.13× faster |
| isscalar | 3 elements | 536.0 | 251.5 | 2.13× faster |
| log2 | 3 elements | 268.0 | 125.5 | 2.14× faster |
| Output reuse: sin | 8 × 3, float64 | 385.0 | 180.0 | 2.14× faster |
| abs | 1,024 elements | 384.2 | 179.6 | 2.14× faster |
| integer maximum | 3 elements, int64 | 256.1 | 119.7 | 2.14× faster |
| bitwise xor | 3 elements | 241.8 | 112.9 | 2.14× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 420.0 | 2.14× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,030.0 | 480.0 | 2.15× faster |
| bitwise and | 3 elements | 258.0 | 120.2 | 2.15× faster |
| negative | 1,024 elements | 385.7 | 179.6 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 269.7 | 125.4 | 2.15× faster |
| isscalar | 1,024 elements | 534.5 | 248.5 | 2.15× faster |
| bitwise or | 3 elements | 246.7 | 114.6 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.5 | 188.0 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| cos | 3 elements | 217.6 | 100.6 | 2.16× faster |
| copy | 3 elements | 328.0 | 151.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 478.1 | 220.5 | 2.17× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 230.0 | 2.17× faster |
| empty like | 1,024 elements | 249.5 | 114.5 | 2.18× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 670.0 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,530.0 | 700.0 | 2.19× faster |
| tan | 3 elements | 218.6 | 99.9 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 241.4 | 110.0 | 2.19× faster |
| integer equal | 3 elements, int64 | 240.6 | 109.5 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.5 | 500.0 | 2.20× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 4,840.1 | 2.20× faster |
| integer absolute | 1,024 elements, int64 | 432.3 | 196.1 | 2.20× faster |
| arccos | 3 elements | 219.9 | 99.6 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.5 | 4,700.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 469.0 | 211.8 | 2.21× faster |
| greater equal | 3 elements | 250.0 | 112.8 | 2.22× faster |
| less equal | 3 elements | 261.8 | 118.1 | 2.22× faster |
| integer not equal | 3 elements, int64 | 243.2 | 109.7 | 2.22× faster |
| integer mod | 3 elements, int64 | 239.3 | 107.9 | 2.22× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.1 | 1,000.0 | 2.22× faster |
| integer remainder | 3 elements, int64 | 240.1 | 108.1 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| integer greater | 3 elements, int64 | 240.2 | 108.0 | 2.22× faster |
| signbit | 3 elements | 249.5 | 112.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| right shift | 1,024 elements | 580.1 | 260.0 | 2.23× faster |
| size | 3 elements | 200.0 | 89.5 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 242.8 | 108.4 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| isfinite | 3 elements | 261.5 | 116.5 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| arcsin | 1,024 elements | 4,127.5 | 1,837.5 | 2.25× faster |
| size | 1,024 elements | 200.0 | 89.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| minimum | 3 elements | 250.3 | 111.1 | 2.25× faster |
| greater | 3 elements | 263.4 | 116.9 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 5,900.5 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 463.4 | 205.4 | 2.26× faster |
| interp.periodic | 1,024 elements | 24,997.2 | 11,074.6 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer minimum | 3 elements, int64 | 259.2 | 114.5 | 2.26× faster |
| copysign | 1,024 elements | 740.5 | 327.0 | 2.26× faster |
| integer operator.not equal | 3 elements, int64 | 265.0 | 117.0 | 2.26× faster |
| equal | 3 elements | 250.2 | 110.4 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.5 | 1,300.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 4,400.0 | 2.27× faster |
| not equal | 3 elements | 249.9 | 109.9 | 2.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| bitwise not | 3 elements | 215.6 | 94.4 | 2.28× faster |
| integer positive | 3 elements, int64 | 226.6 | 99.2 | 2.28× faster |
| bitwise invert | 3 elements | 215.3 | 94.2 | 2.29× faster |
| integer operator.power | 3 elements, int64 | 263.6 | 115.3 | 2.29× faster |
| sign | 3 elements | 219.8 | 96.1 | 2.29× faster |
| atleast 1d | 1,024 elements | 208.5 | 91.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| integer negative | 3 elements, int64 | 214.6 | 93.6 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,400.5 | 2.30× faster |
| less | 3 elements | 262.9 | 114.5 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,400.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.5 | 1,000.0 | 2.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.8 | 117.1 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| atleast 1d | 3 elements | 210.0 | 91.0 | 2.31× faster |
| positive | 3 elements | 216.6 | 93.8 | 2.31× faster |
| operator.left shift | 3 elements | 283.3 | 122.6 | 2.31× faster |
| integer operator.subtract | 3 elements, int64 | 278.7 | 120.6 | 2.31× faster |
| square | 3 elements | 258.0 | 111.5 | 2.31× faster |
| maximum | 3 elements | 255.0 | 110.2 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| operator.floordiv | 3 elements | 265.7 | 114.5 | 2.32× faster |
| isnan | 3 elements | 265.0 | 114.0 | 2.32× faster |
| integer absolute | 3 elements, int64 | 214.8 | 92.4 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 283.1 | 121.7 | 2.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 605.0 | 260.0 | 2.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 550.0 | 2.33× faster |
| integer abs | 3 elements, int64 | 230.5 | 99.0 | 2.33× faster |
| isinf | 3 elements | 265.5 | 114.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.0 | 210.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,950.0 | 2.34× faster |
| vstack | 1,024 elements | 1,644.0 | 702.5 | 2.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.1 | 2,780.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,000.0 | 2.35× faster |
| invert | 3 elements | 229.3 | 97.5 | 2.35× faster |
| atleast 2d | 1,024 elements | 389.5 | 165.5 | 2.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.1 | 450.0 | 2.36× faster |
| sqrt | 3 elements | 211.3 | 89.4 | 2.36× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| atleast 2d | 3 elements | 392.5 | 166.0 | 2.36× faster |
| operator.xor | 3 elements | 269.8 | 113.9 | 2.37× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,845.0 | 1,200.0 | 2.37× faster |
| operator.left shift | 1,024 elements | 565.9 | 238.3 | 2.37× faster |
| operator.right shift | 3 elements | 277.4 | 116.8 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.1 | 2,850.0 | 2.38× faster |
| hypot | 1,024 elements | 4,371.8 | 1,835.2 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| arccos | 1,024 elements | 4,326.3 | 1,809.7 | 2.39× faster |
| logical not | 3 elements | 229.2 | 95.8 | 2.39× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| integer operator.less | 3 elements, int64 | 264.7 | 110.4 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.greater | 3 elements, int64 | 264.4 | 110.1 | 2.40× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,200.0 | 2.40× faster |
| integer operator.equal | 3 elements, int64 | 264.3 | 109.9 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,900.0 | 2.41× faster |
| operator.right shift | 1,024 elements | 602.0 | 250.3 | 2.41× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,605.0 | 4,820.0 | 2.41× faster |
| power | 1,024 elements | 6,832.2 | 2,834.4 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 265.7 | 110.2 | 2.41× faster |
| pow | 1,024 elements | 6,816.4 | 2,823.6 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: log | 512 × 3, float64 | 5,295.0 | 2,190.0 | 2.42× faster |
| result type | 1,024 elements | 166.2 | 68.7 | 2.42× faster |
| abs | 3 elements | 217.8 | 90.0 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 260.9 | 107.8 | 2.42× faster |
| reshape | 1,024 elements | 524.0 | 216.5 | 2.42× faster |
| integer operator.greater equal | 3 elements, int64 | 266.3 | 109.9 | 2.42× faster |
| copysign | 3 elements | 274.0 | 113.0 | 2.42× faster |
| integer abs | 1,024 elements, int64 | 474.1 | 195.5 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| operator.divmod | 1,024 elements | 1,992.7 | 820.5 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 218.1 | 89.8 | 2.43× faster |
| result type | 3 elements | 166.8 | 68.6 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,172.6 | 3,761.5 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.5 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.5 | 900.0 | 2.44× faster |
| floor | 3 elements | 216.2 | 88.4 | 2.45× faster |
| column stack | 3 elements | 1,182.5 | 483.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.5 | 4,000.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,400.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| vstack | 3 elements | 1,285.0 | 523.5 | 2.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,178.6 | 479.8 | 2.46× faster |
| divmod | 1,024 elements | 5,199.5 | 2,112.5 | 2.46× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.1 | 2,375.0 | 2.46× faster |
| Output reuse: vecdot | 8 × 3, float64 | 715.1 | 290.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.5 | 4,400.0 | 2.48× faster |
| integer operator.positive | 3 elements, int64 | 236.9 | 95.6 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.5 | 3,800.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| ceil | 3 elements | 216.1 | 86.8 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 454.6 | 182.5 | 2.49× faster |
| 2D vector absolute value | pre-existing rows | 223.0 | 89.2 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| absolute | 3 elements | 224.5 | 89.8 | 2.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,415.1 | 2,960.1 | 2.51× faster |
| diag | 32 elements | 992.5 | 396.0 | 2.51× faster |
| bitwise invert | 1,024 elements | 443.8 | 176.9 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,050.0 | 4,400.0 | 2.51× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,550.0 | 4,200.0 | 2.51× faster |
| invert | 1,024 elements | 442.4 | 175.5 | 2.52× faster |
| operator.floordiv | 1,024 elements | 1,273.8 | 505.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,400.0 | 2.52× faster |
| negative | 3 elements | 224.6 | 89.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 3,900.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.1 | 1,405.0 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 233.4 | 92.0 | 2.54× faster |
| power | 3 elements | 260.7 | 102.7 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Array method: max | 3 elements | 362.1 | 142.6 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 451.8 | 177.9 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 234.8 | 92.4 | 2.54× faster |
| arange | 3 elements | 272.6 | 107.2 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 1,889.8 | 742.2 | 2.55× faster |
| bitwise not | 1,024 elements | 448.8 | 176.1 | 2.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| integer operator.bitwise or | 3 elements, int64 | 287.6 | 112.6 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| around.decimals | 3 elements | 1,677.5 | 655.5 | 2.56× faster |
| 3D vector unary plus | pre-existing rows | 235.5 | 91.7 | 2.57× faster |
| pow | 3 elements | 262.5 | 102.2 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 472.4 | 183.9 | 2.57× faster |
| log2 | 1,024 elements | 3,648.5 | 1,420.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D vector negation | pre-existing rows | 236.4 | 91.9 | 2.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| round.decimals | 3 elements | 1,698.5 | 657.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 3D vector negation | pre-existing rows | 238.5 | 92.1 | 2.59× faster |
| unravel index | 1,024 elements | 1,844.5 | 712.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| unravel index | 3 elements | 554.5 | 213.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| frombuffer | 1,024 elements | 226.5 | 87.0 | 2.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,095.1 | 420.0 | 2.61× faster |
| log | 1,024 elements | 3,719.5 | 1,426.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,600.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| add | 3 elements | 244.3 | 93.3 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 6,965.1 | 2,660.0 | 2.62× faster |
| frombuffer | 3 elements | 228.0 | 87.0 | 2.62× faster |
| nonzero | 3 elements | 464.0 | 176.5 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,370.1 | 1,660.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,550.5 | 4,000.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 234.8 | 89.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,200.0 | 2.64× faster |
| round.decimals | 1,024 elements | 2,268.5 | 858.0 | 2.64× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,640.0 | 620.0 | 2.65× faster |
| around.decimals | 1,024 elements | 2,281.0 | 860.5 | 2.65× faster |
| array equiv | 1,024 elements | 1,356.5 | 511.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 750.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.5 | 4,200.0 | 2.67× faster |
| sinh | 1,024 elements | 6,784.0 | 2,539.0 | 2.67× faster |
| diag | 3 elements | 788.0 | 294.5 | 2.68× faster |
| integer operator.invert | 3 elements, int64 | 260.7 | 97.3 | 2.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,180.0 | 440.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,010.1 | 6,330.0 | 2.69× faster |
| sin out | 512 elements | 2,365.1 | 880.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| shape | 1,024 elements | 187.0 | 69.5 | 2.69× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 405.0 | 2.69× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,050.0 | 760.1 | 2.70× faster |
| Array method: min | 3 elements | 379.8 | 140.8 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| shape | 3 elements | 186.5 | 69.0 | 2.70× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.5 | 4,500.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.5 | 700.0 | 2.71× faster |
| Output reuse: greater equal | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 930.0 | 2.72× faster |
| subtract | 3 elements | 245.7 | 90.3 | 2.72× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,500.0 | 3,850.5 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Array method: prod | 3 elements | 475.5 | 174.0 | 2.73× faster |
| Array method: any | 3 elements | 761.0 | 278.0 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 405.0 | 2.74× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.0 | 580.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,800.0 | 4,300.0 | 2.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.5 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.5 | 1,000.0 | 2.75× faster |
| transpose | 16 × 64 | 330.5 | 120.0 | 2.75× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 285.0 | 2.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,295.0 | 470.0 | 2.76× faster |
| diagonal | 32 × 32 | 547.5 | 198.5 | 2.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 790.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| transpose | 1 × 3 | 333.5 | 120.5 | 2.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| arctan2 | 1,024 elements | 8,409.6 | 3,023.8 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.1 | 1,410.0 | 2.79× faster |
| diagonal | 1 × 3 | 552.0 | 198.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| reshape | 3 elements | 546.5 | 195.5 | 2.80× faster |
| multiply | 3 elements | 259.5 | 92.8 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 770.0 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,250.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| bool | scalar 3 | 201.0 | 71.5 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| array equal | 1,024 elements | 1,166.5 | 414.5 | 2.81× faster |
| full | 1,024 elements | 788.0 | 280.0 | 2.81× faster |
| outer | 1,024 elements | 6,414.0 | 2,278.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| ones | 1,024 elements | 794.5 | 281.7 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| bool | scalar 1,024 | 200.5 | 71.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,955.0 | 690.0 | 2.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 420.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 690.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 795.0 | 2.87× faster |
| eye | 32 × 32 | 1,054.0 | 367.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.1 | 3,570.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,800.0 | 4,100.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 4,100.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 4,200.0 | 2.88× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 490.0 | 170.0 | 2.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 170.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| array equiv | 3 elements | 1,085.0 | 374.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.5 | 4,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: sum | 512 × 3, float64 | 4,960.0 | 1,700.1 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 990.0 | 2.95× faster |
| eye | 2 × 2 | 800.0 | 271.0 | 2.95× faster |
| Arguments: interp period | 512 elements | 9,535.1 | 3,225.0 | 2.96× faster |
| 3D vector subtraction | pre-existing rows | 267.7 | 90.4 | 2.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 1,300.0 | 2.96× faster |
| Arguments: take clip | 8 × 3, float64 | 770.0 | 260.0 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,000.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,000.0 | 2.97× faster |
| flip | 1,024 elements | 355.0 | 119.0 | 2.98× faster |
| flip | 3 elements | 358.0 | 120.0 | 2.98× faster |
| normalize | 1,024 elements | 1,849.4 | 619.8 | 2.98× faster |
| 3D vector addition | pre-existing rows | 268.4 | 89.7 | 2.99× faster |
| 2D vector addition | pre-existing rows | 267.3 | 89.3 | 2.99× faster |
| 2D vector subtraction | pre-existing rows | 269.4 | 90.0 | 2.99× faster |
| all | 1,024 elements | 1,388.7 | 463.2 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,710.0 | 570.0 | 3.00× faster |
| nanmax | 1,024 elements, finite/NaN | 1,907.0 | 633.5 | 3.01× faster |
| divmod | 3 elements | 538.4 | 178.5 | 3.02× faster |
| full like | 1,024 elements | 925.0 | 306.5 | 3.02× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 319.0 | 105.5 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 2,050.0 | 3.02× faster |
| Output reuse: std | 512 × 3, float64 | 14,735.1 | 4,870.1 | 3.03× faster |
| count nonzero | 3 elements | 228.5 | 75.5 | 3.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 165.0 | 3.03× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 330.0 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.5 | 1,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| logical xor | 1,024 elements | 873.6 | 286.3 | 3.05× faster |
| take | 1,024 elements | 1,361.0 | 445.0 | 3.06× faster |
| sort | 3 elements, non-monotonic | 604.0 | 196.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.5 | 4,900.0 | 3.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 730.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.5 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.5 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| frombuffer.offset | 3 elements | 419.0 | 134.5 | 3.12× faster |
| integer power | 1,024 elements, int64 | 1,486.2 | 476.8 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,700.5 | 4,700.0 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 421.0 | 134.5 | 3.13× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.9 | 88.7 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,760.1 | 4,690.0 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,800.0 | 4,700.0 | 3.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 388.2 | 123.1 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 450.0 | 3.16× faster |
| integer pow | 1,024 elements, int64 | 1,473.9 | 466.7 | 3.16× faster |
| Arguments: take wrap | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| Arguments: std correction | 512 × 3, float64 | 14,870.1 | 4,705.0 | 3.16× faster |
| Array method: sum | 1,024 elements | 533.7 | 168.7 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.5 | 600.0 | 3.17× faster |
| fliplr | 1,024 elements | 282.0 | 89.0 | 3.17× faster |
| squeeze | 1 × 3 | 244.0 | 77.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,000.0 | 3.17× faster |
| random.randint | 1,024 elements | 9,238.1 | 2,906.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.5 | 4,750.0 | 3.18× faster |
| fliplr | 3 elements | 283.5 | 89.0 | 3.19× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 185.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,700.5 | 3.19× faster |
| stack | 1,024 elements | 1,915.9 | 600.2 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.5 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,800.0 | 1,500.0 | 3.20× faster |
| Array protocol: repr | 1,024 int64 elements | 17,496.1 | 5,455.1 | 3.21× faster |
| trace | 32 × 32 | 862.5 | 268.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| arange | 1,024 elements | 629.9 | 195.4 | 3.22× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,295.0 | 400.0 | 3.24× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.6 | 85.9 | 3.24× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.1 | 2,340.0 | 3.24× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,392.7 | 429.2 | 3.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.0 | 570.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 640.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,150.0 | 660.0 | 3.26× faster |
| integer operator.power | 1,024 elements, int64 | 1,524.7 | 467.5 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 4,500.0 | 3.27× faster |
| Array protocol: iter | 3 int64 elements | 449.2 | 137.4 | 3.27× faster |
| positive | 1,024 elements | 608.3 | 186.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| isneginf | 1,024 elements | 1,151.0 | 351.5 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,500.0 | 3.29× faster |
| count nonzero | 1,024 elements | 517.5 | 157.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| trace | 1 × 3 | 853.0 | 257.5 | 3.31× faster |
| array equal | 3 elements | 914.0 | 275.5 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,640.1 | 4,700.1 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| argmax | 1,024 elements | 1,088.5 | 326.5 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,350.5 | 1,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| intp | scalar 3 | 239.5 | 71.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,530.1 | 1,045.0 | 3.38× faster |
| diff | 1,024 elements | 1,688.5 | 499.5 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| intp | scalar 1,024 | 239.0 | 70.5 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| ix  | 1,024 elements | 1,655.8 | 486.9 | 3.40× faster |
| matmul | 3 elements | 454.0 | 133.5 | 3.40× faster |
| flatnonzero | 3 elements | 832.0 | 244.5 | 3.40× faster |
| random.rand | 3 elements | 442.5 | 130.0 | 3.40× faster |
| integer remainder | 1,024 elements, int64 | 1,616.4 | 473.5 | 3.41× faster |
| int64 | scalar 3 | 239.0 | 70.0 | 3.41× faster |
| Array method: sum | 3 elements | 357.5 | 104.7 | 3.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| integer mod | 1,024 elements, int64 | 1,611.5 | 470.5 | 3.43× faster |
| moveaxis | 1 × 3 | 2,140.0 | 624.5 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 620.0 | 3.44× faster |
| int64 | scalar 1,024 | 239.0 | 69.5 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,550.0 | 1,900.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,704.0 | 494.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D vector addition | indexed row, tuple as right operand | 505.3 | 146.4 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| broadcast arrays | 1,024 elements | 953.0 | 275.5 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,895.1 | 1,700.1 | 3.47× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.6 | 148.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,250.0 | 1,800.0 | 3.47× faster |
| broadcast arrays | 3 elements | 957.0 | 275.5 | 3.47× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,000.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.5 | 2,000.0 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,060.0 | 590.0 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,450.0 | 2,130.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| Output reuse: round | 512 × 3, float64 | 980.0 | 280.0 | 3.50× faster |
| moveaxis | 16 × 64 | 2,190.5 | 625.0 | 3.50× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,280.0 | 650.0 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.0 | 145.6 | 3.51× faster |
| diff | 3 elements | 1,403.0 | 398.0 | 3.53× faster |
| remainder | 1,024 elements | 4,939.4 | 1,399.7 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 430.0 | 3.53× faster |
| cumprod | 1,024 elements | 4,658.6 | 1,316.7 | 3.54× faster |
| log10 | 1,024 elements | 5,279.5 | 1,492.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| stack | 3 elements | 1,415.1 | 399.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.5 | 1,000.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.0 | 1,700.0 | 3.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,646.3 | 462.1 | 3.56× faster |
| mod | 1,024 elements | 4,877.5 | 1,368.9 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 513.4 | 143.4 | 3.58× faster |
| rollaxis | 1 × 3 | 551.5 | 154.0 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.0 | 148.6 | 3.59× faster |
| identity | 32 × 32 | 1,434.5 | 399.5 | 3.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 570.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,080.0 | 300.0 | 3.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 530.0 | 3.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 270.0 | 3.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 550.5 | 3.63× faster |
| ix  | 3 elements | 1,666.1 | 457.3 | 3.64× faster |
| meshgrid | two 32-element vectors | 8,039.1 | 2,204.5 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 539.4 | 147.8 | 3.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,935.0 | 530.0 | 3.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 350.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.5 | 143.9 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.7 | 137.5 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.7 | 145.5 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.4 | 146.1 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 530.8 | 144.1 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.2 | 137.9 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,150.0 | 580.0 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 280.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,820.0 | 490.0 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 521.4 | 140.3 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,125.0 | 570.0 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.8 | 136.7 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.5 | 800.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.1 | 138.7 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Array method: any | 1,024 elements | 979.0 | 259.0 | 3.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 240.0 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.0 | 109.3 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 450.0 | 3.80× faster |
| linspace: retstep=True | 512 samples | 3,235.0 | 850.0 | 3.81× faster |
| 3D vector addition | indexed row, tuple as left operand | 527.0 | 138.3 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| ones like | 1,024 elements | 1,085.0 | 283.5 | 3.83× faster |
| linalg.norm | 1,024 elements | 1,206.7 | 315.2 | 3.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,730.1 | 1,235.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| hstack | 1,024 elements | 1,391.0 | 362.0 | 3.84× faster |
| linspace: dtype=int64 | 512 samples | 4,190.1 | 1,090.0 | 3.84× faster |
| linspace: dtype=bool | 512 samples | 3,810.0 | 990.0 | 3.85× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| take | 3 elements | 698.0 | 180.5 | 3.87× faster |
| Arguments: searchsorted right | 8 elements | 735.1 | 190.0 | 3.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 550.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector addition | existing row, tuple as left operand | 431.6 | 111.3 | 3.88× faster |
| where | 1,024 elements | 1,058.1 | 272.5 | 3.88× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,865.1 | 1,510.1 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.1 | 2,300.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| matmul | 1,024 elements | 885.0 | 225.3 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| integer divide | 3 elements, int64 | 513.9 | 130.3 | 3.94× faster |
| where | 3 elements | 496.9 | 125.9 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 422.3 | 106.8 | 3.95× faster |
| squared distance | 1,024 elements | 1,270.5 | 321.3 | 3.95× faster |
| integer operator.matmul | 3 elements, int64 | 499.9 | 126.4 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 230.0 | 3.96× faster |
| identity | 2 × 2 | 1,166.0 | 294.5 | 3.96× faster |
| integer true divide | 3 elements, int64 | 544.9 | 137.2 | 3.97× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 390.0 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,970.1 | 1,750.0 | 3.98× faster |
| rollaxis | 16 × 64 | 527.0 | 132.0 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 850.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| ravel multi index | 3 elements | 692.5 | 173.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.4 | 106.4 | 4.01× faster |
| 2D vector addition | existing row, tuple as right operand | 435.0 | 108.4 | 4.01× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.2 | 108.9 | 4.02× faster |
| 3D vector addition | existing row, tuple as left operand | 448.2 | 111.1 | 4.03× faster |
| deg2rad | 1,024 elements | 1,176.9 | 290.7 | 4.05× faster |
| vecdot | 3 elements | 445.5 | 110.0 | 4.05× faster |
| radians | 1,024 elements | 1,191.4 | 294.0 | 4.05× faster |
| broadcast shapes | 1,024 elements | 950.5 | 234.5 | 4.05× faster |
| Output reuse: var | 512 × 3, float64 | 14,235.1 | 3,500.0 | 4.07× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 430.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.1 | 105.3 | 4.08× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,030.0 | 1,230.0 | 4.09× faster |
| expand dims | 3 elements | 1,188.0 | 290.5 | 4.09× faster |
| Output reuse: radians | 512 × 3, float64 | 1,765.0 | 430.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,725.2 | 6,980.1 | 4.12× faster |
| isposinf | 1,024 elements | 1,461.5 | 355.0 | 4.12× faster |
| degrees | 1,024 elements | 1,177.3 | 285.6 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,120.1 | 1,240.0 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 438.6 | 106.2 | 4.13× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,080.0 | 1,230.0 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 438.0 | 106.0 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 449.7 | 108.8 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 220.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,550.5 | 1,100.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,800.0 | 1,400.0 | 4.14× faster |
| broadcast shapes | 3 elements | 971.5 | 234.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| rad2deg | 1,024 elements | 1,189.4 | 285.4 | 4.17× faster |
| expand dims | 1,024 elements | 1,207.0 | 289.5 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.5 | 2,850.5 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| 3D vector addition | existing row, tuple as right operand | 448.3 | 107.2 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.1 | 107.0 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 200.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| fromiter | 1,024 elements | 15,009.6 | 3,566.0 | 4.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 330.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,320.2 | 6,940.1 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 456.5 | 108.0 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,650.0 | 1,100.0 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.1 | 2,000.0 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.4 | 112.2 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.5 | 1,200.0 | 4.25× faster |
| broadcast to | 1,024 elements | 1,654.5 | 389.0 | 4.25× faster |
| Arguments: var correction | 512 × 3, float64 | 14,300.1 | 3,360.0 | 4.26× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.1 | 570.0 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| unique: return index | 512 elements | 8,540.1 | 1,990.0 | 4.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,275.1 | 3,325.0 | 4.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,150.0 | 500.0 | 4.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| integer operator.true divide | 3 elements, int64 | 538.3 | 124.6 | 4.32× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,685.0 | 390.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,750.0 | 400.0 | 4.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,500.5 | 800.0 | 4.38× faster |
| repeat | 1,024 elements | 1,991.5 | 453.5 | 4.39× faster |
| Array method: all | 3 elements | 643.8 | 146.6 | 4.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 280.0 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,466.5 | 1,014.5 | 4.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.1 | 990.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,155.2 | 5,935.0 | 4.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 850.0 | 4.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array protocol: iter | 1,024 int64 elements | 22,086.2 | 4,978.6 | 4.44× faster |
| round | 1,024 elements | 842.6 | 189.6 | 4.44× faster |
| array split | 1,024 elements | 4,570.5 | 1,026.5 | 4.45× faster |
| broadcast to | 3 elements | 1,718.5 | 385.5 | 4.46× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,150.1 | 3,390.0 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.0 | 106.6 | 4.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,550.5 | 2,800.0 | 4.48× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| ptp | 1,024 elements | 1,700.5 | 377.5 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.1 | 950.0 | 4.52× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,855.0 | 630.0 | 4.53× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,995.0 | 880.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| meshgrid | two 3-element vectors | 7,410.6 | 1,626.0 | 4.56× faster |
| full like | 3 elements | 657.5 | 144.0 | 4.57× faster |
| clip | 1,024 elements | 1,632.5 | 357.5 | 4.57× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,866.2 | 5,003.5 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,505.2 | 6,205.0 | 4.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,820.0 | 830.0 | 4.60× faster |
| Output reuse: stack | 512 × 3, float64 | 4,790.1 | 1,040.0 | 4.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: take | 512 × 3, float64 | 2,035.0 | 440.0 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,505.0 | 540.0 | 4.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| split | 1,024 elements | 5,110.0 | 1,099.5 | 4.65× faster |
| around | 1,024 elements | 963.5 | 207.0 | 4.65× faster |
| linspace: endpoint=False | 512 samples | 2,890.1 | 620.0 | 4.66× faster |
| argwhere | 1,024 elements | 3,448.1 | 739.7 | 4.66× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 180.0 | 4.72× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 180.0 | 4.72× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 400.0 | 4.73× faster |
| array split | 3 elements | 3,990.0 | 844.0 | 4.73× faster |
| 2D vector cross product | pre-existing rows | 345.8 | 73.0 | 4.74× faster |
| full | 3 elements | 538.0 | 113.5 | 4.74× faster |
| interp.unordered | 3 elements | 577.5 | 121.5 | 4.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,955.1 | 410.0 | 4.77× faster |
| dot | 3 elements | 353.9 | 74.0 | 4.78× faster |
| split | 3 elements | 4,516.5 | 940.5 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 2,300.0 | 4.80× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 210.1 | 4.81× faster |
| interp | 1,024 elements | 3,337.0 | 694.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.5 | 800.0 | 4.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,220.0 | 870.1 | 4.85× faster |
| operator.matmul | 3 elements | 478.0 | 98.5 | 4.85× faster |
| distance | 1,024 elements | 1,715.1 | 352.5 | 4.87× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,200.0 | 2,300.0 | 4.87× faster |
| array | 1,024 elements | 18,545.1 | 3,807.9 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| vecdot | 1,024 elements | 888.0 | 182.0 | 4.88× faster |
| interp | 3 elements | 579.5 | 118.5 | 4.89× faster |
| repeat | 3 elements | 678.5 | 138.5 | 4.90× faster |
| prod | 1,024 elements | 2,250.5 | 459.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,085.1 | 220.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| 3D vector dot product | pre-existing rows | 367.6 | 73.8 | 4.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| 2D vector dot product | pre-existing rows | 365.3 | 73.0 | 5.00× faster |
| dot | 1,024 elements | 789.3 | 157.2 | 5.02× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,560.0 | 310.0 | 5.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| squared length | 1,024 elements | 822.5 | 161.9 | 5.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,910.1 | 965.0 | 5.09× faster |
| operator.matmul | 1,024 elements | 911.5 | 179.0 | 5.09× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,250.5 | 1,800.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,585.1 | 500.0 | 5.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,815.1 | 930.0 | 5.18× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,725.0 | 910.0 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.5 | 500.0 | 5.20× faster |
| nonzero | 1,024 elements | 2,425.0 | 466.0 | 5.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 440.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 1,647.0 | 315.5 | 5.22× faster |
| inner | 1,024 elements | 930.0 | 178.0 | 5.22× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,940.0 | 370.0 | 5.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 360.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.1 | 1,710.0 | 5.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 500.0 | 5.30× faster |
| determinant | 32 × 32 | 6,344.4 | 1,196.6 | 5.30× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,500.1 | 470.0 | 5.32× faster |
| 3D vector squared length | pre-existing rows | 389.7 | 73.2 | 5.32× faster |
| linalg.det | 32 × 32 | 6,293.4 | 1,180.3 | 5.33× faster |
| inner | 3 elements | 489.0 | 91.5 | 5.34× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 160.0 | 5.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,510.0 | 280.0 | 5.39× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 200.0 | 5.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 975.0 | 180.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| bincount | 1,024 elements | 1,683.0 | 309.0 | 5.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,840.1 | 1,255.0 | 5.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D vector squared length | pre-existing rows | 382.1 | 68.8 | 5.55× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| amin | 1,024 elements | 1,044.3 | 187.1 | 5.58× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.1 | 580.0 | 5.60× faster |
| squared length | 3 elements | 389.6 | 69.2 | 5.63× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,535.0 | 450.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 470.0 | 5.70× faster |
| flatnonzero | 1,024 elements | 2,836.0 | 496.5 | 5.71× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,865.0 | 325.0 | 5.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 2,000.0 | 5.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,105.0 | 540.0 | 5.75× faster |
| argmin | 1,024 elements | 1,097.5 | 190.5 | 5.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,145.0 | 1,760.0 | 5.76× faster |
| Array protocol: contains | 1,024 int64 elements | 1,179.4 | 204.0 | 5.78× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,800.0 | 650.0 | 5.85× faster |
| ravel multi index | 1,024 elements | 3,766.0 | 643.5 | 5.85× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.1 | 190.0 | 5.90× faster |
| Array method: mean | 3 elements | 1,504.0 | 255.0 | 5.90× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 2,000.0 | 5.90× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,890.1 | 320.0 | 5.91× faster |
| Arguments: unique options | 512 elements | 16,495.1 | 2,780.0 | 5.93× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.5 | 1,900.0 | 5.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 1,600.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 210.0 | 6.00× faster |
| isclose | 1,024 elements | 10,579.1 | 1,762.5 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,125.1 | 2,850.0 | 6.01× faster |
| ones | 3 elements | 544.5 | 90.6 | 6.01× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.1 | 1,410.1 | 6.01× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| diagflat | 32 elements | 2,882.0 | 474.5 | 6.07× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,285.0 | 210.0 | 6.12× faster |
| hstack | 3 elements | 920.0 | 150.2 | 6.13× faster |
| amax | 1,024 elements | 1,148.2 | 187.1 | 6.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,815.1 | 1,750.1 | 6.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.0 | 830.0 | 6.23× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,930.1 | 1,110.0 | 6.24× faster |
| Output reuse: all | 8 × 3, float64 | 1,315.0 | 210.0 | 6.26× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 450.0 | 6.29× faster |
| Output reuse: amin | 8 × 3, float64 | 1,395.0 | 220.0 | 6.34× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,750.5 | 6.34× faster |
| zeros like | 1,024 elements | 923.2 | 145.5 | 6.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,875.1 | 1,710.0 | 6.36× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 210.0 | 6.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,345.1 | 210.0 | 6.41× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| around | 3 elements | 792.5 | 123.0 | 6.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,360.0 | 210.0 | 6.48× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,725.0 | 420.0 | 6.49× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,040.0 | 160.0 | 6.50× faster |
| argmin | 3 elements | 823.5 | 126.5 | 6.51× faster |
| sum | 1,024 elements | 1,122.8 | 171.6 | 6.54× faster |
| argmax | 3 elements | 817.0 | 124.5 | 6.56× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 440.0 | 6.57× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,695.0 | 410.0 | 6.57× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,300.0 | 1,110.0 | 6.58× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,405.1 | 2,340.0 | 6.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.1 | 160.0 | 6.63× faster |
| random.uniform | 3 elements | 1,236.0 | 186.5 | 6.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| outer | 3 elements | 1,121.0 | 168.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 1,000.0 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| searchsorted | 3 elements | 662.5 | 96.5 | 6.87× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.1 | 260.0 | 6.88× faster |
| linspace | 1,024 elements | 3,279.4 | 475.7 | 6.89× faster |
| argsort | 3 elements, non-monotonic | 931.5 | 135.0 | 6.90× faster |
| tile | 1,024 elements | 2,307.5 | 331.0 | 6.97× faster |
| ones like | 3 elements | 825.5 | 118.0 | 7.00× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 1,700.0 | 7.00× faster |
| unique: return index | 8 elements | 2,800.0 | 400.0 | 7.00× faster |
| round | 3 elements | 663.8 | 94.4 | 7.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,900.1 | 1,110.0 | 7.12× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,700.0 | 7.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 950.0 | 7.16× faster |
| allclose | 1,024 elements | 11,860.1 | 1,656.0 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,375.0 | 190.0 | 7.24× faster |
| linspace: dtype=int64 | 8 samples | 3,500.0 | 480.0 | 7.29× faster |
| linspace: dtype=float64 | 8 samples | 3,075.0 | 420.0 | 7.32× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 240.0 | 7.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| any | 3 elements | 1,248.0 | 168.0 | 7.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,650.2 | 3,450.0 | 7.43× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,680.2 | 3,430.0 | 7.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| isneginf | 3 elements | 887.0 | 118.0 | 7.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,600.0 | 7.59× faster |
| linspace: retstep=True | 8 samples | 2,810.0 | 370.0 | 7.59× faster |
| ptp | 3 elements | 1,531.5 | 200.5 | 7.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,390.2 | 3,415.1 | 7.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 230.0 | 7.74× faster |
| diagflat | 3 elements | 2,872.0 | 371.0 | 7.74× faster |
| linspace: endpoint=False | 8 samples | 2,485.0 | 320.0 | 7.77× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,435.2 | 3,390.1 | 7.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,030.2 | 3,460.1 | 7.81× faster |
| interp.unordered | 1,024 elements | 41,395.8 | 5,275.5 | 7.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,870.2 | 3,645.1 | 7.92× faster |
| nansum | 1,024 elements, finite/NaN | 4,504.0 | 568.0 | 7.93× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,465.2 | 3,440.1 | 7.98× faster |
| zeros like | 3 elements | 707.0 | 88.4 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 5,760.1 | 715.0 | 8.06× faster |
| prod | 3 elements | 1,021.0 | 126.5 | 8.07× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,600.2 | 3,410.0 | 8.09× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,320.0 | 410.0 | 8.10× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 170.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.5 | 800.0 | 8.13× faster |
| cumsum | 3 elements | 1,109.0 | 135.0 | 8.21× faster |
| 2D vector squared distance | pre-existing rows | 600.1 | 73.0 | 8.22× faster |
| std | 1,024 elements | 6,212.5 | 745.5 | 8.33× faster |
| 3D vector squared distance | pre-existing rows | 606.6 | 72.7 | 8.34× faster |
| any | 1,024 elements | 1,420.5 | 169.5 | 8.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 700.0 | 8.43× faster |
| squared distance | 3 elements | 613.7 | 72.6 | 8.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,020.1 | 1,645.0 | 8.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.5 | 750.0 | 8.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 700.0 | 8.57× faster |
| indices | 2 × 2 | 1,802.0 | 209.5 | 8.60× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,515.1 | 1,100.0 | 8.65× faster |
| mean | 1,024 elements | 1,933.0 | 223.0 | 8.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| amin | 3 elements | 919.3 | 104.5 | 8.80× faster |
| linspace: dtype=bool | 8 samples | 3,910.0 | 440.0 | 8.89× faster |
| interp.periodic | 3 elements | 5,898.0 | 662.5 | 8.90× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,405.0 | 270.0 | 8.91× faster |
| amax | 3 elements | 969.5 | 108.6 | 8.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,250.5 | 700.0 | 8.93× faster |
| cumprod | 3 elements | 976.4 | 109.0 | 8.96× faster |
| isposinf | 3 elements | 1,079.5 | 120.5 | 8.96× faster |
| sum | 3 elements | 979.1 | 109.2 | 8.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,435.0 | 270.0 | 9.02× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,900.0 | 210.0 | 9.05× faster |
| var | 1,024 elements | 5,817.0 | 641.0 | 9.07× faster |
| cross | 1,024 × 3 | 17,125.6 | 1,879.8 | 9.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 210.0 | 9.29× faster |
| 2D vector length (norm) | pre-existing rows | 752.5 | 80.3 | 9.37× faster |
| roll | 1,024 elements | 4,695.5 | 496.0 | 9.47× faster |
| clip | 3 elements | 1,325.5 | 139.5 | 9.50× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 510.0 | 9.57× faster |
| fabs | 1,024 elements | 2,142.0 | 223.0 | 9.61× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,730.0 | 180.0 | 9.61× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,930.0 | 200.0 | 9.65× faster |
| linalg.norm | 3 elements | 777.0 | 79.7 | 9.75× faster |
| 3D vector length (norm) | pre-existing rows | 782.5 | 80.1 | 9.77× faster |
| sin | 1,024 elements | 3,979.8 | 402.7 | 9.88× faster |
| 3D vector distance | pre-existing rows | 1,031.4 | 102.6 | 10.05× faster |
| distance | 3 elements | 1,039.7 | 103.0 | 10.09× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 230.0 | 10.17× faster |
| all | 3 elements | 1,151.1 | 111.4 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| tan | 1,024 elements | 4,444.2 | 428.1 | 10.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 200.0 | 10.45× faster |
| 2D vector distance | pre-existing rows | 1,083.1 | 102.7 | 10.55× faster |
| cos | 1,024 elements | 4,193.8 | 394.4 | 10.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,848.6 | 1,823.5 | 10.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| nansum | 3 elements, finite/NaN | 2,487.0 | 225.5 | 11.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,850.1 | 800.0 | 11.06× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| mean | 3 elements | 1,796.0 | 158.0 | 11.37× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,850.1 | 1,655.0 | 11.39× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 280.0 | 11.57× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,885.1 | 1,090.0 | 11.82× faster |
| Output reuse: all | 512 × 3, float64 | 5,830.1 | 470.1 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.1 | 420.0 | 12.48× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 220.0 | 12.50× faster |
| random.randint | 3 elements | 2,840.5 | 227.0 | 12.51× faster |
| normalize | 3 elements | 1,202.7 | 93.8 | 12.82× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 430.0 | 12.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,590.2 | 2,260.0 | 13.09× faster |
| determinant | 3 × 3 | 1,512.0 | 115.2 | 13.12× faster |
| linspace | 3 elements | 2,440.4 | 185.7 | 13.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,695.1 | 2,080.0 | 13.31× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,430.2 | 2,245.1 | 13.55× faster |
| 3D vector normalization | pre-existing rows | 1,229.8 | 89.8 | 13.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,035.2 | 2,120.0 | 13.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,365.2 | 2,055.0 | 13.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,490.2 | 2,060.0 | 13.83× faster |
| 2D vector normalization | pre-existing rows | 1,240.0 | 89.6 | 13.84× faster |
| mean method: out | 512 × 4 × 3, float64 | 30,620.2 | 2,200.0 | 13.92× faster |
| Arguments: unique equal nan | 8 elements | 5,015.0 | 360.0 | 13.93× faster |
| linalg.det | 3 × 3 | 1,605.0 | 114.2 | 14.05× faster |
| roll | 3 elements | 4,445.0 | 315.5 | 14.09× faster |
| argwhere | 3 elements | 1,521.5 | 107.4 | 14.17× faster |
| unique: return counts | 8 elements | 5,130.0 | 360.1 | 14.25× faster |
| tile | 3 elements | 2,021.0 | 141.0 | 14.33× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,015.2 | 2,090.1 | 14.84× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 360.0 | 14.94× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,270.1 | 550.0 | 15.04× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.1 | 370.0 | 15.41× faster |
| Array protocol: contains | 3 int64 elements | 1,007.5 | 64.6 | 15.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,045.1 | 510.0 | 15.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,005.1 | 570.0 | 15.80× faster |
| nanmax | 3 elements, finite/NaN | 1,778.0 | 112.5 | 15.80× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.1 | 355.0 | 15.94× faster |
| nanmin | 3 elements, finite/NaN | 1,804.0 | 112.0 | 16.11× faster |
| Arguments: unique options | 8 elements | 8,845.1 | 540.0 | 16.38× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,435.2 | 1,660.1 | 16.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 340.0 | 16.53× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,375.2 | 1,590.0 | 17.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,350.0 | 310.0 | 17.26× faster |
| Arguments: std correction | 8 × 3, float64 | 5,950.1 | 340.0 | 17.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,285.2 | 1,550.0 | 17.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,275.2 | 1,555.0 | 18.18× faster |
| unique | 1,024 elements | 8,215.3 | 444.5 | 18.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,180.1 | 800.0 | 20.23× faster |
| unique | 3 elements | 4,800.0 | 200.9 | 23.89× faster |
| unique: axis=0, return counts | 512 × 2 | 133,330.9 | 4,500.1 | 29.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,450.1 | 610.0 | 31.89× faster |
| isclose | 3 elements | 8,722.1 | 268.5 | 32.48× faster |
| std | 3 elements | 5,432.5 | 163.0 | 33.33× faster |
| unique: axis=0, return index | 8 × 2 | 15,990.2 | 470.0 | 34.02× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,591.1 | 4,555.1 | 34.16× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,280.2 | 660.0 | 35.27× faster |
| unique: axis=0, return index | 512 × 2 | 139,126.0 | 3,830.0 | 36.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,921.3 | 4,990.1 | 37.46× faster |
| unique: axis=0, return counts | 8 × 2 | 18,110.1 | 480.0 | 37.73× faster |
| var | 3 elements | 5,063.0 | 116.5 | 43.46× faster |
| allclose | 3 elements | 9,947.1 | 152.5 | 65.23× faster |
| Array protocol: repr | 3 int64 elements | 12,884.1 | 107.9 | 119.41× faster |
| cross | 3 elements | 11,780.6 | 96.3 | 122.33× faster |
| 3D vector cross product | pre-existing rows | 11,560.1 | 91.2 | 126.76× faster |
| coplanar | 4 points | 13,876.1 | 51.0 | 272.08× faster |
| coplanar | 1,024 points | 779,501.3 | 983.0 | 792.98× faster |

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
