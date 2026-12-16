# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:56 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.31× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 70.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 69.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 68.5 | 70.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.0 | 70.5 | 1.02× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.7 | 53.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 54.3 | 53.6 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,101.1 | 15,808.1 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,056.6 | 73,523.1 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,464.2 | 84,468.7 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Array method: tolist | 3 elements | 128.7 | 123.9 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 216.5 | 208.2 | 1.04× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 97.0 | 89.1 | 1.09× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,996.5 | 53,479.4 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,581.1 | 64,840.0 | 1.10× faster |
| Array method: transpose | 3 elements | 186.0 | 165.5 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,224.1 | 1,066.6 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,411.7 | 1,220.7 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.5 | 198.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 188.0 | 160.5 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 273.0 | 230.3 | 1.19× faster |
| Array method: reshape | 1,024 elements | 168.7 | 141.3 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.5 | 125.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 210.8 | 164.2 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 114.1 | 86.9 | 1.31× faster |
| Array method: ravel | 3 elements | 119.3 | 90.6 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 168.6 | 123.0 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,340.1 | 9,730.1 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.5 | 400.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.1 | 9,405.1 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,065.1 | 9,310.1 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,700.0 | 1.41× faster |
| indices | 32 × 32 | 2,371.5 | 1,675.0 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 3 elements | 500.0 | 350.0 | 1.43× faster |
| sqrt | 1,024 elements | 606.2 | 422.3 | 1.44× faster |
| empty | 1,024 elements | 147.7 | 102.8 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.5 | 900.0 | 1.45× faster |
| random.seed | seed value | 1,454.5 | 1,002.0 | 1.45× faster |
| nvarray | 3 elements | 127.8 | 87.4 | 1.46× faster |
| iterable | 1,024 elements | 112.0 | 75.5 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,700.0 | 1,819.7 | 1.48× faster |
| iterable | 3 elements | 112.0 | 75.0 | 1.49× faster |
| integer less | 1,024 elements, int64 | 393.8 | 262.6 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| zeros | 3 elements | 132.5 | 88.1 | 1.50× faster |
| empty | 3 elements | 123.6 | 81.9 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| multiply | 1,024 elements | 430.8 | 283.3 | 1.52× faster |
| float64 | scalar 1,024 | 124.5 | 81.5 | 1.53× faster |
| arctan | 1,024 elements | 3,437.0 | 2,232.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 635.0 | 410.0 | 1.55× faster |
| random.rand | 1,024 elements | 4,063.0 | 2,613.5 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| greater | 1,024 elements | 410.9 | 263.5 | 1.56× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,955.1 | 3,160.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 350.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.1 | 3,680.0 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 399.4 | 252.7 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.1 | 3,690.1 | 1.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| Output reuse: isinf | 512 × 3, float64 | 445.0 | 280.0 | 1.59× faster |
| fmin | 1,024 elements | 447.5 | 281.5 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 397.5 | 249.9 | 1.59× faster |
| nvarray | 1,024 elements | 216.6 | 135.6 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,482.4 | 1,551.4 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 402.8 | 251.7 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.5 | 500.0 | 1.60× faster |
| isinf | 1,024 elements | 363.0 | 226.5 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 398.2 | 247.8 | 1.61× faster |
| fmax | 1,024 elements | 451.0 | 280.5 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| isnan | 1,024 elements | 362.0 | 225.0 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 920.0 | 570.0 | 1.61× faster |
| less | 1,024 elements | 405.5 | 250.4 | 1.62× faster |
| less equal | 1,024 elements | 423.8 | 261.2 | 1.62× faster |
| Array method: all | 1,024 elements | 781.9 | 481.2 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| equal | 1,024 elements | 401.7 | 246.9 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 9,200.0 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 621.6 | 381.2 | 1.63× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 502.0 | 307.1 | 1.63× faster |
| floor divide | 1,024 elements | 5,080.9 | 3,107.5 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 460.1 | 280.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 565.0 | 340.0 | 1.66× faster |
| array | 3 elements | 217.2 | 130.4 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 421.0 | 252.5 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 420.9 | 252.2 | 1.67× faster |
| greater equal | 1,024 elements | 439.7 | 262.4 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| radians | 3 elements | 214.9 | 127.8 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,850.0 | 1.68× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 475.0 | 1.68× faster |
| trunc | 3 elements | 247.5 | 146.5 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.1 | 251.6 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,500.5 | 1.69× faster |
| fabs | 3 elements | 236.0 | 139.5 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 424.7 | 250.9 | 1.69× faster |
| fmin.different | 1,024 elements | 419.0 | 247.5 | 1.69× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 495.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.5 | 500.0 | 1.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,140.0 | 1.70× faster |
| bitwise or | 1,024 elements | 506.3 | 297.3 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.1 | 1.70× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 425.4 | 249.1 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 493.2 | 288.8 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 490.0 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 710.0 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.1 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 481.4 | 277.9 | 1.73× faster |
| remainder | 3 elements | 250.0 | 144.3 | 1.73× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 265.1 | 1.74× faster |
| mod | 3 elements | 248.5 | 143.1 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,249.0 | 2,445.7 | 1.74× faster |
| Array method: copy | 1,024 elements | 327.6 | 188.3 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 740.0 | 1.74× faster |
| fmax | 3 elements | 264.0 | 151.0 | 1.75× faster |
| deg2rad | 3 elements | 223.3 | 127.7 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 671.8 | 383.2 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,060.0 | 1.75× faster |
| bitwise and | 1,024 elements | 490.5 | 279.5 | 1.75× faster |
| Array method: flatten | 1,024 elements | 335.9 | 191.3 | 1.76× faster |
| fmin | 3 elements | 266.5 | 151.5 | 1.76× faster |
| trunc | 1,024 elements | 392.5 | 223.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 495.2 | 281.1 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.1 | 5,950.1 | 1.77× faster |
| not equal | 1,024 elements | 439.3 | 248.4 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| fromiter | 3 elements | 461.5 | 260.0 | 1.77× faster |
| arcsinh | 1,024 elements | 7,196.6 | 4,053.0 | 1.78× faster |
| integer operator.not equal | 1,024 elements, int64 | 464.1 | 260.5 | 1.78× faster |
| ndim | 1,024 elements | 160.0 | 89.5 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| ndim | 3 elements | 160.5 | 89.5 | 1.79× faster |
| operator.xor | 1,024 elements | 501.2 | 279.4 | 1.79× faster |
| Array method: copy | 3 elements | 172.2 | 95.8 | 1.80× faster |
| concatenate | 1,024 elements | 710.0 | 394.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,220.0 | 1.80× faster |
| logical or | 1,024 elements | 744.1 | 413.0 | 1.80× faster |
| sinh | 3 elements | 251.5 | 139.5 | 1.80× faster |
| exp | 3 elements | 235.5 | 130.5 | 1.80× faster |
| empty like | 3 elements | 203.5 | 112.5 | 1.81× faster |
| divide | 1,024 elements | 456.2 | 251.7 | 1.81× faster |
| arcsinh | 3 elements | 256.0 | 141.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.5 | 5,200.0 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 430.6 | 235.4 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 385.0 | 210.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.5 | 2,100.0 | 1.83× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.5 | 900.0 | 1.83× faster |
| true divide | 1,024 elements | 469.6 | 255.7 | 1.84× faster |
| log1p | 3 elements | 240.0 | 130.5 | 1.84× faster |
| rint | 1,024 elements | 391.5 | 212.5 | 1.84× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 255.0 | 1.84× faster |
| Output reuse: square | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 537.4 | 291.2 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| subtract | 1,024 elements | 426.6 | 229.9 | 1.86× faster |
| integer not equal | 1,024 elements, int64 | 462.7 | 249.2 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| divide | 3 elements | 236.0 | 126.8 | 1.86× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,470.0 | 1.87× faster |
| integer maximum | 1,024 elements, int64 | 440.9 | 235.9 | 1.87× faster |
| true divide | 3 elements | 250.7 | 134.0 | 1.87× faster |
| arctan2 | 3 elements | 259.9 | 138.9 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 820.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.1 | 116.9 | 1.88× faster |
| unique: return counts | 512 elements | 7,195.1 | 3,820.1 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 405.0 | 215.0 | 1.88× faster |
| arcsin | 3 elements | 246.0 | 130.5 | 1.89× faster |
| rad2deg | 3 elements | 215.8 | 114.3 | 1.89× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.5 | 210.0 | 1.89× faster |
| log10 | 3 elements | 248.5 | 131.5 | 1.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 605.0 | 320.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,100.0 | 1.89× faster |
| logical and | 1,024 elements | 789.7 | 417.3 | 1.89× faster |
| Arguments: astype dtype | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| concatenate | 3 elements | 400.0 | 211.0 | 1.90× faster |
| Array method: flatten | 3 elements | 182.8 | 96.4 | 1.90× faster |
| exp | 1,024 elements | 3,189.5 | 1,680.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 200.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| floor divide | 3 elements | 250.0 | 131.4 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: sign | 512 × 3, float64 | 955.0 | 500.0 | 1.91× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| arctan | 3 elements | 241.5 | 126.0 | 1.92× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 96.0 | 1.92× faster |
| rint | 3 elements | 239.0 | 124.5 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 185.5 | 96.5 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| copy | 1,024 elements | 462.0 | 240.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| square | 1,024 elements | 392.5 | 202.5 | 1.94× faster |
| operator.divmod | 3 elements | 571.6 | 294.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: exp | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: clip | 512 × 3, float64 | 1,815.1 | 930.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 435.0 | 1.95× faster |
| logical not | 1,024 elements | 670.3 | 343.0 | 1.95× faster |
| random.uniform | 1,024 elements | 5,129.0 | 2,617.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,650.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,650.0 | 1.96× faster |
| log1p | 1,024 elements | 4,993.0 | 2,541.0 | 1.96× faster |
| degrees | 3 elements | 226.7 | 115.2 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 119.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,700.0 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 770.0 | 390.0 | 1.97× faster |
| fmin.different | 3 elements | 238.0 | 120.5 | 1.98× faster |
| log2 | 3 elements | 244.0 | 123.5 | 1.98× faster |
| integer subtract | 3 elements, int64 | 244.9 | 123.7 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,150.0 | 1.98× faster |
| expm1 | 1,024 elements | 3,847.5 | 1,940.5 | 1.98× faster |
| Array method: astype | 3 elements | 220.2 | 111.0 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,490.0 | 750.0 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,690.1 | 1.99× faster |
| log | 3 elements | 245.0 | 123.0 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 386.3 | 193.9 | 1.99× faster |
| expm1 | 3 elements | 261.5 | 131.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 570.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.5 | 500.0 | 2.00× faster |
| minimum | 1,024 elements | 433.8 | 216.6 | 2.00× faster |
| integer multiply | 3 elements, int64 | 250.5 | 124.9 | 2.01× faster |
| Array method: min | 1,024 elements | 472.7 | 235.6 | 2.01× faster |
| integer add | 3 elements, int64 | 259.4 | 129.2 | 2.01× faster |
| logical xor | 3 elements | 243.0 | 120.7 | 2.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,300.0 | 6,600.0 | 2.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| maximum | 1,024 elements | 435.6 | 215.6 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,984.7 | 1,972.2 | 2.02× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| absolute | 1,024 elements | 392.1 | 193.2 | 2.03× faster |
| empty like | 1,024 elements | 233.0 | 114.5 | 2.03× faster |
| logical or | 3 elements | 244.6 | 120.2 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.5 | 1,300.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| column stack | 1,024 elements | 1,726.5 | 842.5 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| sin | 3 elements | 218.7 | 106.5 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| floor | 1,024 elements | 375.0 | 182.3 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| integer divmod | 3 elements, int64 | 566.2 | 273.1 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 240.8 | 115.6 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| sign | 1,024 elements | 696.8 | 334.1 | 2.09× faster |
| right shift | 3 elements | 242.6 | 116.1 | 2.09× faster |
| isfinite | 1,024 elements | 359.5 | 172.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 4,840.1 | 2.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,780.0 | 2.10× faster |
| Array method: max | 1,024 elements | 471.3 | 224.0 | 2.10× faster |
| ceil | 1,024 elements | 378.0 | 179.6 | 2.10× faster |
| isnan | 3 elements | 248.5 | 118.0 | 2.11× faster |
| add | 1,024 elements | 469.7 | 223.0 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 273.9 | 130.0 | 2.11× faster |
| copy | 3 elements | 309.0 | 146.5 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| negative | 1,024 elements | 368.9 | 174.7 | 2.11× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 253.2 | 119.3 | 2.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 490.0 | 2.12× faster |
| isscalar | 3 elements | 530.0 | 249.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| integer add | 1,024 elements, int64 | 490.8 | 230.5 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,700.5 | 2.13× faster |
| integer not equal | 3 elements, int64 | 242.6 | 113.6 | 2.14× faster |
| signbit | 1,024 elements | 362.0 | 169.5 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 220.0 | 2.14× faster |
| left shift | 3 elements | 243.7 | 114.0 | 2.14× faster |
| 2D vector component-wise division | pre-existing rows | 273.7 | 128.0 | 2.14× faster |
| hypot | 3 elements | 246.3 | 115.1 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| isscalar | 1,024 elements | 532.5 | 248.5 | 2.14× faster |
| bitwise or | 3 elements | 239.7 | 111.7 | 2.15× faster |
| size | 1,024 elements | 198.5 | 92.5 | 2.15× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| right shift | 1,024 elements | 577.0 | 268.1 | 2.15× faster |
| abs | 1,024 elements | 373.9 | 173.7 | 2.15× faster |
| left shift | 1,024 elements | 534.0 | 248.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Array method: astype | 1,024 elements | 454.7 | 210.9 | 2.16× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 605.0 | 280.0 | 2.16× faster |
| Output reuse: vecdot | 8 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| integer power | 3 elements, int64 | 245.7 | 113.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| isinf | 3 elements | 243.0 | 112.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 680.0 | 2.18× faster |
| Output reuse: abs | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| tan | 3 elements | 227.8 | 104.5 | 2.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.1 | 1,000.0 | 2.18× faster |
| signbit | 3 elements | 241.0 | 110.5 | 2.18× faster |
| copysign | 1,024 elements | 705.0 | 322.0 | 2.19× faster |
| size | 3 elements | 200.5 | 91.5 | 2.19× faster |
| integer operator.multiply | 3 elements, int64 | 265.4 | 120.9 | 2.20× faster |
| bitwise and | 3 elements | 241.7 | 110.1 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| bitwise not | 3 elements | 216.1 | 98.2 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 400.4 | 181.7 | 2.20× faster |
| square | 3 elements | 247.0 | 112.0 | 2.21× faster |
| cos | 3 elements | 221.1 | 100.2 | 2.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,490.1 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.5 | 4,700.0 | 2.21× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| operator.floordiv | 3 elements | 266.2 | 120.2 | 2.21× faster |
| bitwise xor | 3 elements | 258.3 | 116.6 | 2.22× faster |
| bitwise invert | 3 elements | 224.0 | 101.0 | 2.22× faster |
| invert | 3 elements | 224.8 | 101.3 | 2.22× faster |
| arcsin | 1,024 elements | 4,092.5 | 1,842.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.5 | 4,700.0 | 2.22× faster |
| integer mod | 3 elements, int64 | 245.6 | 110.4 | 2.22× faster |
| integer minimum | 3 elements, int64 | 242.8 | 109.1 | 2.23× faster |
| integer less | 3 elements, int64 | 241.7 | 108.5 | 2.23× faster |
| integer maximum | 3 elements, int64 | 252.5 | 113.2 | 2.23× faster |
| integer equal | 3 elements, int64 | 242.2 | 108.3 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| integer operator.add | 1,024 elements, int64 | 502.6 | 224.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.5 | 4,500.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 195.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,350.0 | 2.26× faster |
| less | 3 elements | 261.5 | 115.7 | 2.26× faster |
| integer less equal | 3 elements, int64 | 254.5 | 112.6 | 2.26× faster |
| greater equal | 3 elements | 260.7 | 115.3 | 2.26× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer operator.subtract | 3 elements, int64 | 269.2 | 118.6 | 2.27× faster |
| integer greater equal | 3 elements, int64 | 246.0 | 108.3 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| isfinite | 3 elements | 253.5 | 111.5 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,200.0 | 2.27× faster |
| logical and | 3 elements | 270.3 | 118.8 | 2.28× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: power | 8 × 3, float64 | 570.1 | 250.0 | 2.28× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,015.1 | 4,830.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise and | 3 elements | 800.0 | 350.0 | 2.29× faster |
| atleast 1d | 3 elements | 207.0 | 90.5 | 2.29× faster |
| equal | 3 elements | 247.5 | 108.2 | 2.29× faster |
| minimum | 3 elements | 248.9 | 108.8 | 2.29× faster |
| sign | 3 elements | 218.6 | 95.5 | 2.29× faster |
| atleast 1d | 1,024 elements | 207.5 | 90.5 | 2.29× faster |
| not equal | 3 elements | 260.3 | 113.5 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 216.8 | 94.2 | 2.30× faster |
| operator.right shift | 1,024 elements | 565.6 | 245.6 | 2.30× faster |
| bincount | 3 elements | 243.0 | 105.5 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.5 | 1,150.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| interp.periodic | 1,024 elements | 26,500.7 | 11,483.6 | 2.31× faster |
| integer remainder | 3 elements, int64 | 255.8 | 110.8 | 2.31× faster |
| maximum | 3 elements | 249.6 | 108.1 | 2.31× faster |
| operator.left shift | 1,024 elements | 528.1 | 228.7 | 2.31× faster |
| less equal | 3 elements | 248.6 | 107.6 | 2.31× faster |
| column stack | 3 elements | 1,133.5 | 490.5 | 2.31× faster |
| integer operator.add | 3 elements, int64 | 294.8 | 127.5 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer greater | 3 elements, int64 | 248.6 | 107.5 | 2.31× faster |
| arccos | 3 elements | 231.0 | 99.6 | 2.32× faster |
| atleast 2d | 1,024 elements | 379.5 | 163.0 | 2.33× faster |
| integer operator.power | 3 elements, int64 | 262.2 | 112.5 | 2.33× faster |
| vstack | 1,024 elements | 1,676.0 | 719.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 1,200.0 | 2.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.1 | 210.0 | 2.33× faster |
| result type | 1,024 elements | 165.4 | 70.8 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,450.0 | 2.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.1 | 2,640.0 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| unravel index | 3 elements | 504.0 | 213.5 | 2.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,275.0 | 540.0 | 2.36× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| arccos | 1,024 elements | 4,511.7 | 1,904.3 | 2.37× faster |
| reshape | 1,024 elements | 512.0 | 216.0 | 2.37× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| operator.right shift | 3 elements | 271.6 | 114.4 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.5 | 1,200.0 | 2.38× faster |
| copysign | 3 elements | 268.5 | 113.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 459.4 | 193.3 | 2.38× faster |
| atleast 2d | 3 elements | 390.0 | 164.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| pow | 1,024 elements | 7,076.4 | 2,973.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,191.1 | 498.8 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| invert | 1,024 elements | 449.9 | 188.2 | 2.39× faster |
| sqrt | 3 elements | 222.9 | 93.2 | 2.39× faster |
| integer positive | 1,024 elements, int64 | 472.4 | 197.5 | 2.39× faster |
| power | 1,024 elements | 6,789.9 | 2,837.2 | 2.39× faster |
| absolute | 3 elements | 220.7 | 92.1 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 445.7 | 185.9 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Array method: max | 3 elements | 359.5 | 149.7 | 2.40× faster |
| integer positive | 3 elements, int64 | 217.4 | 90.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.5 | 4,100.0 | 2.40× faster |
| operator.left shift | 3 elements | 272.1 | 112.8 | 2.41× faster |
| integer operator.greater equal | 3 elements, int64 | 267.7 | 110.9 | 2.41× faster |
| operator.divmod | 1,024 elements | 1,937.1 | 801.9 | 2.42× faster |
| divmod | 1,024 elements | 5,190.5 | 2,148.7 | 2.42× faster |
| integer operator.less | 3 elements, int64 | 264.8 | 109.6 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| positive | 3 elements | 227.1 | 93.8 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| greater | 3 elements | 261.9 | 108.0 | 2.42× faster |
| result type | 3 elements | 165.2 | 68.1 | 2.43× faster |
| diag | 32 elements | 941.5 | 388.0 | 2.43× faster |
| round.decimals | 3 elements | 1,611.5 | 663.0 | 2.43× faster |
| operator.xor | 3 elements | 269.9 | 111.0 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 265.6 | 109.2 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 228.3 | 93.8 | 2.43× faster |
| integer operator.greater | 3 elements, int64 | 277.5 | 114.0 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 227.4 | 93.4 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.1 | 188.3 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,200.0 | 2.44× faster |
| around.decimals | 3 elements | 1,586.5 | 650.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,500.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| abs | 3 elements | 219.6 | 89.8 | 2.45× faster |
| unravel index | 1,024 elements | 1,796.5 | 734.5 | 2.45× faster |
| logical not | 3 elements | 218.7 | 89.4 | 2.45× faster |
| nonzero | 3 elements | 412.0 | 168.0 | 2.45× faster |
| frombuffer | 1,024 elements | 224.5 | 91.5 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,910.0 | 1,185.1 | 2.46× faster |
| integer operator.not equal | 3 elements, int64 | 268.0 | 109.1 | 2.46× faster |
| Array method: prod | 3 elements | 437.5 | 178.0 | 2.46× faster |
| integer divmod | 1,024 elements, int64 | 1,898.7 | 772.2 | 2.46× faster |
| negative | 3 elements | 225.0 | 91.3 | 2.46× faster |
| array equiv | 1,024 elements | 1,341.0 | 543.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.1 | 420.0 | 2.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.9 | 112.2 | 2.48× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.2 | 109.7 | 2.48× faster |
| searchsorted | 1,024 elements | 9,387.6 | 3,782.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| bool | scalar 1,024 | 184.5 | 74.0 | 2.49× faster |
| bitwise invert | 1,024 elements | 456.2 | 182.9 | 2.49× faster |
| integer abs | 3 elements, int64 | 229.0 | 91.8 | 2.49× faster |
| ceil | 3 elements | 217.6 | 87.1 | 2.50× faster |
| integer absolute | 3 elements, int64 | 228.4 | 91.4 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| bool | scalar 3 | 184.5 | 73.5 | 2.51× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.5 | 3,900.0 | 2.51× faster |
| integer operator.less equal | 3 elements, int64 | 279.3 | 111.1 | 2.51× faster |
| bitwise not | 1,024 elements | 487.2 | 193.7 | 2.52× faster |
| round.decimals | 1,024 elements | 2,159.5 | 858.0 | 2.52× faster |
| floor | 3 elements | 217.1 | 86.2 | 2.52× faster |
| pow | 3 elements | 270.0 | 107.2 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,405.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.5 | 4,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| integer operator.remainder | 3 elements, int64 | 271.6 | 107.3 | 2.53× faster |
| full | 1,024 elements | 710.5 | 280.5 | 2.53× faster |
| integer operator.positive | 1,024 elements, int64 | 457.6 | 180.6 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,080.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,250.5 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 234.5 | 92.2 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| shape | 1,024 elements | 182.0 | 71.5 | 2.55× faster |
| log2 | 1,024 elements | 3,680.0 | 1,444.0 | 2.55× faster |
| around.decimals | 1,024 elements | 2,232.0 | 875.0 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 6,940.0 | 2,720.1 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.0 | 3,700.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,100.0 | 2.56× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,060.0 | 2.56× faster |
| shape | 3 elements | 182.0 | 71.0 | 2.56× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 600.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| diag | 3 elements | 759.0 | 294.0 | 2.58× faster |
| Array method: min | 3 elements | 363.6 | 140.8 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 236.1 | 91.1 | 2.59× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,530.1 | 2,900.0 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 805.0 | 310.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.5 | 1,000.0 | 2.60× faster |
| Array method: any | 3 elements | 710.5 | 273.0 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 4,090.0 | 1,570.0 | 2.61× faster |
| array equal | 1,024 elements | 1,072.5 | 411.5 | 2.61× faster |
| integer operator.invert | 3 elements, int64 | 238.8 | 91.4 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,230.0 | 2.62× faster |
| add | 3 elements | 255.1 | 97.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,550.5 | 4,000.0 | 2.64× faster |
| operator.floordiv | 1,024 elements | 1,282.8 | 486.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.5 | 1,000.0 | 2.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.5 | 1,000.0 | 2.65× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 415.0 | 2.65× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,760.1 | 1,040.0 | 2.65× faster |
| arange | 3 elements | 284.9 | 107.0 | 2.66× faster |
| power | 3 elements | 270.6 | 101.6 | 2.66× faster |
| transpose | 16 × 64 | 306.5 | 115.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| log | 1,024 elements | 3,700.0 | 1,387.5 | 2.67× faster |
| integer operator.invert | 1,024 elements, int64 | 462.5 | 173.3 | 2.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,685.0 | 630.0 | 2.67× faster |
| 2D vector unary plus | pre-existing rows | 234.2 | 87.5 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,960.0 | 730.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,005.2 | 6,330.0 | 2.69× faster |
| transpose | 1 × 3 | 308.0 | 114.5 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.1 | 2,640.0 | 2.70× faster |
| array equiv | 3 elements | 1,099.0 | 406.5 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| eye | 32 × 32 | 1,011.5 | 373.5 | 2.71× faster |
| frombuffer | 3 elements | 236.0 | 87.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.5 | 4,550.0 | 2.71× faster |
| subtract | 3 elements | 242.8 | 89.4 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 880.0 | 2.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,195.0 | 440.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,600.0 | 2.72× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 460.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.0 | 107.5 | 2.73× faster |
| vstack | 3 elements | 1,341.0 | 492.0 | 2.73× faster |
| sinh | 1,024 elements | 6,560.6 | 2,405.0 | 2.73× faster |
| reshape | 3 elements | 531.0 | 194.5 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.1 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.5 | 4,100.0 | 2.73× faster |
| eye | 2 × 2 | 752.5 | 275.0 | 2.74× faster |
| arctan2 | 1,024 elements | 8,854.4 | 3,232.3 | 2.74× faster |
| 3D vector unary plus | pre-existing rows | 237.8 | 86.8 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 780.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.1 | 3,550.0 | 2.74× faster |
| all | 1,024 elements | 1,296.0 | 471.4 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,550.5 | 4,200.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,850.5 | 4,300.0 | 2.76× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.1 | 410.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,050.0 | 4,000.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.1 | 660.0 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 810.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| full like | 1,024 elements | 852.5 | 308.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,050.5 | 1,100.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 4,100.0 | 2.78× faster |
| count nonzero | 3 elements | 222.5 | 80.0 | 2.78× faster |
| multiply | 3 elements | 246.7 | 88.7 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D vector negation | pre-existing rows | 252.7 | 90.8 | 2.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,120.0 | 760.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| ones | 1,024 elements | 776.6 | 277.3 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,050.0 | 4,300.0 | 2.80× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,985.0 | 1,420.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.0 | 330.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| diagonal | 32 × 32 | 525.0 | 186.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| flip | 3 elements | 345.0 | 122.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| flip | 1,024 elements | 346.5 | 121.5 | 2.85× faster |
| Output reuse: sum | 512 × 3, float64 | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 410.0 | 2.85× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,170.0 | 410.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 280.0 | 2.86× faster |
| diagonal | 1 × 3 | 533.0 | 186.5 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 252.0 | 88.1 | 2.86× faster |
| 3D vector addition | pre-existing rows | 268.7 | 93.9 | 2.86× faster |
| divmod | 3 elements | 539.5 | 188.5 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,050.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,150.0 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.5 | 5,700.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 4,100.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,250.5 | 2.88× faster |
| 3D vector negation | pre-existing rows | 249.4 | 86.6 | 2.88× faster |
| 3D vector subtraction | pre-existing rows | 266.6 | 92.4 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| in-place floor divide | 1,024 elements | 1,750.0 | 600.0 | 2.92× faster |
| normalize | 1,024 elements | 1,833.9 | 628.4 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.5 | 2.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 760.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| Arguments: interp period | 512 elements | 9,545.0 | 3,265.0 | 2.92× faster |
| int64 | scalar 3 | 212.0 | 72.5 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,001.0 | 4,100.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 750.0 | 2.93× faster |
| sort | 3 elements, non-monotonic | 577.0 | 196.5 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 800.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 200.0 | 2.95× faster |
| trace | 32 × 32 | 768.0 | 260.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,850.5 | 4,000.0 | 2.96× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 280.0 | 2.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,391.6 | 466.6 | 2.98× faster |
| outer | 1,024 elements | 6,872.6 | 2,304.0 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,405.0 | 470.0 | 2.99× faster |
| 2D vector addition | pre-existing rows | 282.2 | 94.3 | 2.99× faster |
| intp | scalar 3 | 214.0 | 71.5 | 2.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.4 | 90.6 | 3.00× faster |
| Output reuse: std | 512 × 3, float64 | 14,575.1 | 4,860.1 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.5 | 1,300.0 | 3.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,875.1 | 4,955.1 | 3.00× faster |
| int64 | scalar 1,024 | 216.5 | 72.0 | 3.01× faster |
| integer pow | 1,024 elements, int64 | 1,490.1 | 495.5 | 3.01× faster |
| nanmax | 1,024 elements, finite/NaN | 1,845.5 | 612.0 | 3.02× faster |
| intp | scalar 1,024 | 219.0 | 72.5 | 3.02× faster |
| Output reuse: stack | 8 × 3, float64 | 1,665.0 | 550.0 | 3.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.0 | 124.0 | 3.04× faster |
| Array method: sum | 1,024 elements | 517.1 | 169.7 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| squeeze | 1 × 3 | 230.5 | 75.5 | 3.05× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,750.5 | 2,200.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.5 | 5,000.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| take | 1,024 elements | 1,386.5 | 449.5 | 3.08× faster |
| fliplr | 1,024 elements | 279.5 | 90.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| fliplr | 3 elements | 278.5 | 90.0 | 3.09× faster |
| Arguments: std correction | 512 × 3, float64 | 14,590.1 | 4,690.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 270.0 | 3.11× faster |
| logical xor | 1,024 elements | 899.9 | 289.1 | 3.11× faster |
| 3D vector component-wise multiplication | pre-existing rows | 280.7 | 90.1 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,000.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 685.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,800.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,710.1 | 4,700.1 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.5 | 2,000.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.5 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.5 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.5 | 3.17× faster |
| stack | 1,024 elements | 1,813.5 | 571.1 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.5 | 4,800.0 | 3.18× faster |
| random.randint | 1,024 elements | 9,235.1 | 2,902.5 | 3.18× faster |
| frombuffer.offset | 3 elements | 420.5 | 132.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,825.0 | 570.0 | 3.20× faster |
| integer operator.power | 1,024 elements, int64 | 1,526.0 | 476.4 | 3.20× faster |
| count nonzero | 1,024 elements | 509.5 | 159.0 | 3.20× faster |
| flatnonzero | 3 elements | 752.0 | 234.5 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 274.2 | 85.4 | 3.21× faster |
| integer power | 1,024 elements, int64 | 1,673.7 | 520.7 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 424.5 | 132.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.5 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,600.0 | 3.23× faster |
| isneginf | 1,024 elements | 1,133.5 | 350.5 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,697.2 | 5,471.8 | 3.23× faster |
| arange | 1,024 elements | 643.4 | 198.9 | 3.23× faster |
| random.rand | 3 elements | 453.5 | 140.0 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,250.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.5 | 2,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.5 | 600.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,550.0 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Array method: prod | 1,024 elements | 1,674.0 | 510.0 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 380.0 | 3.29× faster |
| positive | 1,024 elements | 606.0 | 184.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 440.0 | 3.30× faster |
| Array method: any | 1,024 elements | 890.5 | 270.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,260.0 | 680.0 | 3.32× faster |
| integer mod | 1,024 elements, int64 | 1,625.3 | 488.8 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 469.1 | 140.9 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| integer remainder | 1,024 elements, int64 | 1,626.0 | 487.1 | 3.34× faster |
| Array method: sum | 3 elements | 360.7 | 108.0 | 3.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.0 | 2,120.0 | 3.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 850.0 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,425.9 | 1,317.6 | 3.36× faster |
| matmul | 3 elements | 447.0 | 132.9 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 970.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| moveaxis | 16 × 64 | 1,996.5 | 590.5 | 3.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 310.0 | 3.39× faster |
| argmax | 1,024 elements | 1,047.0 | 309.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| trace | 1 × 3 | 840.5 | 248.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 930.5 | 274.5 | 3.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,850.0 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,560.1 | 2,220.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| broadcast arrays | 3 elements | 944.5 | 275.0 | 3.43× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.1 | 590.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.5 | 2,000.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,870.1 | 1,700.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,669.6 | 482.8 | 3.46× faster |
| diff | 3 elements | 1,369.5 | 395.5 | 3.46× faster |
| meshgrid | two 32-element vectors | 7,858.6 | 2,262.5 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 285.0 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| log10 | 1,024 elements | 5,258.0 | 1,508.5 | 3.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 550.0 | 3.49× faster |
| diff | 1,024 elements | 1,660.5 | 475.0 | 3.50× faster |
| identity | 32 × 32 | 1,396.0 | 399.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| moveaxis | 1 × 3 | 2,073.0 | 591.5 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,050.5 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 2,000.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 1,410.0 | 3.54× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 500.0 | 3.54× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| remainder | 1,024 elements | 4,887.8 | 1,379.2 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.1 | 290.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.3 | 141.5 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,585.0 | 1,570.0 | 3.56× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 340.0 | 3.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.1 | 500.0 | 3.56× faster |
| mod | 1,024 elements | 4,845.1 | 1,358.2 | 3.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.0 | 570.0 | 3.57× faster |
| Arguments: fromiter count | 512 Python integers | 6,945.0 | 1,940.1 | 3.58× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 1,900.0 | 3.61× faster |
| ones like | 1,024 elements | 1,030.0 | 285.5 | 3.61× faster |
| linalg.norm | 1,024 elements | 1,183.4 | 327.9 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,050.0 | 3.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 290.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| nanmin | 1,024 elements, finite/NaN | 2,242.5 | 615.5 | 3.64× faster |
| stack | 3 elements | 1,307.6 | 358.4 | 3.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 900.0 | 3.67× faster |
| identity | 2 × 2 | 1,110.0 | 302.0 | 3.68× faster |
| ix  | 1,024 elements | 1,747.5 | 474.8 | 3.68× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,770.0 | 480.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.5 | 500.0 | 3.70× faster |
| vecdot | 3 elements | 417.0 | 112.5 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.5 | 136.5 | 3.71× faster |
| ix  | 3 elements | 1,657.2 | 446.2 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.1 | 139.2 | 3.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.5 | 900.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| take | 3 elements | 670.5 | 179.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,100.0 | 560.0 | 3.75× faster |
| where | 1,024 elements | 1,095.4 | 292.0 | 3.75× faster |
| ravel multi index | 3 elements | 640.5 | 170.5 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 510.0 | 135.7 | 3.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| array equal | 3 elements | 1,030.5 | 273.5 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.1 | 135.6 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| fromiter | 1,024 elements | 14,270.6 | 3,763.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 450.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 887.5 | 233.5 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.5 | 500.0 | 3.80× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,205.1 | 580.0 | 3.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 210.1 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.3 | 136.7 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.9 | 135.9 | 3.82× faster |
| linspace: retstep=True | 512 samples | 3,060.1 | 800.0 | 3.83× faster |
| rollaxis | 1 × 3 | 503.5 | 131.5 | 3.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 527.0 | 137.5 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,450.5 | 900.0 | 3.83× faster |
| 2D vector addition | indexed row, tuple as right operand | 518.9 | 135.0 | 3.84× faster |
| where | 3 elements | 488.3 | 127.0 | 3.84× faster |
| 2D vector subtraction | existing row, tuple as right operand | 434.7 | 113.0 | 3.85× faster |
| rollaxis | 16 × 64 | 506.0 | 131.5 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 522.8 | 135.8 | 3.85× faster |
| broadcast shapes | 3 elements | 897.0 | 233.0 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.9 | 135.3 | 3.85× faster |
| radians | 1,024 elements | 1,178.7 | 304.7 | 3.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 527.3 | 136.2 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.9 | 132.1 | 3.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.5 | 800.0 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.8 | 135.7 | 3.88× faster |
| linspace: dtype=int64 | 512 samples | 3,965.1 | 1,020.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.5 | 136.1 | 3.89× faster |
| matmul | 1,024 elements | 881.5 | 226.1 | 3.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,970.0 | 2,300.0 | 3.90× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.0 | 1,100.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,050.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.4 | 110.8 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D vector addition | existing row, tuple as left operand | 435.6 | 111.1 | 3.92× faster |
| linspace: dtype=bool | 512 samples | 3,610.0 | 920.0 | 3.92× faster |
| integer operator.matmul | 3 elements, int64 | 468.0 | 119.1 | 3.93× faster |
| 2D vector addition | existing row, tuple as right operand | 440.2 | 112.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 437.9 | 111.4 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.1 | 535.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.7 | 107.6 | 3.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,950.0 | 1,000.0 | 3.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| deg2rad | 1,024 elements | 1,188.1 | 300.1 | 3.96× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,465.0 | 370.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 1,400.0 | 3.96× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,940.1 | 1,750.1 | 3.97× faster |
| isposinf | 1,024 elements | 1,388.5 | 350.0 | 3.97× faster |
| squared distance | 1,024 elements | 1,333.4 | 334.7 | 3.98× faster |
| 3D vector addition | existing row, tuple as right operand | 448.1 | 112.4 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 850.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 415.0 | 4.02× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 345.0 | 4.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,345.1 | 3,560.1 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 452.7 | 112.3 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.7 | 136.2 | 4.04× faster |
| integer divide | 3 elements, int64 | 518.7 | 128.5 | 4.04× faster |
| Output reuse: var | 512 × 3, float64 | 14,050.1 | 3,480.0 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,100.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| integer true divide | 3 elements, int64 | 518.9 | 127.7 | 4.06× faster |
| expand dims | 3 elements | 1,176.0 | 289.0 | 4.07× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.1 | 430.0 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.7 | 109.0 | 4.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 875.0 | 4.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.9 | 111.0 | 4.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,980.0 | 1,220.1 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,450.5 | 600.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,150.0 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,040.0 | 1,230.0 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,020.0 | 1,225.0 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,050.0 | 500.0 | 4.10× faster |
| repeat | 1,024 elements | 1,884.5 | 459.5 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Array method: all | 3 elements | 605.0 | 147.0 | 4.12× faster |
| expand dims | 1,024 elements | 1,193.5 | 289.5 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,350.0 | 4.15× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,375.0 | 330.1 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| integer divide | 1,024 elements, int64 | 1,215.6 | 291.5 | 4.17× faster |
| full like | 3 elements | 605.0 | 145.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| integer true divide | 1,024 elements, int64 | 1,203.3 | 287.9 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.5 | 500.0 | 4.20× faster |
| rad2deg | 1,024 elements | 1,185.8 | 281.8 | 4.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.5 | 1,200.0 | 4.21× faster |
| Arguments: var correction | 512 × 3, float64 | 14,210.1 | 3,370.0 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 467.7 | 110.9 | 4.22× faster |
| degrees | 1,024 elements | 1,194.3 | 283.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,865.2 | 7,305.1 | 4.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 570.0 | 4.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,300.0 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,000.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 431.6 | 101.9 | 4.24× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.0 | 105.7 | 4.24× faster |
| hstack | 1,024 elements | 1,496.7 | 352.3 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 800.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.5 | 2,800.0 | 4.25× faster |
| ptp | 1,024 elements | 1,605.0 | 377.5 | 4.25× faster |
| broadcast to | 1,024 elements | 1,613.5 | 378.5 | 4.26× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,210.1 | 1,220.0 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.0 | 930.1 | 4.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,245.2 | 3,330.0 | 4.28× faster |
| around | 1,024 elements | 897.0 | 209.5 | 4.28× faster |
| broadcast to | 3 elements | 1,646.0 | 383.0 | 4.30× faster |
| full | 3 elements | 483.5 | 112.5 | 4.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,007.2 | 5,114.1 | 4.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 390.0 | 4.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,910.2 | 6,700.1 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| unique: return index | 512 elements | 8,520.1 | 1,960.0 | 4.35× faster |
| operator.matmul | 3 elements | 432.0 | 99.0 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 335.0 | 76.7 | 4.37× faster |
| cumsum | 1,024 elements | 4,440.5 | 1,015.5 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,050.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,050.0 | 4.38× faster |
| integer operator.true divide | 3 elements, int64 | 563.6 | 128.6 | 4.38× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as left operand | 469.0 | 106.2 | 4.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,460.1 | 330.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.0 | 280.0 | 4.43× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,340.1 | 980.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| zeros like: dtype=bool | 512 elements | 845.0 | 190.0 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.5 | 106.0 | 4.45× faster |
| split | 1,024 elements | 4,916.5 | 1,105.0 | 4.45× faster |
| array split | 1,024 elements | 4,543.5 | 1,021.0 | 4.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,190.1 | 940.0 | 4.46× faster |
| meshgrid | two 3-element vectors | 7,185.1 | 1,611.5 | 4.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,850.0 | 1,300.0 | 4.50× faster |
| array split | 3 elements | 3,817.5 | 847.5 | 4.50× faster |
| round | 1,024 elements | 850.0 | 188.3 | 4.51× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,100.5 | 4.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.6 | 102.6 | 4.54× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,865.0 | 630.0 | 4.55× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 170.0 | 4.59× faster |
| repeat | 3 elements | 645.0 | 140.5 | 4.59× faster |
| split | 3 elements | 4,368.0 | 949.0 | 4.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.1 | 1,020.0 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 500.0 | 4.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,299.0 | 281.1 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| vecdot | 1,024 elements | 867.5 | 187.5 | 4.63× faster |
| interp.unordered | 3 elements | 556.0 | 120.0 | 4.63× faster |
| Array protocol: iter | 1,024 int64 elements | 23,075.2 | 4,979.0 | 4.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 390.0 | 4.64× faster |
| interp | 3 elements | 554.0 | 119.0 | 4.66× faster |
| Output reuse: stack | 512 × 3, float64 | 4,725.1 | 1,010.0 | 4.68× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 160.0 | 4.69× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| dot | 3 elements | 344.7 | 73.1 | 4.72× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 610.0 | 4.72× faster |
| 2D vector dot product | pre-existing rows | 345.4 | 73.0 | 4.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 410.0 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,300.0 | 4.74× faster |
| 3D vector dot product | pre-existing rows | 349.9 | 73.8 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,865.2 | 5,640.1 | 4.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| interp | 1,024 elements | 3,318.0 | 693.5 | 4.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 380.0 | 4.79× faster |
| hypot | 1,024 elements | 4,386.5 | 910.8 | 4.82× faster |
| Output reuse: take | 512 × 3, float64 | 2,025.1 | 420.0 | 4.82× faster |
| clip | 1,024 elements | 1,704.4 | 352.9 | 4.83× faster |
| operator.matmul | 1,024 elements | 869.5 | 180.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,995.2 | 5,570.0 | 4.85× faster |
| prod | 1,024 elements | 2,179.0 | 447.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,900.0 | 800.0 | 4.88× faster |
| distance | 1,024 elements | 1,703.1 | 348.1 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,250.0 | 4.96× faster |
| Array method: mean | 1,024 elements | 1,596.0 | 321.0 | 4.97× faster |
| argwhere | 1,024 elements | 3,676.8 | 735.5 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| dot | 1,024 elements | 782.0 | 155.9 | 5.02× faster |
| inner | 1,024 elements | 891.0 | 177.5 | 5.02× faster |
| array | 1,024 elements | 18,593.1 | 3,695.4 | 5.03× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 190.0 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 190.0 | 5.05× faster |
| inner | 3 elements | 463.5 | 91.5 | 5.07× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,725.0 | 930.0 | 5.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,730.1 | 340.0 | 5.09× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 480.0 | 5.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 340.0 | 5.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| bincount | 1,024 elements | 1,254.0 | 243.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| determinant | 32 × 32 | 6,485.6 | 1,254.2 | 5.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,575.0 | 690.0 | 5.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 450.0 | 5.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,680.0 | 900.0 | 5.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,980.1 | 1,710.0 | 5.25× faster |
| linalg.det | 32 × 32 | 6,312.3 | 1,201.1 | 5.26× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,315.0 | 440.0 | 5.26× faster |
| squared length | 1,024 elements | 819.2 | 155.3 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.1 | 560.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,400.0 | 5.29× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,200.0 | 5.32× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,925.0 | 360.0 | 5.35× faster |
| Array protocol: contains | 1,024 int64 elements | 1,178.6 | 220.4 | 5.35× faster |
| nonzero | 1,024 elements | 2,332.5 | 435.0 | 5.36× faster |
| 2D vector squared length | pre-existing rows | 385.2 | 71.7 | 5.37× faster |
| amax | 1,024 elements | 1,004.6 | 186.9 | 5.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,450.5 | 1,200.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Array method: mean | 3 elements | 1,415.5 | 261.5 | 5.41× faster |
| flatnonzero | 1,024 elements | 2,698.5 | 497.5 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| amin | 1,024 elements | 1,022.7 | 187.5 | 5.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,820.1 | 1,250.0 | 5.46× faster |
| squared length | 3 elements | 379.2 | 69.5 | 5.46× faster |
| diagflat | 32 elements | 2,600.0 | 473.5 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| argmin | 1,024 elements | 1,047.0 | 188.5 | 5.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 280.0 | 5.57× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| Output reuse: sum | 8 × 3, float64 | 1,290.1 | 230.0 | 5.61× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,255.0 | 580.0 | 5.61× faster |
| 3D vector squared length | pre-existing rows | 413.5 | 73.4 | 5.63× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 150.0 | 5.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,675.0 | 470.0 | 5.69× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| Arguments: unique options | 512 elements | 16,395.1 | 2,855.0 | 5.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.5 | 800.0 | 5.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,650.0 | 5.76× faster |
| isclose | 1,024 elements | 10,236.1 | 1,776.0 | 5.76× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 175.0 | 5.77× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| ravel multi index | 1,024 elements | 3,759.5 | 643.0 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 460.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| around | 3 elements | 727.5 | 123.0 | 5.91× faster |
| Output reuse: take | 8 × 3, float64 | 1,065.0 | 180.0 | 5.92× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 170.0 | 5.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,000.1 | 2,850.0 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 800.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.1 | 1,410.0 | 6.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,320.1 | 1,710.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,040.1 | 1,650.0 | 6.08× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.1 | 1,660.0 | 6.09× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| hstack | 3 elements | 904.7 | 147.4 | 6.14× faster |
| argmax | 3 elements | 766.5 | 124.5 | 6.16× faster |
| ones | 3 elements | 537.9 | 86.4 | 6.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,150.1 | 825.0 | 6.24× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,900.0 | 6.26× faster |
| zeros like | 1,024 elements | 916.8 | 146.2 | 6.27× faster |
| argmin | 3 elements | 782.0 | 124.5 | 6.28× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,945.0 | 1,105.0 | 6.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 270.0 | 6.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.0 | 470.0 | 6.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.1 | 200.0 | 6.35× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 1,950.0 | 6.36× faster |
| sum | 1,024 elements | 1,111.8 | 173.6 | 6.40× faster |
| random.uniform | 3 elements | 1,189.5 | 185.0 | 6.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,840.0 | 440.0 | 6.45× faster |
| diagflat | 3 elements | 2,312.0 | 357.5 | 6.47× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,850.0 | 440.0 | 6.48× faster |
| ones like | 3 elements | 768.5 | 118.5 | 6.49× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 450.0 | 6.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,800.0 | 6.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,115.3 | 4,010.0 | 6.51× faster |
| outer | 3 elements | 1,189.0 | 182.5 | 6.52× faster |
| unique: return index | 8 elements | 2,785.1 | 420.0 | 6.63× faster |
| linspace | 1,024 elements | 3,320.0 | 497.3 | 6.68× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,280.0 | 1,090.0 | 6.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,800.0 | 1,900.0 | 6.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 1,900.0 | 6.74× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,800.0 | 6.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| tile | 1,024 elements | 2,244.0 | 330.0 | 6.80× faster |
| searchsorted | 3 elements | 658.0 | 96.0 | 6.85× faster |
| argsort | 3 elements, non-monotonic | 897.5 | 130.0 | 6.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 550.0 | 6.91× faster |
| ptp | 3 elements | 1,375.0 | 198.0 | 6.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,140.1 | 2,320.0 | 6.96× faster |
| allclose | 1,024 elements | 11,567.6 | 1,652.5 | 7.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 250.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| round | 3 elements | 696.5 | 97.3 | 7.16× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,965.1 | 1,110.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=float64 | 8 samples | 2,885.0 | 400.0 | 7.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: dtype=int64 | 8 samples | 3,290.0 | 450.0 | 7.31× faster |
| any | 3 elements | 1,214.5 | 166.0 | 7.32× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,320.0 | 180.0 | 7.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| cumsum | 3 elements | 1,000.5 | 135.5 | 7.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,115.0 | 150.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 410.0 | 7.51× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,075.2 | 3,440.0 | 7.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,370.1 | 180.0 | 7.61× faster |
| Arguments: interp period | 8 elements | 5,795.0 | 760.0 | 7.62× faster |
| linspace: retstep=True | 8 samples | 2,670.1 | 350.0 | 7.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,405.3 | 3,410.1 | 7.74× faster |
| interp.unordered | 1,024 elements | 45,481.9 | 5,864.5 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,389.0 | 563.5 | 7.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,440.2 | 3,390.0 | 7.80× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,460.0 | 440.0 | 7.86× faster |
| zeros like | 3 elements | 698.5 | 88.3 | 7.91× faster |
| isneginf | 3 elements | 891.0 | 112.5 | 7.92× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,420.3 | 3,460.0 | 7.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,215.2 | 3,430.0 | 7.93× faster |
| linspace: endpoint=False | 8 samples | 2,470.1 | 310.0 | 7.97× faster |
| indices | 2 × 2 | 1,661.5 | 208.5 | 7.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,665.2 | 3,435.1 | 8.05× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,790.1 | 220.0 | 8.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| squared distance | 3 elements | 618.8 | 74.2 | 8.34× faster |
| prod | 3 elements | 1,038.0 | 124.0 | 8.37× faster |
| 2D vector squared distance | pre-existing rows | 613.1 | 73.1 | 8.39× faster |
| 3D vector squared distance | pre-existing rows | 611.9 | 72.9 | 8.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.5 | 750.0 | 8.40× faster |
| any | 1,024 elements | 1,400.0 | 166.5 | 8.41× faster |
| interp.periodic | 3 elements | 5,912.5 | 702.5 | 8.42× faster |
| cross | 1,024 × 3 | 16,111.1 | 1,907.4 | 8.45× faster |
| amin | 3 elements | 893.9 | 105.3 | 8.49× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 220.0 | 8.50× faster |
| amax | 3 elements | 906.0 | 106.2 | 8.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 750.0 | 8.53× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,080.3 | 3,400.1 | 8.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,425.1 | 1,560.0 | 8.61× faster |
| var | 1,024 elements | 5,588.0 | 648.5 | 8.62× faster |
| mean | 1,024 elements | 1,892.0 | 219.5 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,580.1 | 1,100.0 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| cumprod | 3 elements | 963.4 | 109.8 | 8.77× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,945.0 | 220.0 | 8.84× faster |
| sum | 3 elements | 1,005.0 | 113.2 | 8.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| roll | 1,024 elements | 4,571.0 | 498.5 | 9.17× faster |
| isposinf | 3 elements | 1,020.0 | 111.0 | 9.19× faster |
| std | 1,024 elements | 6,090.6 | 658.5 | 9.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| linalg.norm | 3 elements | 743.6 | 79.6 | 9.34× faster |
| 3D vector length (norm) | pre-existing rows | 744.9 | 79.7 | 9.35× faster |
| 2D vector length (norm) | pre-existing rows | 744.8 | 79.5 | 9.37× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| clip | 3 elements | 1,384.8 | 145.8 | 9.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 190.0 | 9.53× faster |
| fabs | 1,024 elements | 2,134.0 | 223.5 | 9.55× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 170.0 | 9.59× faster |
| Output reuse: any | 512 × 3, float64 | 4,870.1 | 505.0 | 9.64× faster |
| Output reuse: mean | 8 × 3, float64 | 2,320.0 | 240.0 | 9.67× faster |
| 2D vector distance | pre-existing rows | 1,032.9 | 103.1 | 10.02× faster |
| 3D vector distance | pre-existing rows | 1,025.5 | 102.2 | 10.03× faster |
| sin | 1,024 elements | 4,139.8 | 408.4 | 10.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| cos | 1,024 elements | 4,226.4 | 413.2 | 10.23× faster |
| all | 3 elements | 1,138.7 | 109.5 | 10.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,051.7 | 1,925.0 | 10.42× faster |
| distance | 3 elements | 1,080.7 | 102.8 | 10.51× faster |
| Output reuse: all | 512 × 3, float64 | 5,000.0 | 470.0 | 10.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| tan | 1,024 elements | 4,615.4 | 432.6 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,374.0 | 221.5 | 10.72× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,450.0 | 600.0 | 10.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,450.1 | 775.0 | 10.90× faster |
| mean | 3 elements | 1,696.0 | 154.5 | 10.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,850.0 | 600.0 | 11.42× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,959.1 | 1,650.0 | 11.49× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,185.0 | 450.0 | 11.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,305.1 | 1,045.0 | 11.78× faster |
| Output reuse: std | 8 × 3, float64 | 5,485.1 | 465.0 | 11.80× faster |
| random.randint | 3 elements | 2,931.5 | 246.5 | 11.89× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,740.0 | 230.0 | 11.91× faster |
| determinant | 3 × 3 | 1,491.6 | 116.9 | 12.76× faster |
| linalg.det | 3 × 3 | 1,488.3 | 115.5 | 12.89× faster |
| normalize | 3 elements | 1,137.2 | 87.4 | 13.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,540.3 | 2,080.0 | 13.24× faster |
| 3D vector normalization | pre-existing rows | 1,170.1 | 88.3 | 13.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,470.2 | 2,070.1 | 13.27× faster |
| 2D vector normalization | pre-existing rows | 1,188.4 | 89.0 | 13.35× faster |
| roll | 3 elements | 4,267.0 | 319.5 | 13.36× faster |
| Arguments: unique equal nan | 8 elements | 4,955.0 | 370.0 | 13.39× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,360.2 | 2,160.0 | 13.59× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,010.2 | 2,130.0 | 13.62× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,375.2 | 2,150.0 | 13.66× faster |
| argwhere | 3 elements | 1,573.5 | 114.9 | 13.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,895.2 | 2,090.0 | 13.83× faster |
| unique: return counts | 8 elements | 5,120.0 | 370.0 | 13.84× faster |
| tile | 3 elements | 1,987.5 | 143.0 | 13.90× faster |
| linspace | 3 elements | 2,578.3 | 182.1 | 14.16× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,585.1 | 530.0 | 14.31× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,710.2 | 2,130.0 | 14.42× faster |
| Arguments: var correction | 8 × 3, float64 | 5,270.1 | 360.0 | 14.64× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,665.3 | 2,210.0 | 14.78× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,640.1 | 380.0 | 14.84× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,880.1 | 530.0 | 14.87× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,720.1 | 580.0 | 15.03× faster |
| nanmax | 3 elements, finite/NaN | 1,664.0 | 110.0 | 15.13× faster |
| Arguments: std correction | 8 × 3, float64 | 5,570.1 | 360.0 | 15.47× faster |
| Arguments: unique options | 8 elements | 8,765.1 | 565.0 | 15.51× faster |
| Array protocol: contains | 3 int64 elements | 1,005.8 | 64.7 | 15.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,915.0 | 375.0 | 15.77× faster |
| nanmin | 3 elements, finite/NaN | 1,735.5 | 109.5 | 15.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,570.1 | 350.0 | 15.91× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,270.1 | 320.0 | 16.47× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,000.2 | 1,560.0 | 16.67× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,205.2 | 1,570.0 | 16.69× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,600.2 | 1,545.0 | 17.22× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,450.2 | 1,530.0 | 17.29× faster |
| unique | 1,024 elements | 8,572.0 | 427.4 | 20.06× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,175.2 | 800.0 | 20.22× faster |
| unique | 3 elements | 5,300.0 | 209.4 | 25.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,440.1 | 655.0 | 29.68× faster |
| unique: axis=0, return counts | 512 × 2 | 134,251.1 | 4,295.1 | 31.26× faster |
| isclose | 3 elements | 8,386.6 | 268.0 | 31.29× faster |
| std | 3 elements | 5,122.5 | 159.5 | 32.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,831.2 | 4,600.0 | 32.14× faster |
| unique: axis=0, return index | 8 × 2 | 16,010.1 | 480.0 | 33.35× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,050.2 | 620.0 | 35.56× faster |
| unique: axis=0, return index | 512 × 2 | 139,676.2 | 3,870.0 | 36.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,246.5 | 4,990.0 | 37.52× faster |
| unique: axis=0, return counts | 8 × 2 | 18,095.1 | 480.0 | 37.70× faster |
| var | 3 elements | 4,841.5 | 115.0 | 42.10× faster |
| allclose | 3 elements | 9,547.1 | 153.0 | 62.40× faster |
| 3D vector cross product | pre-existing rows | 11,026.6 | 96.2 | 114.62× faster |
| cross | 3 elements | 11,078.6 | 90.7 | 122.15× faster |
| Array protocol: repr | 3 int64 elements | 13,138.6 | 103.0 | 127.56× faster |
| coplanar | 4 points | 14,157.1 | 53.0 | 267.12× faster |
| coplanar | 1,024 points | 711,457.5 | 981.0 | 725.24× faster |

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
