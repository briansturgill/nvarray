# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.59× faster** · Average nvarray vs NumPy: **4.14× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 86,384.5 | 86,752.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 56.2 | 56.2 | same speed |
| Array method: tolist | 3 elements | 127.8 | 126.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 55.2 | 53.5 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 210.4 | 202.4 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,223.0 | 15,540.0 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 96.6 | 87.5 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,362.5 | 64,555.5 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,571.0 | 67,490.0 | 1.12× faster |
| Array method: reshape | 1,024 elements | 166.3 | 148.4 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,384.1 | 1,230.2 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 268.8 | 237.8 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,215.2 | 1,074.3 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.0 | 194.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,684.0 | 50,648.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 183.0 | 160.5 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 186.0 | 159.5 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.0 | 123.0 | 1.20× faster |
| empty | 1,024 elements | 141.3 | 113.4 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 206.8 | 161.2 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 113.2 | 88.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 113.1 | 87.9 | 1.29× faster |
| nvarray | 3 elements | 135.2 | 103.5 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| Array method: reshape | 3 elements | 167.3 | 127.4 | 1.31× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 450.0 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,350.0 | 1,005.0 | 1.34× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| minimum | 1,024 elements | 433.9 | 314.4 | 1.38× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 740.0 | 535.0 | 1.38× faster |
| flip | 3 elements | 345.0 | 246.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| maximum | 1,024 elements | 466.6 | 333.2 | 1.40× faster |
| empty | 3 elements | 123.5 | 88.1 | 1.40× faster |
| count nonzero | 1,024 elements | 507.0 | 361.0 | 1.40× faster |
| zeros | 3 elements | 128.5 | 91.4 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,600.0 | 1.41× faster |
| add | 1,024 elements | 455.8 | 323.1 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,445.0 | 5,240.0 | 1.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| multiply | 1,024 elements | 457.5 | 319.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| flip | 1,024 elements | 354.0 | 245.5 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,520.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 500.0 | 1.46× faster |
| nvarray | 1,024 elements | 213.0 | 145.8 | 1.46× faster |
| isinf | 1,024 elements | 364.0 | 249.0 | 1.46× faster |
| isnan | 1,024 elements | 367.0 | 249.0 | 1.47× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| greater equal | 1,024 elements | 402.4 | 272.0 | 1.48× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 270.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,970.4 | 2,003.9 | 1.48× faster |
| bincount | 3 elements | 241.0 | 162.0 | 1.49× faster |
| mod | 3 elements | 248.2 | 166.7 | 1.49× faster |
| array | 3 elements | 216.9 | 145.4 | 1.49× faster |
| arcsin | 1,024 elements | 4,039.5 | 2,698.0 | 1.50× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,245.4 | 831.8 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,320.0 | 1.50× faster |
| sqrt | 1,024 elements | 598.1 | 397.5 | 1.50× faster |
| random.seed | seed value | 1,430.5 | 950.5 | 1.50× faster |
| Array method: astype | 1,024 elements | 456.1 | 301.1 | 1.51× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 620.0 | 1.52× faster |
| integer less | 1,024 elements, int64 | 392.4 | 257.7 | 1.52× faster |
| remainder | 3 elements | 251.8 | 165.2 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 396.6 | 260.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 4,655.0 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 398.2 | 259.4 | 1.54× faster |
| integer subtract | 1,024 elements, int64 | 490.5 | 319.4 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| float64 | scalar 1,024 | 123.5 | 80.0 | 1.54× faster |
| power | 1,024 elements | 6,848.0 | 4,432.6 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 399.5 | 258.4 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,815.0 | 3,760.0 | 1.55× faster |
| equal | 1,024 elements | 401.2 | 258.9 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,215.0 | 4,000.0 | 1.55× faster |
| var | 3 elements | 5,179.0 | 3,331.0 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| deg2rad | 3 elements | 215.4 | 138.4 | 1.56× faster |
| radians | 3 elements | 226.0 | 145.2 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 610.0 | 1.56× faster |
| arctan | 1,024 elements | 3,397.5 | 2,180.5 | 1.56× faster |
| Array method: copy | 3 elements | 171.1 | 109.8 | 1.56× faster |
| less equal | 1,024 elements | 423.2 | 271.3 | 1.56× faster |
| random.rand | 1,024 elements | 3,856.5 | 2,468.5 | 1.56× faster |
| integer operator.greater | 1,024 elements, int64 | 427.0 | 273.3 | 1.56× faster |
| less | 1,024 elements | 424.6 | 271.2 | 1.57× faster |
| greater | 1,024 elements | 404.3 | 257.8 | 1.57× faster |
| Array method: flatten | 3 elements | 182.7 | 116.3 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,870.0 | 2,460.0 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 645.0 | 410.0 | 1.57× faster |
| Array method: copy | 1,024 elements | 321.0 | 204.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| pow | 1,024 elements | 7,091.1 | 4,490.0 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,145.0 | 1.58× faster |
| Array method: all | 1,024 elements | 817.9 | 517.1 | 1.58× faster |
| fmax | 1,024 elements | 447.0 | 282.5 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| integer operator.greater equal | 1,024 elements, int64 | 418.6 | 263.9 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,300.0 | 1.59× faster |
| indices | 32 × 32 | 2,368.0 | 1,489.5 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| iterable | 3 elements | 111.5 | 70.0 | 1.59× faster |
| integer not equal | 1,024 elements, int64 | 436.2 | 273.7 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,805.0 | 3,640.0 | 1.59× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 487.9 | 305.7 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| fmin | 1,024 elements | 451.5 | 281.5 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 412.5 | 257.1 | 1.60× faster |
| floor divide | 1,024 elements | 4,833.1 | 3,008.5 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| iterable | 1,024 elements | 112.5 | 70.0 | 1.61× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| where(condition): 2d | 8 × 2 | 485.0 | 300.0 | 1.62× faster |
| var | 1,024 elements | 6,004.5 | 3,695.5 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,200.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 424.9 | 261.4 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,950.0 | 1.63× faster |
| bitwise and | 1,024 elements | 469.8 | 288.3 | 1.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,205.0 | 9,330.0 | 1.63× faster |
| around.decimals | 1,024 elements | 2,175.0 | 1,330.5 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| round.decimals | 1,024 elements | 2,200.0 | 1,341.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,285.0 | 9,280.0 | 1.65× faster |
| divide | 3 elements | 239.8 | 145.3 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 439.7 | 266.2 | 1.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,450.0 | 9,350.0 | 1.65× faster |
| take | 1,024 elements | 1,346.5 | 814.5 | 1.65× faster |
| Output reuse: isfinite | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| sin out | 8 elements | 315.0 | 190.0 | 1.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| operator.xor | 1,024 elements | 486.0 | 292.7 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| integer multiply | 1,024 elements, int64 | 621.8 | 374.3 | 1.66× faster |
| trunc | 3 elements | 238.5 | 143.5 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| bitwise or | 1,024 elements | 512.3 | 307.1 | 1.67× faster |
| fromiter | 3 elements | 439.0 | 262.5 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,850.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,290.0 | 4,350.0 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.4 | 302.7 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| bitwise xor | 1,024 elements | 486.4 | 289.5 | 1.68× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,289.2 | 2,552.8 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| logical or | 1,024 elements | 745.0 | 442.3 | 1.68× faster |
| arcsinh | 1,024 elements | 6,843.5 | 4,051.5 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,800.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 343.2 | 202.7 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.5 | 129.6 | 1.69× faster |
| fmin.different | 1,024 elements | 420.5 | 248.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,500.0 | 5,600.0 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 730.0 | 1.70× faster |
| signbit | 1,024 elements | 333.0 | 196.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| not equal | 1,024 elements | 446.8 | 261.1 | 1.71× faster |
| degrees | 3 elements | 221.4 | 129.2 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 350.0 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 490.0 | 1.71× faster |
| floor divide | 3 elements | 248.8 | 145.1 | 1.71× faster |
| isfinite | 1,024 elements | 362.0 | 211.0 | 1.72× faster |
| trunc | 1,024 elements | 383.5 | 223.5 | 1.72× faster |
| fabs | 3 elements | 239.5 | 139.5 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,637.0 | 1,535.1 | 1.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,700.0 | 1.72× faster |
| fmax | 3 elements | 268.5 | 156.0 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 477.1 | 276.5 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,130.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 185.0 | 1.73× faster |
| integer subtract | 3 elements, int64 | 240.2 | 138.7 | 1.73× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 750.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| integer add | 1,024 elements, int64 | 456.5 | 262.5 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| integer add | 3 elements, int64 | 253.2 | 144.2 | 1.76× faster |
| fmin | 3 elements | 268.5 | 152.5 | 1.76× faster |
| rad2deg | 3 elements | 228.0 | 129.4 | 1.76× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| logical and | 1,024 elements | 752.1 | 425.4 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,950.0 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 740.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 5,500.0 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,600.0 | 1.77× faster |
| true divide | 1,024 elements | 461.9 | 260.4 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.2 | 260.2 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| rint | 1,024 elements | 378.0 | 212.5 | 1.78× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| divide | 1,024 elements | 483.4 | 271.0 | 1.78× faster |
| concatenate | 1,024 elements | 701.5 | 392.5 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| square | 1,024 elements | 383.0 | 214.0 | 1.79× faster |
| ndim | 3 elements | 159.5 | 89.0 | 1.79× faster |
| true divide | 3 elements | 250.1 | 139.4 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: square | 512 × 3, float64 | 505.0 | 280.0 | 1.80× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 525.7 | 289.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 330.0 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 275.0 | 1.82× faster |
| integer operator.multiply | 1,024 elements, int64 | 680.0 | 373.8 | 1.82× faster |
| subtract | 1,024 elements | 437.1 | 240.2 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 422.0 | 231.9 | 1.82× faster |
| copy | 1,024 elements | 444.5 | 244.0 | 1.82× faster |
| ndim | 1,024 elements | 160.5 | 88.0 | 1.82× faster |
| Output reuse: exp | 512 × 3, float64 | 4,615.0 | 2,530.0 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 365.0 | 200.0 | 1.83× faster |
| integer floor divide | 3 elements, int64 | 239.0 | 130.9 | 1.83× faster |
| Array method: astype | 3 elements | 224.2 | 122.7 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 6,100.0 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 423.6 | 231.7 | 1.83× faster |
| sinh | 3 elements | 250.5 | 137.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| arcsinh | 3 elements | 255.5 | 138.5 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| concatenate | 3 elements | 391.5 | 212.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 5,900.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 970.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 6,400.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 6,400.0 | 1.86× faster |
| rint | 3 elements | 233.5 | 125.5 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 820.0 | 1.87× faster |
| empty like | 3 elements | 211.0 | 113.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 455.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| logical xor | 3 elements | 255.0 | 136.3 | 1.87× faster |
| log10 | 3 elements | 246.5 | 131.5 | 1.87× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 1,214.7 | 645.1 | 1.88× faster |
| logical not | 1,024 elements | 683.8 | 363.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 6,200.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| logical or | 3 elements | 245.0 | 129.7 | 1.89× faster |
| unique: return counts | 512 elements | 7,240.0 | 3,830.0 | 1.89× faster |
| integer divmod | 3 elements, int64 | 539.2 | 285.2 | 1.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,400.0 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 640.0 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 487.9 | 258.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,880.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,650.0 | 6,150.0 | 1.89× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 195.0 | 1.90× faster |
| integer true divide | 1,024 elements, int64 | 1,225.9 | 645.6 | 1.90× faster |
| arctan2 | 3 elements | 270.5 | 142.4 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,800.0 | 6,200.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| integer multiply | 3 elements, int64 | 255.1 | 134.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| in-place bitwise xor | 1,024 elements | 1,050.0 | 550.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| integer pow | 3 elements, int64 | 238.9 | 125.0 | 1.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,800.0 | 1.91× faster |
| frombuffer.writable | 3 elements | 183.0 | 95.5 | 1.92× faster |
| Array method: min | 1,024 elements | 474.7 | 247.7 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| log1p | 3 elements | 244.5 | 127.5 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| Arguments: take clip | 512 × 3, float64 | 1,960.0 | 1,020.0 | 1.92× faster |
| random.uniform | 1,024 elements | 4,820.0 | 2,502.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 230.5 | 119.5 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,700.0 | 1.93× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 500.0 | 1.93× faster |
| integer power | 3 elements, int64 | 239.3 | 123.9 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| log | 3 elements | 237.0 | 122.5 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 6,200.0 | 1.94× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 95.0 | 1.94× faster |
| arcsin | 3 elements | 246.0 | 127.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| empty like | 1,024 elements | 228.0 | 117.5 | 1.94× faster |
| expm1 | 1,024 elements | 3,892.0 | 2,004.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,600.0 | 1.95× faster |
| signbit | 3 elements | 238.5 | 122.5 | 1.95× faster |
| square | 3 elements | 240.5 | 123.5 | 1.95× faster |
| operator.divmod | 3 elements | 598.8 | 307.4 | 1.95× faster |
| exp | 1,024 elements | 3,195.0 | 1,640.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 5,950.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| isinf | 3 elements | 241.5 | 123.5 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 490.0 | 1.96× faster |
| expm1 | 3 elements | 246.0 | 125.5 | 1.96× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,115.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,300.0 | 4,230.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 6,000.0 | 1.97× faster |
| arctan | 3 elements | 241.0 | 122.5 | 1.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| Output reuse: square | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| floor | 1,024 elements | 375.0 | 190.1 | 1.97× faster |
| sign | 1,024 elements | 739.8 | 375.0 | 1.97× faster |
| absolute | 1,024 elements | 376.5 | 190.7 | 1.97× faster |
| integer negative | 1,024 elements, int64 | 376.9 | 190.9 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 395.0 | 1.97× faster |
| integer operator.remainder | 3 elements, int64 | 270.5 | 136.5 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 6,150.0 | 1.98× faster |
| log1p | 1,024 elements | 4,961.0 | 2,499.0 | 1.99× faster |
| exp | 3 elements | 240.5 | 121.0 | 1.99× faster |
| copy | 3 elements | 296.5 | 149.0 | 1.99× faster |
| integer operator.subtract | 3 elements, int64 | 266.5 | 133.9 | 1.99× faster |
| 3D vector component-wise division | pre-existing rows | 271.6 | 136.2 | 1.99× faster |
| logical not | 3 elements | 217.9 | 109.2 | 2.00× faster |
| fmin.different | 3 elements | 240.5 | 120.5 | 2.00× faster |
| left shift | 3 elements | 241.5 | 120.9 | 2.00× faster |
| integer operator.multiply | 3 elements, int64 | 269.9 | 135.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 450.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.5 | 187.0 | 2.00× faster |
| log2 | 3 elements | 246.0 | 122.5 | 2.01× faster |
| Array method: max | 1,024 elements | 474.3 | 235.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,947.3 | 1,955.0 | 2.02× faster |
| abs | 1,024 elements | 384.2 | 189.7 | 2.03× faster |
| 2D vector component-wise division | pre-existing rows | 281.4 | 138.8 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,750.0 | 2.03× faster |
| negative | 1,024 elements | 385.2 | 189.6 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: sqrt | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Output reuse: invert | 8 × 3, int64 | 305.0 | 150.0 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,340.0 | 1,150.0 | 2.03× faster |
| sin | 3 elements | 220.0 | 108.0 | 2.04× faster |
| right shift | 1,024 elements | 552.7 | 271.3 | 2.04× faster |
| column stack | 1,024 elements | 1,702.0 | 834.5 | 2.04× faster |
| arccos | 3 elements | 219.5 | 107.4 | 2.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 1,000.0 | 2.05× faster |
| positive | 3 elements | 217.1 | 105.9 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,900.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| cos | 3 elements | 218.9 | 106.6 | 2.05× faster |
| bitwise or | 3 elements | 246.8 | 120.0 | 2.06× faster |
| isfinite | 3 elements | 254.0 | 123.5 | 2.06× faster |
| isnan | 3 elements | 250.0 | 121.5 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,200.0 | 2.06× faster |
| logical and | 3 elements | 249.0 | 121.0 | 2.06× faster |
| integer mod | 3 elements, int64 | 243.6 | 118.0 | 2.06× faster |
| hypot | 3 elements | 256.0 | 124.0 | 2.06× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 155.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| integer less equal | 3 elements, int64 | 240.4 | 116.3 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,900.0 | 2.07× faster |
| right shift | 3 elements | 257.0 | 123.8 | 2.08× faster |
| less | 3 elements | 250.3 | 120.4 | 2.08× faster |
| Output reuse: arccos | 8 × 3, float64 | 395.0 | 190.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| integer negative | 3 elements, int64 | 216.0 | 103.6 | 2.08× faster |
| tan | 3 elements | 226.6 | 108.6 | 2.09× faster |
| left shift | 1,024 elements | 501.9 | 240.5 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 395.2 | 189.3 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer less | 3 elements, int64 | 254.1 | 121.3 | 2.09× faster |
| integer remainder | 3 elements, int64 | 243.8 | 116.3 | 2.10× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 510.0 | 2.10× faster |
| bitwise and | 3 elements | 247.2 | 117.8 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| integer greater equal | 3 elements, int64 | 242.3 | 115.3 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,600.0 | 760.0 | 2.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 4,800.0 | 2.11× faster |
| integer equal | 3 elements, int64 | 253.6 | 120.1 | 2.11× faster |
| ceil | 1,024 elements | 381.2 | 180.0 | 2.12× faster |
| integer not equal | 3 elements, int64 | 243.2 | 114.8 | 2.12× faster |
| bitwise invert | 3 elements | 220.9 | 104.1 | 2.12× faster |
| integer greater | 3 elements, int64 | 241.3 | 113.6 | 2.12× faster |
| sqrt | 3 elements | 209.5 | 98.6 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 261.4 | 123.0 | 2.13× faster |
| less equal | 3 elements | 260.3 | 122.2 | 2.13× faster |
| tan | 1,024 elements | 4,722.3 | 2,213.9 | 2.13× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer operator.add | 3 elements, int64 | 281.1 | 131.6 | 2.14× faster |
| isscalar | 1,024 elements | 530.0 | 248.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| bitwise xor | 3 elements | 253.3 | 118.4 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| integer minimum | 3 elements, int64 | 238.9 | 111.6 | 2.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,520.0 | 710.0 | 2.14× faster |
| isscalar | 3 elements | 531.5 | 247.5 | 2.15× faster |
| size | 3 elements | 196.5 | 91.5 | 2.15× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| not equal | 3 elements | 248.3 | 115.4 | 2.15× faster |
| integer positive | 3 elements, int64 | 217.8 | 101.2 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| bitwise not | 3 elements | 213.3 | 99.0 | 2.15× faster |
| equal | 3 elements | 247.9 | 114.8 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| integer maximum | 3 elements, int64 | 237.9 | 110.1 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 185.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| greater | 3 elements | 247.6 | 114.2 | 2.17× faster |
| maximum | 3 elements | 243.8 | 112.4 | 2.17× faster |
| copysign | 1,024 elements | 703.0 | 324.0 | 2.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.8 | 125.2 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,690.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,150.0 | 2.17× faster |
| size | 1,024 elements | 199.0 | 91.5 | 2.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,845.0 | 1,305.0 | 2.18× faster |
| sign | 3 elements | 221.8 | 101.6 | 2.18× faster |
| operator.floordiv | 3 elements | 277.9 | 126.9 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,350.0 | 6,050.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 145.0 | 2.21× faster |
| greater equal | 3 elements | 256.0 | 115.8 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 4,400.0 | 2.22× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| operator.right shift | 1,024 elements | 598.2 | 269.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| interp.periodic | 1,024 elements | 24,853.0 | 11,150.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 4,700.0 | 2.23× faster |
| negative | 3 elements | 217.2 | 97.2 | 2.23× faster |
| integer abs | 3 elements, int64 | 217.2 | 97.0 | 2.24× faster |
| operator.left shift | 3 elements | 269.0 | 120.1 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| minimum | 3 elements | 247.7 | 110.4 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.0 | 490.0 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 5,300.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer absolute | 1,024 elements, int64 | 462.5 | 205.1 | 2.25× faster |
| operator.xor | 3 elements | 267.0 | 118.4 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,300.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,435.0 | 2,850.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,200.0 | 2.26× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 190.0 | 2.26× faster |
| copysign | 3 elements | 257.0 | 113.5 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.0 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 680.0 | 300.0 | 2.27× faster |
| invert | 3 elements | 226.0 | 99.3 | 2.28× faster |
| abs | 3 elements | 223.3 | 98.1 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,400.0 | 3,250.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 900.0 | 2.28× faster |
| integer absolute | 3 elements, int64 | 223.9 | 98.1 | 2.28× faster |
| vstack | 1,024 elements | 1,609.5 | 705.0 | 2.28× faster |
| atleast 1d | 3 elements | 203.5 | 89.0 | 2.29× faster |
| operator.divmod | 1,024 elements | 1,910.8 | 835.2 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| atleast 1d | 1,024 elements | 204.0 | 89.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 265.3 | 115.6 | 2.29× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.3 | 119.4 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 443.2 | 192.7 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,390.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| atleast 2d | 3 elements | 372.5 | 161.0 | 2.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,100.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| absolute | 3 elements | 217.3 | 93.6 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 270.5 | 116.2 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 270.5 | 116.2 | 2.33× faster |
| arange | 3 elements | 275.0 | 118.1 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 457.0 | 196.2 | 2.33× faster |
| bitwise not | 1,024 elements | 444.2 | 190.5 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,725.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| operator.right shift | 3 elements | 302.7 | 129.6 | 2.34× faster |
| integer operator.greater | 3 elements, int64 | 267.9 | 114.7 | 2.34× faster |
| atleast 2d | 1,024 elements | 376.0 | 160.5 | 2.34× faster |
| pow | 3 elements | 267.8 | 114.2 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 218.7 | 93.2 | 2.35× faster |
| divmod | 1,024 elements | 5,248.9 | 2,236.7 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,000.0 | 2.35× faster |
| column stack | 3 elements | 1,143.5 | 486.0 | 2.35× faster |
| arccos | 1,024 elements | 4,276.1 | 1,817.2 | 2.35× faster |
| unravel index | 3 elements | 504.5 | 214.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| reshape | 1,024 elements | 513.5 | 216.5 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 400.0 | 2.38× faster |
| invert | 1,024 elements | 441.7 | 185.8 | 2.38× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 440.1 | 184.6 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 458.9 | 192.2 | 2.39× faster |
| 2D vector unary plus | pre-existing rows | 243.9 | 102.1 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 3D vector unary plus | pre-existing rows | 246.3 | 103.1 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 220.1 | 92.0 | 2.39× faster |
| operator.left shift | 1,024 elements | 565.1 | 235.8 | 2.40× faster |
| ceil | 3 elements | 222.0 | 92.6 | 2.40× faster |
| integer operator.positive | 3 elements, int64 | 236.1 | 98.4 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.0 | 4,100.0 | 2.40× faster |
| result type | 1,024 elements | 174.6 | 72.6 | 2.40× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 245.0 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 280.2 | 116.2 | 2.41× faster |
| floor | 3 elements | 223.3 | 92.6 | 2.41× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 479.4 | 198.6 | 2.41× faster |
| power | 3 elements | 266.1 | 110.2 | 2.41× faster |
| add | 3 elements | 249.2 | 103.2 | 2.41× faster |
| Array method: max | 3 elements | 384.0 | 159.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 236.7 | 98.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.invert | 3 elements, int64 | 237.6 | 98.3 | 2.42× faster |
| searchsorted | 1,024 elements | 9,086.0 | 3,757.0 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 279.0 | 115.2 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| integer floor divide | 1,024 elements, int64 | 1,180.8 | 487.4 | 2.42× faster |
| result type | 3 elements | 175.7 | 72.3 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,200.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| nonzero | 3 elements | 413.0 | 169.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| diag | 32 elements | 945.0 | 386.5 | 2.45× faster |
| repeat | 1,024 elements | 1,857.5 | 758.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,200.0 | 2.46× faster |
| integer operator.absolute | 3 elements, int64 | 237.2 | 96.4 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| vstack | 3 elements | 1,249.0 | 506.5 | 2.47× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,140.0 | 2.47× faster |
| Array method: min | 3 elements | 358.5 | 145.1 | 2.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,140.0 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,800.0 | 3,150.0 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 456.2 | 183.8 | 2.48× faster |
| integer divmod | 1,024 elements, int64 | 1,903.1 | 765.7 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,530.0 | 1,420.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,100.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,900.0 | 2.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,850.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 4,250.0 | 2.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 420.0 | 2.52× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| hypot | 1,024 elements | 4,376.3 | 1,729.2 | 2.53× faster |
| frombuffer | 3 elements | 219.0 | 86.5 | 2.53× faster |
| frombuffer | 1,024 elements | 219.0 | 86.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| full | 1,024 elements | 716.5 | 282.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,095.0 | 430.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| array equiv | 1,024 elements | 1,288.0 | 505.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,700.0 | 2.55× faster |
| Array method: prod | 3 elements | 447.0 | 175.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,809.0 | 707.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 480.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,100.0 | 1,600.0 | 2.56× faster |
| round.decimals | 3 elements | 1,608.0 | 626.5 | 2.57× faster |
| around.decimals | 3 elements | 1,607.0 | 625.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| diag | 3 elements | 749.5 | 291.0 | 2.58× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 330.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 1,300.0 | 2.58× faster |
| array equal | 1,024 elements | 1,069.5 | 415.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,000.0 | 3,100.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,655.0 | 640.0 | 2.59× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,150.0 | 1,600.0 | 2.59× faster |
| bool | scalar 3 | 184.5 | 71.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| operator.floordiv | 1,024 elements | 1,284.3 | 493.3 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,600.0 | 2.61× faster |
| 3D vector negation | pre-existing rows | 242.5 | 92.8 | 2.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 700.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| 2D vector negation | pre-existing rows | 241.4 | 92.2 | 2.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.0 | 108.0 | 2.62× faster |
| sinh | 1,024 elements | 6,484.0 | 2,471.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| subtract | 3 elements | 244.0 | 92.9 | 2.63× faster |
| log | 1,024 elements | 3,650.0 | 1,389.0 | 2.63× faster |
| log2 | 1,024 elements | 3,642.5 | 1,385.5 | 2.63× faster |
| shape | 1,024 elements | 183.0 | 69.5 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,690.0 | 640.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| shape | 3 elements | 181.5 | 68.5 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 505.0 | 190.0 | 2.66× faster |
| multiply | 3 elements | 248.0 | 93.3 | 2.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 820.0 | 2.66× faster |
| bool | scalar 1,024 | 189.0 | 71.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,250.0 | 4,600.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place mod | 3 elements | 800.0 | 300.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 680.0 | 2.68× faster |
| cos | 1,024 elements | 4,338.2 | 1,620.8 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 885.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,930.0 | 6,690.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,800.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.0 | 4,600.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,460.0 | 2.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 470.0 | 2.70× faster |
| reshape | 3 elements | 529.0 | 195.5 | 2.71× faster |
| transpose | 1 × 3 | 308.5 | 114.0 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 310.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 800.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 840.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| sin out | 512 elements | 2,250.0 | 825.0 | 2.73× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,200.0 | 440.0 | 2.73× faster |
| transpose | 16 × 64 | 311.0 | 114.0 | 2.73× faster |
| Arguments: unique equal nan | 512 elements | 7,375.0 | 2,700.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,100.0 | 2.73× faster |
| sin | 1,024 elements | 3,920.9 | 1,435.2 | 2.73× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 390.8 | 142.7 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,560.0 | 2.74× faster |
| arctan2 | 1,024 elements | 8,416.1 | 3,064.5 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,005.0 | 730.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,130.0 | 2.75× faster |
| Array method: any | 3 elements | 719.0 | 261.0 | 2.75× faster |
| eye | 2 × 2 | 752.5 | 272.5 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: less | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| eye | 32 × 32 | 1,018.0 | 366.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,250.0 | 4,400.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| divmod | 3 elements | 544.2 | 195.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| diagonal | 32 × 32 | 531.5 | 189.5 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,100.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| array equiv | 3 elements | 1,018.5 | 362.5 | 2.81× faster |
| full like | 1,024 elements | 854.5 | 304.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| outer | 1,024 elements | 6,416.0 | 2,278.5 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| diagonal | 1 × 3 | 536.0 | 190.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| ones | 1,024 elements | 809.8 | 285.5 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 795.0 | 280.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| normalize | 1,024 elements | 1,836.4 | 642.8 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 570.5 | 199.5 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D vector addition | pre-existing rows | 266.8 | 92.4 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| count nonzero | 3 elements | 218.5 | 75.5 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 155.0 | 2.90× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,005.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 268.5 | 92.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 570.0 | 2.93× faster |
| all | 1,024 elements | 1,326.8 | 452.8 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,300.0 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 760.0 | 2.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,809.5 | 612.5 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Array method: sum | 1,024 elements | 498.9 | 168.6 | 2.96× faster |
| stack | 1,024 elements | 1,846.5 | 622.1 | 2.97× faster |
| Arguments: interp period | 512 elements | 9,505.0 | 3,190.0 | 2.98× faster |
| 3D vector addition | pre-existing rows | 278.7 | 93.4 | 2.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 5,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 280.0 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 470.0 | 3.00× faster |
| arange | 1,024 elements | 625.3 | 208.3 | 3.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,835.0 | 610.0 | 3.01× faster |
| Array protocol: iter | 3 int64 elements | 444.7 | 147.7 | 3.01× faster |
| logical xor | 1,024 elements | 910.6 | 302.3 | 3.01× faster |
| Output reuse: positive | 512 × 3, float64 | 845.0 | 280.0 | 3.02× faster |
| intp | scalar 3 | 213.5 | 70.5 | 3.03× faster |
| Output reuse: sum | 512 × 3, float64 | 5,180.0 | 1,710.0 | 3.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.2 | 92.1 | 3.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 280.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| isneginf | 1,024 elements | 1,109.5 | 364.5 | 3.04× faster |
| array equal | 3 elements | 839.0 | 275.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| trace | 32 × 32 | 766.5 | 250.5 | 3.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| fliplr | 3 elements | 274.5 | 89.5 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.0 | 5,000.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| squeeze | 1 × 3 | 233.5 | 76.0 | 3.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,516.4 | 492.9 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 325.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| intp | scalar 1,024 | 214.5 | 69.5 | 3.09× faster |
| 3D vector subtraction | pre-existing rows | 292.0 | 94.6 | 3.09× faster |
| positive | 1,024 elements | 607.0 | 196.5 | 3.09× faster |
| int64 | scalar 1,024 | 218.0 | 70.5 | 3.09× faster |
| integer pow | 1,024 elements, int64 | 1,492.5 | 481.6 | 3.10× faster |
| Output reuse: not equal | 8 × 3, float64 | 465.0 | 150.0 | 3.10× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 490.0 | 3.10× faster |
| integer power | 1,024 elements, int64 | 1,480.5 | 476.9 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,800.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| ix  | 1,024 elements | 1,644.5 | 526.2 | 3.13× faster |
| 2D vector subtraction | pre-existing rows | 290.1 | 92.7 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| int64 | scalar 3 | 218.0 | 69.5 | 3.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| fliplr | 1,024 elements | 277.0 | 88.0 | 3.15× faster |
| trace | 1 × 3 | 756.0 | 240.0 | 3.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,388.4 | 440.7 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 4,800.0 | 3.18× faster |
| Output reuse: std | 512 × 3, float64 | 15,560.0 | 4,895.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 413.5 | 130.0 | 3.18× faster |
| random.randint | 1,024 elements | 8,731.5 | 2,743.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,575.0 | 2,365.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| argmax | 1,024 elements | 1,042.0 | 323.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,010.0 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,260.0 | 700.0 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 635.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 18,495.0 | 5,700.8 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 421.0 | 129.5 | 3.25× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,255.0 | 385.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| matmul | 3 elements | 474.2 | 144.9 | 3.27× faster |
| integer remainder | 1,024 elements, int64 | 1,614.4 | 492.7 | 3.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 650.0 | 3.28× faster |
| stack | 3 elements | 1,414.5 | 430.8 | 3.28× faster |
| random.rand | 3 elements | 428.5 | 130.5 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 625.0 | 190.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.5 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 522.6 | 158.2 | 3.30× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,280.0 | 690.0 | 3.30× faster |
| Arguments: std correction | 512 × 3, float64 | 16,480.0 | 4,980.0 | 3.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| nanmax | 1,024 elements, finite/NaN | 2,147.5 | 646.5 | 3.32× faster |
| broadcast arrays | 1,024 elements | 907.0 | 273.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,425.0 | 4,910.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.0 | 2,110.0 | 3.36× faster |
| Array method: sum | 3 elements | 352.8 | 104.9 | 3.36× faster |
| broadcast arrays | 3 elements | 916.5 | 272.5 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,055.0 | 610.0 | 3.37× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,700.0 | 4,955.0 | 3.37× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 270.0 | 3.37× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 270.0 | 3.37× faster |
| integer mod | 1,024 elements, int64 | 1,701.9 | 504.5 | 3.37× faster |
| flatnonzero | 3 elements | 762.5 | 226.0 | 3.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| diff | 1,024 elements | 1,594.0 | 472.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,424.8 | 1,309.4 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,671.5 | 494.0 | 3.38× faster |
| Array method: any | 1,024 elements | 881.0 | 260.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,050.0 | 3.41× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 520.1 | 151.9 | 3.42× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 2,025.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as right operand | 531.9 | 154.5 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| identity | 32 × 32 | 1,375.5 | 398.5 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| moveaxis | 16 × 64 | 2,011.0 | 581.5 | 3.46× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 280.0 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.2 | 147.8 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.4 | 149.1 | 3.47× faster |
| remainder | 1,024 elements | 4,869.9 | 1,403.1 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| diff | 3 elements | 1,357.5 | 390.0 | 3.48× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 350.0 | 3.49× faster |
| moveaxis | 1 × 3 | 2,044.5 | 586.0 | 3.49× faster |
| ix  | 3 elements | 1,700.3 | 486.2 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.2 | 150.1 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.0 | 152.3 | 3.51× faster |
| log10 | 1,024 elements | 5,248.5 | 1,493.5 | 3.51× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,600.0 | 3.52× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.8 | 155.7 | 3.54× faster |
| nonzero | 1,024 elements | 2,322.0 | 655.5 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.6 | 150.4 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.8 | 144.2 | 3.56× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,035.0 | 290.0 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 531.5 | 148.7 | 3.57× faster |
| where | 3 elements | 482.2 | 134.9 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 519.5 | 145.3 | 3.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 950.0 | 3.58× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| ones like | 1,024 elements | 1,023.5 | 285.5 | 3.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| ravel multi index | 3 elements | 614.0 | 171.0 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,950.0 | 1,100.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| integer true divide | 3 elements, int64 | 518.2 | 144.3 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.9 | 149.4 | 3.59× faster |
| meshgrid | two 32-element vectors | 7,921.5 | 2,202.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| linspace: dtype=int64 | 512 samples | 3,975.0 | 1,100.0 | 3.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.1 | 116.9 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 542.0 | 149.2 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| integer divide | 3 elements, int64 | 528.1 | 144.9 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 850.0 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,737.4 | 474.5 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 553.5 | 151.1 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 559.0 | 152.1 | 3.68× faster |
| linspace: dtype=bool | 512 samples | 3,575.0 | 970.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,705.0 | 1,270.0 | 3.70× faster |
| vecdot | 3 elements | 411.5 | 111.0 | 3.71× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 245.0 | 3.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| where | 1,024 elements | 1,112.8 | 299.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| identity | 2 × 2 | 1,096.0 | 294.0 | 3.73× faster |
| flatnonzero | 1,024 elements | 2,662.0 | 712.5 | 3.74× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,270.0 | 3.74× faster |
| fromiter | 1,024 elements | 13,440.5 | 3,592.0 | 3.74× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 820.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,345.0 | 1,425.0 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,335.0 | 1,420.0 | 3.76× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,220.0 | 590.0 | 3.76× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.4 | 119.9 | 3.77× faster |
| Output reuse: mean | 512 × 3, float64 | 6,455.0 | 1,710.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.5 | 900.0 | 3.78× faster |
| hstack | 1,024 elements | 1,342.2 | 355.1 | 3.78× faster |
| rollaxis | 1 × 3 | 499.0 | 132.0 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 481.0 | 127.1 | 3.78× faster |
| linalg.norm | 1,024 elements | 1,199.4 | 316.3 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,880.0 | 1,550.0 | 3.79× faster |
| isposinf | 1,024 elements | 1,377.5 | 363.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| squared distance | 1,024 elements | 1,318.2 | 346.7 | 3.80× faster |
| rollaxis | 16 × 64 | 500.0 | 131.5 | 3.80× faster |
| mod | 1,024 elements | 5,284.1 | 1,385.7 | 3.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,360.0 | 1,930.0 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| take | 3 elements | 683.5 | 179.0 | 3.82× faster |
| radians | 1,024 elements | 1,240.7 | 324.9 | 3.82× faster |
| broadcast shapes | 1,024 elements | 890.5 | 233.0 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 533.2 | 139.2 | 3.83× faster |
| broadcast shapes | 3 elements | 898.5 | 234.0 | 3.84× faster |
| 2D vector addition | existing row, tuple as left operand | 432.4 | 112.5 | 3.84× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,385.0 | 360.0 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector addition | existing row, tuple as right operand | 451.7 | 116.8 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,310.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| deg2rad | 1,024 elements | 1,248.8 | 320.2 | 3.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 440.8 | 112.8 | 3.91× faster |
| Array method: all | 3 elements | 632.7 | 161.7 | 3.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,410.0 | 360.0 | 3.92× faster |
| 3D vector addition | existing row, tuple as left operand | 445.4 | 113.4 | 3.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,380.0 | 350.0 | 3.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,860.0 | 470.0 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 447.0 | 112.8 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 1,400.0 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 439.9 | 110.5 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 431.5 | 108.2 | 3.99× faster |
| matmul | 1,024 elements | 882.4 | 221.1 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 195.0 | 4.00× faster |
| degrees | 1,024 elements | 1,242.9 | 310.0 | 4.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 457.8 | 114.0 | 4.02× faster |
| rad2deg | 1,024 elements | 1,246.3 | 309.6 | 4.03× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,695.0 | 420.0 | 4.04× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,040.0 | 7,155.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 458.6 | 112.8 | 4.07× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 370.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 453.9 | 111.2 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,150.0 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,150.0 | 4.09× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.8 | 112.9 | 4.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 435.0 | 4.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,300.0 | 7,155.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 900.0 | 4.11× faster |
| ptp | 1,024 elements | 1,543.0 | 375.0 | 4.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 800.0 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 459.6 | 111.4 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 462.3 | 111.2 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 463.9 | 110.3 | 4.21× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| full like | 3 elements | 601.0 | 142.5 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,175.1 | 6,180.0 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,850.0 | 4.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| expand dims | 1,024 elements | 1,216.5 | 286.5 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| expand dims | 3 elements | 1,218.0 | 286.0 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| broadcast to | 1,024 elements | 1,620.0 | 376.5 | 4.30× faster |
| unique: return index | 512 elements | 8,630.0 | 2,005.0 | 4.30× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,210.0 | 280.0 | 4.32× faster |
| bincount | 1,024 elements | 1,247.5 | 288.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,786.5 | 5,019.3 | 4.34× faster |
| Output reuse: var | 512 × 3, float64 | 15,110.0 | 3,480.0 | 4.34× faster |
| broadcast to | 3 elements | 1,662.0 | 381.5 | 4.36× faster |
| array split | 1,024 elements | 4,422.5 | 1,012.0 | 4.37× faster |
| around | 1,024 elements | 912.0 | 208.5 | 4.37× faster |
| cumsum | 1,024 elements | 4,441.0 | 1,013.5 | 4.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 530.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| meshgrid | two 3-element vectors | 7,193.5 | 1,630.5 | 4.41× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,030.0 | 460.0 | 4.41× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,945.0 | 1,120.0 | 4.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,205.0 | 950.0 | 4.43× faster |
| full | 3 elements | 491.5 | 111.0 | 4.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,150.0 | 4.43× faster |
| linspace: endpoint=False | 512 samples | 2,840.1 | 640.0 | 4.44× faster |
| Output reuse: amax | 512 × 3, float64 | 8,930.0 | 2,010.0 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=bool | 512 elements | 845.0 | 190.0 | 4.45× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,825.0 | 410.0 | 4.45× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,170.1 | 6,100.0 | 4.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| Output reuse: stack | 512 × 3, float64 | 4,745.0 | 1,060.0 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,265.0 | 950.0 | 4.49× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 960.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 900.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: var correction | 512 × 3, float64 | 15,950.0 | 3,540.0 | 4.51× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,830.0 | 850.0 | 4.51× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,020.0 | 670.0 | 4.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,600.0 | 1,020.0 | 4.51× faster |
| operator.matmul | 3 elements | 437.5 | 97.0 | 4.51× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,940.0 | 3,515.0 | 4.53× faster |
| array split | 3 elements | 3,818.0 | 841.5 | 4.54× faster |
| split | 1,024 elements | 4,961.5 | 1,088.5 | 4.56× faster |
| vecdot | 1,024 elements | 849.5 | 185.5 | 4.58× faster |
| repeat | 3 elements | 639.0 | 139.0 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 340.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,185.0 | 1,120.0 | 4.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 365.0 | 4.63× faster |
| clip | 1,024 elements | 1,746.9 | 375.8 | 4.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| split | 3 elements | 4,353.0 | 930.0 | 4.68× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 430.0 | 4.70× faster |
| argwhere | 1,024 elements | 3,660.2 | 777.8 | 4.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,300.0 | 2,400.0 | 4.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 690.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| prod | 1,024 elements | 2,182.0 | 461.5 | 4.73× faster |
| distance | 1,024 elements | 1,752.1 | 369.3 | 4.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| dot | 3 elements | 345.8 | 72.8 | 4.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,100.0 | 4.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| interp | 3 elements | 570.0 | 119.5 | 4.77× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,225.0 | 3,400.0 | 4.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| round | 1,024 elements | 908.7 | 189.9 | 4.79× faster |
| 3D vector dot product | pre-existing rows | 353.6 | 73.7 | 4.80× faster |
| interp.unordered | 3 elements | 579.0 | 120.5 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 800.0 | 4.81× faster |
| interp | 1,024 elements | 3,342.0 | 693.5 | 4.82× faster |
| 2D vector dot product | pre-existing rows | 352.1 | 72.9 | 4.83× faster |
| Array protocol: iter | 1,024 int64 elements | 23,844.0 | 4,933.8 | 4.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| operator.matmul | 1,024 elements | 866.0 | 176.0 | 4.92× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 470.0 | 4.94× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 370.0 | 4.95× faster |
| array | 1,024 elements | 18,879.0 | 3,816.2 | 4.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 210.0 | 4.95× faster |
| 2D vector cross product | pre-existing rows | 359.2 | 72.5 | 4.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,400.0 | 2,300.0 | 4.96× faster |
| determinant | 32 × 32 | 6,248.8 | 1,257.7 | 4.97× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,370.0 | 475.0 | 4.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| dot | 1,024 elements | 781.5 | 156.0 | 5.01× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,915.0 | 980.0 | 5.02× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,610.0 | 520.0 | 5.02× faster |
| inner | 1,024 elements | 886.0 | 176.5 | 5.02× faster |
| inner | 3 elements | 459.0 | 91.0 | 5.04× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| Array method: mean | 1,024 elements | 1,599.5 | 313.0 | 5.11× faster |
| amax | 1,024 elements | 1,044.8 | 204.2 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,160.0 | 610.0 | 5.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,705.0 | 520.0 | 5.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 365.0 | 5.21× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,005.0 | 1,710.0 | 5.27× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,850.0 | 350.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,666.6 | 1,258.2 | 5.30× faster |
| std | 1,024 elements | 5,945.0 | 1,119.5 | 5.31× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,885.0 | 540.0 | 5.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,885.0 | 350.0 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| amin | 1,024 elements | 1,055.6 | 195.2 | 5.41× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 170.0 | 5.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| squared length | 3 elements | 378.5 | 69.6 | 5.44× faster |
| Array method: mean | 3 elements | 1,465.5 | 269.0 | 5.45× faster |
| hstack | 3 elements | 908.4 | 166.6 | 5.45× faster |
| 2D vector squared length | pre-existing rows | 379.5 | 69.3 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,665.0 | 1,390.0 | 5.51× faster |
| diagflat | 32 elements | 2,549.0 | 458.0 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 3D vector squared length | pre-existing rows | 388.8 | 69.6 | 5.59× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,220.0 | 930.0 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 240.0 | 5.62× faster |
| argmin | 1,024 elements | 1,062.5 | 188.5 | 5.64× faster |
| squared length | 1,024 elements | 871.0 | 154.0 | 5.66× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,550.0 | 800.0 | 5.69× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| ones | 3 elements | 536.7 | 93.7 | 5.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,955.0 | 2,945.0 | 5.76× faster |
| Arguments: unique options | 512 elements | 16,490.0 | 2,850.0 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,739.5 | 646.0 | 5.79× faster |
| isclose | 1,024 elements | 10,247.5 | 1,763.5 | 5.81× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 180.0 | 5.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,950.0 | 5.85× faster |
| zeros like | 1,024 elements | 962.1 | 164.3 | 5.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,385.0 | 1,260.0 | 5.86× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| Output reuse: sum | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,905.0 | 480.0 | 6.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,030.0 | 500.0 | 6.06× faster |
| Array protocol: contains | 1,024 int64 elements | 1,243.6 | 205.2 | 6.06× faster |
| argmax | 3 elements | 761.0 | 125.5 | 6.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,730.0 | 450.0 | 6.07× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| around | 3 elements | 729.0 | 119.5 | 6.10× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,940.0 | 470.0 | 6.26× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 220.0 | 6.27× faster |
| Output reuse: amin | 512 × 3, float64 | 8,925.0 | 1,420.0 | 6.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,770.0 | 280.0 | 6.32× faster |
| unique: return index | 8 elements | 2,835.0 | 445.0 | 6.37× faster |
| argmin | 3 elements | 790.0 | 124.0 | 6.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.0 | 200.0 | 6.38× faster |
| outer | 3 elements | 1,095.5 | 171.0 | 6.41× faster |
| linspace: dtype=int64 | 8 samples | 3,285.0 | 510.0 | 6.44× faster |
| Output reuse: any | 8 × 3, float64 | 1,360.0 | 210.0 | 6.48× faster |
| random.uniform | 3 elements | 1,138.0 | 175.5 | 6.48× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 440.0 | 6.52× faster |
| linspace | 1,024 elements | 3,146.1 | 482.0 | 6.53× faster |
| diagflat | 3 elements | 2,283.5 | 349.5 | 6.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,500.0 | 1,760.0 | 6.53× faster |
| sum | 1,024 elements | 1,126.3 | 172.1 | 6.54× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,120.0 | 170.0 | 6.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 11,260.0 | 1,700.0 | 6.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,120.0 | 320.0 | 6.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 11,295.0 | 1,690.0 | 6.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| tile | 1,024 elements | 2,221.0 | 330.0 | 6.73× faster |
| ones like | 3 elements | 784.5 | 116.5 | 6.73× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 1,800.0 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 1,000.0 | 6.75× faster |
| searchsorted | 3 elements | 648.5 | 96.0 | 6.76× faster |
| ptp | 3 elements | 1,366.5 | 201.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,275.0 | 2,355.0 | 6.91× faster |
| round | 3 elements | 707.6 | 102.3 | 6.92× faster |
| isneginf | 3 elements | 849.0 | 122.5 | 6.93× faster |
| zeros like | 3 elements | 690.5 | 99.6 | 6.93× faster |
| argsort | 3 elements, non-monotonic | 917.5 | 132.0 | 6.95× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,360.0 | 195.0 | 6.97× faster |
| allclose | 1,024 elements | 11,502.0 | 1,644.5 | 6.99× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 470.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 440.0 | 7.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.5 | 1,000.0 | 7.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,645.0 | 4,030.0 | 7.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 250.0 | 7.12× faster |
| linspace: retstep=True | 8 samples | 2,645.0 | 370.0 | 7.15× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 30,290.0 | 4,230.0 | 7.16× faster |
| any | 3 elements | 1,182.0 | 164.5 | 7.19× faster |
| prod | 3 elements | 959.0 | 130.5 | 7.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,525.0 | 4,270.0 | 7.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,380.0 | 1,810.0 | 7.39× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 330.0 | 7.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,785.0 | 240.0 | 7.44× faster |
| cumsum | 3 elements | 1,011.0 | 134.0 | 7.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,600.0 | 7.62× faster |
| Arguments: interp period | 8 elements | 6,195.0 | 810.0 | 7.65× faster |
| 2D vector squared distance | pre-existing rows | 601.3 | 77.4 | 7.77× faster |
| nansum | 1,024 elements, finite/NaN | 4,373.5 | 562.5 | 7.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 900.0 | 7.89× faster |
| indices | 2 × 2 | 1,665.0 | 208.5 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| cumprod | 3 elements | 989.7 | 123.1 | 8.04× faster |
| 3D vector squared distance | pre-existing rows | 606.6 | 75.4 | 8.05× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,455.0 | 180.0 | 8.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,165.0 | 3,470.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,135.0 | 3,450.0 | 8.16× faster |
| interp.unordered | 1,024 elements | 47,133.0 | 5,776.5 | 8.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| mean | 1,024 elements | 1,812.0 | 219.0 | 8.27× faster |
| any | 1,024 elements | 1,366.0 | 163.5 | 8.35× faster |
| isposinf | 3 elements | 1,024.0 | 122.5 | 8.36× faster |
| amax | 3 elements | 919.7 | 110.0 | 8.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,220.0 | 3,490.0 | 8.37× faster |
| squared distance | 3 elements | 653.4 | 77.2 | 8.46× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,645.0 | 3,500.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| sum | 3 elements | 931.0 | 108.7 | 8.56× faster |
| amin | 3 elements | 966.4 | 112.5 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,520.0 | 1,100.0 | 8.65× faster |
| interp.periodic | 3 elements | 5,695.5 | 657.5 | 8.66× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 31,620.0 | 3,620.0 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| clip | 3 elements | 1,337.5 | 151.9 | 8.81× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,915.0 | 215.0 | 8.91× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 260.0 | 8.96× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 255.0 | 9.14× faster |
| fabs | 1,024 elements | 2,130.5 | 232.0 | 9.18× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| distance | 3 elements | 1,020.0 | 110.5 | 9.23× faster |
| roll | 1,024 elements | 4,545.5 | 487.5 | 9.32× faster |
| 3D vector length (norm) | pre-existing rows | 745.8 | 79.1 | 9.43× faster |
| 2D vector length (norm) | pre-existing rows | 747.2 | 79.1 | 9.45× faster |
| linalg.norm | 3 elements | 782.0 | 82.3 | 9.50× faster |
| cross | 1,024 × 3 | 17,257.0 | 1,809.6 | 9.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,435.0 | 880.0 | 9.59× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 510.0 | 9.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 650.0 | 9.69× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,655.0 | 170.0 | 9.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 600.0 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 600.0 | 10.08× faster |
| all | 3 elements | 1,137.4 | 112.0 | 10.16× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| 2D vector distance | pre-existing rows | 1,074.4 | 105.0 | 10.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,200.0 | 700.0 | 10.29× faster |
| 3D vector distance | pre-existing rows | 1,075.1 | 104.4 | 10.30× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,819.0 | 1,918.0 | 10.33× faster |
| Output reuse: all | 512 × 3, float64 | 5,015.0 | 480.0 | 10.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,350.0 | 600.0 | 10.58× faster |
| mean | 3 elements | 1,651.5 | 155.0 | 10.65× faster |
| Output reuse: mean | 8 × 3, float64 | 2,455.0 | 230.0 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,354.5 | 220.5 | 10.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 280.0 | 11.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,650.0 | 600.0 | 11.08× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,250.0 | 1,100.0 | 11.14× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,692.0 | 1,664.5 | 11.23× faster |
| determinant | 3 × 3 | 1,483.2 | 131.0 | 11.32× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| linalg.det | 3 × 3 | 1,496.9 | 130.2 | 11.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,495.0 | 460.0 | 11.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 230.0 | 11.96× faster |
| 3D vector normalization | pre-existing rows | 1,178.1 | 95.8 | 12.30× faster |
| random.randint | 3 elements | 2,767.5 | 223.5 | 12.38× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 420.0 | 12.50× faster |
| normalize | 3 elements | 1,154.3 | 92.3 | 12.51× faster |
| linspace | 3 elements | 2,484.0 | 198.5 | 12.51× faster |
| unique: return counts | 8 elements | 5,070.0 | 405.0 | 12.52× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,030.0 | 2,170.0 | 12.92× faster |
| 2D vector normalization | pre-existing rows | 1,186.3 | 91.6 | 12.95× faster |
| argwhere | 3 elements | 1,554.6 | 118.0 | 13.17× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,135.0 | 2,110.0 | 13.33× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,825.0 | 580.0 | 13.49× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,535.0 | 2,250.0 | 13.57× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,625.0 | 2,105.0 | 13.60× faster |
| roll | 3 elements | 4,304.0 | 316.5 | 13.60× faster |
| Arguments: unique equal nan | 8 elements | 5,350.0 | 390.0 | 13.72× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,515.0 | 2,170.0 | 14.06× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,725.0 | 620.0 | 14.07× faster |
| tile | 3 elements | 1,978.5 | 140.5 | 14.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,915.0 | 2,160.0 | 14.31× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,740.0 | 2,070.0 | 14.37× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,510.0 | 2,250.0 | 14.45× faster |
| nanmax | 3 elements, finite/NaN | 1,647.5 | 112.5 | 14.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,105.0 | 540.0 | 15.01× faster |
| nanmin | 3 elements, finite/NaN | 1,662.0 | 110.5 | 15.04× faster |
| Array protocol: contains | 3 int64 elements | 1,030.6 | 68.2 | 15.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,840.0 | 370.0 | 15.78× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,075.0 | 380.0 | 15.99× faster |
| Arguments: var correction | 8 × 3, float64 | 5,655.0 | 350.0 | 16.16× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,315.0 | 1,625.0 | 16.19× faster |
| Arguments: unique options | 8 elements | 9,560.0 | 580.0 | 16.48× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,435.0 | 1,590.0 | 16.63× faster |
| Arguments: std correction | 8 × 3, float64 | 5,915.0 | 350.0 | 16.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,455.0 | 1,660.0 | 17.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,030.0 | 350.0 | 17.23× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,640.0 | 1,650.0 | 17.36× faster |
| unique | 1,024 elements | 8,318.2 | 461.6 | 18.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,795.0 | 315.0 | 18.40× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,210.0 | 810.0 | 20.01× faster |
| unique | 3 elements | 4,800.0 | 232.7 | 20.63× faster |
| std | 3 elements | 5,161.5 | 225.0 | 22.94× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,735.0 | 670.0 | 30.95× faster |
| unique: axis=0, return counts | 512 × 2 | 134,220.0 | 4,320.0 | 31.07× faster |
| unique: axis=0, return index | 8 × 2 | 16,070.0 | 510.0 | 31.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,940.0 | 695.0 | 31.57× faster |
| isclose | 3 elements | 8,455.0 | 264.5 | 31.97× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,510.0 | 4,610.0 | 32.21× faster |
| unique: axis=0, return counts | 8 × 2 | 18,135.0 | 520.0 | 34.88× faster |
| unique: axis=0, return index | 512 × 2 | 139,855.1 | 3,900.0 | 35.86× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 195,770.0 | 5,025.0 | 38.96× faster |
| allclose | 3 elements | 9,565.5 | 149.5 | 63.98× faster |
| Array protocol: repr | 3 int64 elements | 13,010.5 | 111.9 | 116.27× faster |
| cross | 3 elements | 11,140.0 | 95.0 | 117.26× faster |
| 3D vector cross product | pre-existing rows | 11,570.0 | 94.5 | 122.43× faster |
| coplanar | 4 points | 13,677.0 | 51.0 | 268.18× faster |
| coplanar | 1,024 points | 706,912.1 | 979.5 | 721.71× faster |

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
