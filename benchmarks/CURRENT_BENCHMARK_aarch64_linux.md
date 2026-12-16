# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.57× faster** · Average nvarray vs NumPy: **4.10× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 65.0 | 68.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 69.0 | 72.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array method: tolist | 3 elements | 136.5 | 133.2 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,247.6 | 84,451.6 | 1.03× faster |
| Array method: tolist | 1,024 elements | 16,889.6 | 16,079.1 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 227.9 | 215.7 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,758.5 | 69,409.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.0 | 132.5 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,373.0 | 65,165.9 | 1.11× faster |
| Array method: tobytes | 3 elements | 102.0 | 91.7 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,313.9 | 54,857.4 | 1.12× faster |
| Array method: reshape | 1,024 elements | 167.6 | 149.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 270.0 | 239.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,397.7 | 1,227.4 | 1.14× faster |
| Array method: transpose | 1,024 elements | 188.0 | 165.0 | 1.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,227.2 | 1,073.5 | 1.14× faster |
| Array method: transpose | 3 elements | 187.5 | 164.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 236.5 | 201.5 | 1.17× faster |
| zeros | 1,024 elements | 201.8 | 169.8 | 1.19× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 395.0 | 1.19× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| empty | 1,024 elements | 157.2 | 125.5 | 1.25× faster |
| Array method: ravel | 1,024 elements | 112.1 | 88.6 | 1.27× faster |
| Array method: ravel | 3 elements | 112.6 | 88.2 | 1.28× faster |
| Array method: reshape | 3 elements | 166.5 | 129.8 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| true divide | 1,024 elements | 462.1 | 347.3 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| nvarray | 3 elements | 129.5 | 96.7 | 1.34× faster |
| divide | 1,024 elements | 457.3 | 338.8 | 1.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,265.0 | 920.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,900.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 500.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,710.1 | 9,890.0 | 1.39× faster |
| minimum | 1,024 elements | 453.2 | 326.0 | 1.39× faster |
| random.seed | seed value | 1,399.0 | 1,003.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,875.1 | 9,930.1 | 1.40× faster |
| nvarray | 1,024 elements | 214.4 | 153.4 | 1.40× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,418.9 | 1,014.7 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| square | 1,024 elements | 395.0 | 282.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.5 | 500.0 | 1.40× faster |
| maximum | 1,024 elements | 447.4 | 318.2 | 1.41× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 270.0 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 805.0 | 570.0 | 1.41× faster |
| add | 1,024 elements | 429.8 | 304.0 | 1.41× faster |
| empty | 3 elements | 130.7 | 92.4 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.5 | 6,600.0 | 1.42× faster |
| count nonzero | 1,024 elements | 540.0 | 381.0 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,030.1 | 9,895.0 | 1.42× faster |
| sqrt | 1,024 elements | 580.2 | 408.2 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.0 | 5,240.0 | 1.42× faster |
| logical xor | 1,024 elements | 857.1 | 601.3 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| zeros | 3 elements | 129.3 | 90.3 | 1.43× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,570.0 | 2,480.1 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,251.1 | 867.7 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| flip | 1,024 elements | 343.5 | 237.5 | 1.45× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| flip | 3 elements | 346.0 | 238.5 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.1 | 610.0 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,211.2 | 826.7 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| isnan | 1,024 elements | 374.5 | 255.0 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| atleast 1d | 1,024 elements | 205.0 | 139.0 | 1.47× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| radians | 3 elements | 215.2 | 144.2 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,890.2 | 1,266.1 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,485.1 | 1.49× faster |
| isinf | 1,024 elements | 364.0 | 243.5 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,980.0 | 3,325.1 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 315.0 | 210.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 2,028.0 | 1,350.3 | 1.50× faster |
| random.rand | 1,024 elements | 3,739.0 | 2,489.5 | 1.50× faster |
| multiply | 1,024 elements | 451.8 | 300.6 | 1.50× faster |
| arcsin | 1,024 elements | 4,088.0 | 2,719.5 | 1.50× faster |
| integer greater equal | 1,024 elements, int64 | 396.1 | 262.6 | 1.51× faster |
| float64 | scalar 1,024 | 122.5 | 81.0 | 1.51× faster |
| atleast 1d | 3 elements | 204.5 | 134.5 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| integer less | 1,024 elements, int64 | 414.7 | 271.7 | 1.53× faster |
| greater equal | 1,024 elements | 402.2 | 263.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,120.1 | 4,660.0 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 396.5 | 259.3 | 1.53× faster |
| greater | 1,024 elements | 404.8 | 264.7 | 1.53× faster |
| power | 3 elements | 261.6 | 170.7 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 215.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 396.5 | 258.1 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| array | 3 elements | 221.7 | 144.2 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| remainder | 3 elements | 256.1 | 166.4 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 397.5 | 258.1 | 1.54× faster |
| pow | 3 elements | 274.3 | 178.0 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 550.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| add | 3 elements | 256.0 | 165.0 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,825.0 | 3,750.0 | 1.55× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.7 | 273.9 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,750.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 225.0 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,967.5 | 1,907.1 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 3,990.0 | 1.56× faster |
| Array method: copy | 3 elements | 168.4 | 108.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Array method: copy | 1,024 elements | 334.1 | 214.0 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 487.9 | 312.5 | 1.56× faster |
| less equal | 1,024 elements | 404.8 | 259.0 | 1.56× faster |
| Array method: flatten | 1,024 elements | 319.4 | 204.2 | 1.56× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 300.0 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 617.1 | 393.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| less | 1,024 elements | 407.2 | 258.9 | 1.57× faster |
| mod | 3 elements | 275.2 | 174.9 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,150.0 | 1.58× faster |
| deg2rad | 3 elements | 217.4 | 137.7 | 1.58× faster |
| power | 1,024 elements | 6,814.8 | 4,304.2 | 1.58× faster |
| iterable | 3 elements | 118.0 | 74.5 | 1.58× faster |
| Array method: all | 1,024 elements | 788.2 | 497.3 | 1.58× faster |
| equal | 1,024 elements | 415.4 | 262.0 | 1.59× faster |
| rad2deg | 3 elements | 218.3 | 137.2 | 1.59× faster |
| indices | 32 × 32 | 2,379.5 | 1,494.5 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 419.8 | 263.6 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 590.0 | 1.59× faster |
| degrees | 3 elements | 218.3 | 137.0 | 1.59× faster |
| arctan | 1,024 elements | 3,433.0 | 2,153.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 478.7 | 299.6 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| var | 3 elements | 4,774.5 | 2,972.0 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,200.0 | 1.61× faster |
| integer operator.subtract | 1,024 elements, int64 | 480.5 | 297.9 | 1.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,500.5 | 1.61× faster |
| subtract | 3 elements | 246.1 | 152.2 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| bitwise or | 1,024 elements | 470.4 | 290.2 | 1.62× faster |
| not equal | 1,024 elements | 439.4 | 270.9 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.4 | 271.3 | 1.63× faster |
| var | 1,024 elements | 5,558.0 | 3,411.5 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 425.9 | 260.8 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,542.3 | 1,556.6 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.1 | 389.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| bitwise and | 1,024 elements | 476.0 | 290.6 | 1.64× faster |
| fmax | 1,024 elements | 445.5 | 271.5 | 1.64× faster |
| bincount | 3 elements | 239.0 | 145.5 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 225.0 | 1.64× faster |
| floor divide | 1,024 elements | 4,971.5 | 3,022.6 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,150.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| around.decimals | 1,024 elements | 2,142.5 | 1,296.5 | 1.65× faster |
| pow | 1,024 elements | 7,039.8 | 4,259.4 | 1.65× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 750.0 | 1.65× faster |
| iterable | 1,024 elements | 117.5 | 71.0 | 1.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,310.1 | 9,240.0 | 1.66× faster |
| sin out | 8 elements | 315.0 | 190.0 | 1.66× faster |
| operator.xor | 1,024 elements | 491.0 | 295.6 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,100.0 | 1.66× faster |
| take | 1,024 elements | 1,345.0 | 809.0 | 1.66× faster |
| multiply | 3 elements | 266.7 | 160.1 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 440.1 | 263.9 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 509.9 | 305.7 | 1.67× faster |
| fmin | 1,024 elements | 449.0 | 269.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.1 | 4,130.0 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,250.0 | 7,300.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 395.0 | 235.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,750.0 | 5,800.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 3D vector addition | pre-existing rows | 273.9 | 162.5 | 1.69× faster |
| 2D vector addition | pre-existing rows | 263.1 | 155.9 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 845.0 | 500.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.8 | 132.3 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,848.0 | 4,040.0 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 330.0 | 1.70× faster |
| round.decimals | 1,024 elements | 2,181.0 | 1,283.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| bitwise xor | 1,024 elements | 493.1 | 289.7 | 1.70× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 240.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 415.0 | 1.71× faster |
| Array method: flatten | 3 elements | 183.6 | 107.3 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| isfinite | 1,024 elements | 359.0 | 209.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,700.0 | 1.72× faster |
| integer add | 3 elements, int64 | 243.2 | 141.4 | 1.72× faster |
| signbit | 1,024 elements | 331.0 | 191.5 | 1.73× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| floor divide | 3 elements | 259.3 | 149.6 | 1.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 277.6 | 159.9 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 265.3 | 152.8 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,180.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.9 | 159.6 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 453.5 | 259.5 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 266.0 | 151.9 | 1.75× faster |
| fabs | 3 elements | 236.5 | 135.0 | 1.75× faster |
| integer add | 1,024 elements, int64 | 473.3 | 270.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.9 | 262.8 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 165.0 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.5 | 291.2 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.1 | 5,950.0 | 1.77× faster |
| subtract | 1,024 elements | 433.8 | 245.1 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 105.0 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| trunc | 3 elements | 243.5 | 137.0 | 1.78× faster |
| frombuffer.writable | 3 elements | 185.0 | 104.0 | 1.78× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,800.0 | 1.78× faster |
| logical and | 1,024 elements | 760.0 | 426.7 | 1.78× faster |
| Arguments: tobytes order | 8 × 3, float64 | 285.0 | 160.0 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 735.0 | 1.78× faster |
| logical or | 1,024 elements | 760.0 | 425.9 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 700.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| fmin.different | 1,024 elements | 421.0 | 235.5 | 1.79× faster |
| sqrt out | 8 elements | 295.0 | 165.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,317.1 | 2,407.2 | 1.79× faster |
| Array method: astype | 3 elements | 218.5 | 121.8 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 1,770.0 | 980.0 | 1.81× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| rint | 1,024 elements | 379.5 | 210.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| arctan2 | 3 elements | 258.1 | 142.3 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| trunc | 1,024 elements | 388.5 | 214.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.5 | 1.82× faster |
| fmin | 3 elements | 269.0 | 148.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 335.0 | 1.82× faster |
| Arguments: astype dtype | 8 × 3, float64 | 255.0 | 140.0 | 1.82× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,020.0 | 1.82× faster |
| concatenate | 1,024 elements | 687.5 | 377.0 | 1.82× faster |
| operator.divmod | 3 elements | 594.9 | 326.2 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.5 | 5,200.0 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 430.8 | 234.4 | 1.84× faster |
| logical not | 1,024 elements | 673.4 | 365.8 | 1.84× faster |
| fmax | 3 elements | 271.0 | 147.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| sinh | 3 elements | 253.0 | 136.5 | 1.85× faster |
| empty like | 3 elements | 206.0 | 111.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| ndim | 3 elements | 169.0 | 91.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,698.0 | 2,529.5 | 1.86× faster |
| divide | 3 elements | 239.6 | 129.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.1 | 3,125.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| integer divmod | 3 elements, int64 | 535.5 | 287.3 | 1.86× faster |
| integer subtract | 3 elements, int64 | 242.7 | 130.1 | 1.87× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 820.0 | 1.87× faster |
| integer multiply | 3 elements, int64 | 245.4 | 131.5 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| logical xor | 3 elements | 249.8 | 133.7 | 1.87× faster |
| true divide | 3 elements | 244.2 | 130.6 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,920.1 | 4,230.0 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 475.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,220.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,242.8 | 661.6 | 1.88× faster |
| unique: return counts | 512 elements | 7,255.1 | 3,860.0 | 1.88× faster |
| Array method: max | 1,024 elements | 444.8 | 236.5 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 440.7 | 234.3 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| ndim | 1,024 elements | 170.5 | 90.5 | 1.88× faster |
| rint | 3 elements | 232.0 | 123.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,100.5 | 1.89× faster |
| integer true divide | 1,024 elements, int64 | 1,210.4 | 639.7 | 1.89× faster |
| fromiter | 3 elements | 457.0 | 241.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 195.0 | 1.90× faster |
| integer pow | 3 elements, int64 | 239.5 | 126.2 | 1.90× faster |
| atleast 2d | 3 elements | 393.0 | 207.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| bitwise xor | 3 elements | 240.6 | 126.5 | 1.90× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 640.0 | 1.91× faster |
| arcsinh | 3 elements | 259.5 | 136.0 | 1.91× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| integer divide | 1,024 elements, int64 | 1,236.0 | 646.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 650.0 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 365.1 | 189.8 | 1.92× faster |
| Output reuse: equal | 512 × 3, float64 | 635.0 | 330.0 | 1.92× faster |
| absolute | 1,024 elements | 386.4 | 200.8 | 1.92× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 770.0 | 400.0 | 1.93× faster |
| integer operator.add | 3 elements, int64 | 264.6 | 137.4 | 1.93× faster |
| hypot | 3 elements | 256.8 | 133.3 | 1.93× faster |
| log10 | 3 elements | 239.0 | 124.0 | 1.93× faster |
| atleast 2d | 1,024 elements | 378.0 | 196.0 | 1.93× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,350.5 | 700.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| integer floor divide | 3 elements, int64 | 247.0 | 127.7 | 1.93× faster |
| Array method: min | 1,024 elements | 470.2 | 242.8 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| copy | 1,024 elements | 470.0 | 242.5 | 1.94× faster |
| right shift | 3 elements | 243.8 | 125.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| logical or | 3 elements | 265.2 | 136.6 | 1.94× faster |
| expm1 | 3 elements | 243.0 | 125.0 | 1.94× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,360.0 | 1.95× faster |
| integer mod | 3 elements, int64 | 243.3 | 124.4 | 1.96× faster |
| diagonal | 1 × 3 | 531.0 | 271.0 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 506.1 | 258.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.1 | 260.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: greater | 512 × 3, float64 | 620.1 | 315.0 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 395.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.5 | 1.98× faster |
| diagonal | 32 × 32 | 529.5 | 268.0 | 1.98× faster |
| signbit | 3 elements | 235.5 | 119.0 | 1.98× faster |
| arcsin | 3 elements | 242.5 | 122.5 | 1.98× faster |
| exp | 3 elements | 253.5 | 128.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.1 | 3,700.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.5 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 5,600.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 570.0 | 1.98× faster |
| ceil | 1,024 elements | 374.2 | 188.7 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,250.5 | 1.98× faster |
| negative | 1,024 elements | 379.3 | 191.1 | 1.98× faster |
| tan | 1,024 elements | 4,410.8 | 2,221.7 | 1.99× faster |
| sign | 1,024 elements | 690.1 | 346.8 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,750.0 | 5,400.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| log1p | 1,024 elements | 5,219.0 | 2,608.0 | 2.00× faster |
| logical and | 3 elements | 253.4 | 126.4 | 2.00× faster |
| log1p | 3 elements | 262.0 | 130.5 | 2.01× faster |
| integer remainder | 3 elements, int64 | 248.3 | 123.5 | 2.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,600.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.5 | 5,500.0 | 2.02× faster |
| abs | 1,024 elements | 389.6 | 192.9 | 2.02× faster |
| floor | 1,024 elements | 370.5 | 183.3 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| bitwise and | 3 elements | 259.4 | 127.9 | 2.03× faster |
| log | 3 elements | 240.5 | 118.5 | 2.03× faster |
| bitwise or | 3 elements | 246.5 | 121.4 | 2.03× faster |
| concatenate | 3 elements | 389.0 | 191.5 | 2.03× faster |
| exp | 1,024 elements | 3,307.0 | 1,627.0 | 2.03× faster |
| square | 3 elements | 242.0 | 119.0 | 2.03× faster |
| Output reuse: fmax | 512 × 3, float64 | 895.0 | 440.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,700.0 | 2.04× faster |
| arctan | 3 elements | 242.5 | 119.0 | 2.04× faster |
| left shift | 3 elements | 251.6 | 123.4 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 259.6 | 127.2 | 2.04× faster |
| log2 | 3 elements | 244.0 | 119.5 | 2.04× faster |
| isfinite | 3 elements | 241.5 | 118.0 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 264.8 | 129.3 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 4,146.5 | 2,020.1 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,300.0 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| tan | 3 elements | 219.8 | 106.6 | 2.06× faster |
| isnan | 3 elements | 245.5 | 119.0 | 2.06× faster |
| integer operator.power | 3 elements, int64 | 268.7 | 130.1 | 2.07× faster |
| logical not | 3 elements | 219.4 | 106.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| empty like | 1,024 elements | 227.5 | 110.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| integer less equal | 3 elements, int64 | 242.3 | 117.1 | 2.07× faster |
| equal | 3 elements | 248.1 | 119.9 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| not equal | 3 elements | 248.8 | 119.9 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,500.0 | 2.08× faster |
| fmin.different | 3 elements | 239.0 | 115.0 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| integer power | 3 elements, int64 | 250.8 | 120.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.5 | 1,100.0 | 2.09× faster |
| integer equal | 3 elements, int64 | 246.6 | 117.8 | 2.09× faster |
| integer not equal | 3 elements, int64 | 243.1 | 116.0 | 2.10× faster |
| integer maximum | 3 elements, int64 | 238.0 | 113.5 | 2.10× faster |
| expm1 | 1,024 elements | 3,797.0 | 1,810.0 | 2.10× faster |
| integer minimum | 3 elements, int64 | 239.6 | 114.2 | 2.10× faster |
| isinf | 3 elements | 243.5 | 116.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| integer greater | 3 elements, int64 | 243.0 | 115.7 | 2.10× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.5 | 181.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 4,810.0 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer operator.subtract | 3 elements, int64 | 271.1 | 128.7 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 244.8 | 116.1 | 2.11× faster |
| cos | 3 elements | 221.2 | 104.8 | 2.11× faster |
| sin | 3 elements | 223.1 | 105.7 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| copy | 3 elements | 317.0 | 150.0 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.1 | 690.0 | 2.12× faster |
| column stack | 1,024 elements | 1,655.5 | 782.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer less | 3 elements, int64 | 252.6 | 119.1 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 320.0 | 2.12× faster |
| operator.right shift | 3 elements | 269.6 | 126.8 | 2.13× faster |
| less equal | 3 elements | 263.4 | 123.6 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| greater equal | 3 elements | 251.9 | 118.0 | 2.13× faster |
| interp.periodic | 1,024 elements | 24,560.7 | 11,499.1 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| size | 1,024 elements | 206.5 | 96.5 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 109.0 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,610.1 | 750.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| integer positive | 3 elements, int64 | 225.3 | 104.2 | 2.16× faster |
| greater | 3 elements | 254.2 | 117.4 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| left shift | 1,024 elements | 519.5 | 239.4 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.1 | 2,680.0 | 2.18× faster |
| isscalar | 1,024 elements | 526.5 | 242.0 | 2.18× faster |
| isscalar | 3 elements | 530.5 | 243.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,000.0 | 2.18× faster |
| maximum | 3 elements | 246.9 | 113.2 | 2.18× faster |
| operator.right shift | 1,024 elements | 586.1 | 268.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| arccos | 3 elements | 231.8 | 106.2 | 2.18× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 490.0 | 2.18× faster |
| less | 3 elements | 266.2 | 121.7 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 263.7 | 120.5 | 2.19× faster |
| operator.floordiv | 3 elements | 275.3 | 125.6 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.5 | 1,300.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,900.1 | 1,320.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,650.0 | 5,300.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| invert | 3 elements | 216.1 | 98.2 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,400.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,800.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,300.0 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 273.3 | 123.8 | 2.21× faster |
| operator.left shift | 1,024 elements | 523.7 | 237.2 | 2.21× faster |
| positive | 3 elements | 218.6 | 98.9 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| sqrt | 3 elements | 213.2 | 96.2 | 2.22× faster |
| integer negative | 3 elements, int64 | 216.7 | 97.7 | 2.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 419.5 | 188.3 | 2.23× faster |
| size | 3 elements | 215.0 | 96.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,050.0 | 4,500.0 | 2.23× faster |
| sign | 3 elements | 224.9 | 100.6 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 266.7 | 118.9 | 2.24× faster |
| operator.left shift | 3 elements | 280.0 | 124.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D vector component-wise division | pre-existing rows | 282.6 | 125.6 | 2.25× faster |
| operator.xor | 3 elements | 271.7 | 120.7 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,950.5 | 2.25× faster |
| copysign | 1,024 elements | 701.5 | 311.5 | 2.25× faster |
| integer absolute | 3 elements, int64 | 215.4 | 95.5 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 442.1 | 195.7 | 2.26× faster |
| right shift | 1,024 elements | 585.6 | 259.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 216.2 | 95.5 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.0 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 265.9 | 117.3 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.5 | 4,450.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,950.0 | 5,700.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,100.0 | 2.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 286.7 | 125.9 | 2.28× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,400.0 | 2.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 450.0 | 2.28× faster |
| bitwise not | 3 elements | 225.0 | 98.7 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 266.7 | 116.9 | 2.28× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.1 | 121.4 | 2.28× faster |
| Array method: min | 3 elements | 356.1 | 156.0 | 2.28× faster |
| integer operator.absolute | 1,024 elements, int64 | 449.7 | 196.6 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,100.0 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 433.3 | 188.5 | 2.30× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.1 | 2,390.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| minimum | 3 elements | 257.0 | 111.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| bitwise invert | 3 elements | 228.8 | 98.8 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,800.0 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 285.4 | 123.1 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 436.9 | 188.1 | 2.32× faster |
| copysign | 3 elements | 258.0 | 111.0 | 2.32× faster |
| integer operator.negative | 3 elements, int64 | 238.2 | 102.3 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.1 | 4,730.1 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,650.5 | 5,000.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 218.1 | 93.4 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,300.0 | 2.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 660.0 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 276.5 | 117.2 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| negative | 3 elements | 220.1 | 93.1 | 2.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| arange | 3 elements | 277.5 | 117.1 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 454.3 | 191.6 | 2.37× faster |
| ceil | 3 elements | 219.3 | 92.4 | 2.37× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.1 | 2,700.0 | 2.38× faster |
| arccos | 1,024 elements | 4,336.9 | 1,820.9 | 2.38× faster |
| absolute | 3 elements | 222.5 | 93.4 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| result type | 1,024 elements | 175.3 | 73.4 | 2.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,660.0 | 3,205.0 | 2.39× faster |
| integer operator.invert | 3 elements, int64 | 232.9 | 97.3 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| hypot | 1,024 elements | 4,249.9 | 1,769.7 | 2.40× faster |
| bitwise not | 1,024 elements | 447.8 | 185.9 | 2.41× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 660.0 | 2.41× faster |
| divmod | 1,024 elements | 5,215.6 | 2,164.8 | 2.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,105.1 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| bitwise invert | 1,024 elements | 469.6 | 194.1 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,300.0 | 2.42× faster |
| integer operator.positive | 3 elements, int64 | 237.5 | 98.0 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 245.4 | 101.1 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 175.0 | 2.43× faster |
| floor | 3 elements | 220.2 | 90.6 | 2.43× faster |
| invert | 1,024 elements | 448.3 | 184.3 | 2.43× faster |
| searchsorted | 1,024 elements | 9,184.1 | 3,760.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| vstack | 1,024 elements | 1,608.5 | 657.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 1,000.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D vector absolute value | pre-existing rows | 228.0 | 92.8 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| array equal | 1,024 elements | 1,082.5 | 439.5 | 2.46× faster |
| Array method: max | 3 elements | 369.6 | 150.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D vector negation | pre-existing rows | 236.9 | 96.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.5 | 1,150.0 | 2.48× faster |
| integer operator.absolute | 3 elements, int64 | 236.0 | 95.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.1 | 1,425.1 | 2.49× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,450.0 | 2.49× faster |
| abs | 3 elements | 231.6 | 92.8 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.5 | 1,300.0 | 2.50× faster |
| result type | 3 elements | 175.4 | 70.1 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 248.5 | 99.1 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,700.0 | 4,250.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| 3D vector negation | pre-existing rows | 235.5 | 93.3 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,090.0 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.1 | 2,090.0 | 2.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 490.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 4,200.0 | 2.54× faster |
| reshape | 1,024 elements | 552.5 | 217.5 | 2.54× faster |
| log | 1,024 elements | 3,596.0 | 1,413.5 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,850.5 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 6,910.0 | 2,710.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,550.0 | 1,000.0 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 1,390.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| unravel index | 3 elements | 508.0 | 198.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 480.0 | 186.7 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 785.0 | 305.0 | 2.57× faster |
| Array method: prod | 3 elements | 453.5 | 176.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| shape | 3 elements | 192.5 | 74.5 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,135.1 | 1,600.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| diag | 32 elements | 986.0 | 380.5 | 2.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| column stack | 3 elements | 1,121.5 | 432.0 | 2.60× faster |
| cos | 1,024 elements | 4,212.5 | 1,621.3 | 2.60× faster |
| bool | scalar 3 | 184.5 | 71.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,792.5 | 688.0 | 2.61× faster |
| bool | scalar 1,024 | 185.0 | 71.0 | 2.61× faster |
| log2 | 1,024 elements | 3,899.0 | 1,494.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,600.0 | 2.61× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| shape | 1,024 elements | 192.0 | 73.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 860.0 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,850.0 | 1,850.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,250.0 | 3,900.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,750.0 | 1,800.0 | 2.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.1 | 735.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 460.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.1 | 690.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| sinh | 1,024 elements | 6,412.0 | 2,403.5 | 2.67× faster |
| nonzero | 3 elements | 439.5 | 164.5 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 890.0 | 2.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,910.0 | 1,460.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,250.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 840.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,025.1 | 6,340.0 | 2.69× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 890.0 | 2.69× faster |
| Array method: sum | 1,024 elements | 501.5 | 186.6 | 2.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 290.0 | 2.69× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.5 | 1,000.0 | 2.70× faster |
| round.decimals | 3 elements | 1,588.0 | 588.0 | 2.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 372.7 | 137.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.5 | 1,400.0 | 2.71× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 900.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 4,850.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| full | 1,024 elements | 749.0 | 274.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,560.1 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 298.5 | 109.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,450.0 | 2.74× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,010.0 | 2.74× faster |
| reshape | 3 elements | 545.0 | 198.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: left shift | 512 × 3, int64 | 770.0 | 280.0 | 2.75× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.1 | 2,130.0 | 2.75× faster |
| eye | 32 × 32 | 997.5 | 362.5 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,450.5 | 2,700.0 | 2.76× faster |
| arctan2 | 1,024 elements | 8,378.2 | 3,034.6 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 730.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| sin | 1,024 elements | 3,991.0 | 1,439.9 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| diag | 3 elements | 782.5 | 280.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| stack | 1,024 elements | 1,853.8 | 664.0 | 2.79× faster |
| vstack | 3 elements | 1,273.5 | 455.5 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| array equiv | 1,024 elements | 1,442.5 | 513.5 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| transpose | 1 × 3 | 309.0 | 109.5 | 2.82× faster |
| around.decimals | 3 elements | 1,644.5 | 582.0 | 2.83× faster |
| divmod | 3 elements | 557.2 | 197.1 | 2.83× faster |
| repeat | 1,024 elements | 2,222.0 | 785.5 | 2.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 590.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.5 | 600.0 | 2.83× faster |
| ones | 1,024 elements | 819.1 | 289.0 | 2.83× faster |
| frombuffer | 1,024 elements | 221.5 | 78.0 | 2.84× faster |
| full like | 1,024 elements | 851.5 | 299.5 | 2.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 455.0 | 160.0 | 2.84× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| frombuffer | 3 elements | 222.5 | 78.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 280.0 | 2.86× faster |
| count nonzero | 3 elements | 234.5 | 82.0 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,100.5 | 2.86× faster |
| transpose | 16 × 64 | 313.5 | 109.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.5 | 5,700.0 | 2.88× faster |
| Output reuse: sum | 512 × 3, float64 | 4,940.1 | 1,710.1 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.5 | 900.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,250.0 | 2,500.0 | 2.90× faster |
| stack | 3 elements | 1,315.0 | 452.2 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,400.0 | 480.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,750.5 | 600.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.5 | 1,300.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| normalize | 1,024 elements | 1,997.7 | 682.2 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.5 | 700.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,791.5 | 611.5 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,150.0 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 805.0 | 2.93× faster |
| eye | 2 × 2 | 742.5 | 252.5 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,796.0 | 610.0 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,000.0 | 2.95× faster |
| all | 1,024 elements | 1,332.4 | 451.3 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Array method: any | 3 elements | 727.5 | 246.0 | 2.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| arange | 1,024 elements | 631.4 | 212.5 | 2.97× faster |
| Arguments: interp period | 512 elements | 9,570.1 | 3,200.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Array protocol: iter | 3 int64 elements | 445.9 | 148.4 | 3.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 640.0 | 3.02× faster |
| Output reuse: std | 512 × 3, float64 | 14,715.1 | 4,875.1 | 3.02× faster |
| outer | 1,024 elements | 6,825.5 | 2,254.5 | 3.03× faster |
| intp | scalar 1,024 | 214.0 | 70.5 | 3.04× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 470.0 | 3.04× faster |
| int64 | scalar 1,024 | 214.5 | 70.5 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 950.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.5 | 900.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.1 | 700.0 | 3.06× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| intp | scalar 3 | 214.5 | 70.0 | 3.06× faster |
| int64 | scalar 3 | 213.0 | 69.5 | 3.06× faster |
| integer power | 1,024 elements, int64 | 1,483.8 | 484.1 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,400.0 | 5,300.0 | 3.09× faster |
| random.randint | 1,024 elements | 9,124.1 | 2,948.5 | 3.09× faster |
| integer pow | 1,024 elements, int64 | 1,485.9 | 480.0 | 3.10× faster |
| positive | 1,024 elements | 608.0 | 196.3 | 3.10× faster |
| isneginf | 1,024 elements | 1,100.0 | 355.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,710.1 | 4,740.0 | 3.10× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 190.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,150.0 | 5,200.0 | 3.11× faster |
| matmul | 3 elements | 481.0 | 154.8 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,800.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.5 | 4,800.0 | 3.13× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.1 | 160.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| squeeze | 1 × 3 | 227.5 | 72.5 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,755.1 | 4,700.1 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.5 | 2,050.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| random.rand | 3 elements | 405.5 | 128.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,940.1 | 4,715.0 | 3.17× faster |
| ix  | 1,024 elements | 1,764.3 | 556.6 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 390.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 600.0 | 3.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 565.0 | 3.19× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.1 | 670.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 4,600.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 325.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 565.5 | 176.5 | 3.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,850.5 | 1,200.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| Array protocol: repr | 1,024 int64 elements | 17,450.6 | 5,419.8 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.5 | 4,600.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.5 | 1,300.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 690.0 | 3.23× faster |
| linspace: dtype=float64 | 512 samples | 3,285.1 | 1,015.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 519.9 | 159.9 | 3.25× faster |
| Array method: sum | 3 elements | 351.9 | 108.1 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.5 | 2,100.0 | 3.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,900.0 | 1,500.0 | 3.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 514.1 | 157.1 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 540.0 | 3.28× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 503.8 | 153.5 | 3.28× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 491.9 | 149.8 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D vector addition | indexed row, tuple as left operand | 502.2 | 151.9 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,550.5 | 4,700.0 | 3.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,650.5 | 1,100.0 | 3.32× faster |
| Output reuse: round | 512 × 3, float64 | 930.0 | 280.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,150.0 | 2,150.0 | 3.33× faster |
| array equal | 3 elements | 854.5 | 256.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.7 | 158.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,621.4 | 1,383.7 | 3.34× faster |
| fliplr | 1,024 elements | 289.0 | 86.5 | 3.34× faster |
| ix  | 3 elements | 1,769.9 | 529.4 | 3.34× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 970.1 | 290.0 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,065.1 | 2,110.0 | 3.35× faster |
| fliplr | 3 elements | 290.0 | 86.5 | 3.35× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.0 | 151.2 | 3.35× faster |
| integer remainder | 1,024 elements, int64 | 1,731.9 | 516.3 | 3.35× faster |
| Array method: prod | 1,024 elements | 1,655.5 | 493.5 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| integer operator.power | 1,024 elements, int64 | 1,606.1 | 476.1 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.8 | 150.4 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,240.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| linspace: dtype=int64 | 512 samples | 3,970.1 | 1,170.0 | 3.39× faster |
| integer mod | 1,024 elements, int64 | 1,703.1 | 501.4 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.0 | 150.5 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.7 | 150.5 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,656.1 | 486.0 | 3.41× faster |
| trace | 32 × 32 | 835.5 | 245.0 | 3.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 850.0 | 3.41× faster |
| moveaxis | 1 × 3 | 2,023.5 | 592.5 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 630.0 | 3.43× faster |
| ones like | 1,024 elements | 1,024.0 | 298.0 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 900.0 | 3.44× faster |
| Array method: any | 1,024 elements | 851.0 | 247.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.1 | 152.3 | 3.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| argmax | 1,024 elements | 1,047.5 | 303.5 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.7 | 152.3 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| trace | 1 × 3 | 802.0 | 232.0 | 3.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 500.0 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.5 | 144.5 | 3.46× faster |
| mod | 1,024 elements | 5,159.2 | 1,489.3 | 3.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| array equiv | 3 elements | 1,330.5 | 380.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.9 | 150.4 | 3.50× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.1 | 600.0 | 3.52× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 117.0 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.1 | 1,970.0 | 3.53× faster |
| nonzero | 1,024 elements | 2,396.5 | 679.0 | 3.53× faster |
| remainder | 1,024 elements | 4,917.1 | 1,390.1 | 3.54× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 870.0 | 3.54× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| frombuffer.offset | 3 elements | 415.5 | 117.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 532.1 | 149.5 | 3.56× faster |
| 2D vector addition | existing row, tuple as left operand | 427.2 | 119.7 | 3.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 350.0 | 3.57× faster |
| log10 | 1,024 elements | 5,246.0 | 1,467.5 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| diff | 1,024 elements | 1,699.0 | 471.5 | 3.60× faster |
| moveaxis | 16 × 64 | 2,179.0 | 604.0 | 3.61× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,595.0 | 1,550.0 | 3.61× faster |
| Output reuse: mean | 512 × 3, float64 | 6,220.0 | 1,710.1 | 3.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 4,700.0 | 3.64× faster |
| squared distance | 1,024 elements | 1,310.6 | 360.2 | 3.64× faster |
| broadcast arrays | 3 elements | 972.0 | 267.0 | 3.64× faster |
| 3D vector addition | existing row, tuple as left operand | 443.7 | 121.4 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 610.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 551.2 | 150.5 | 3.66× faster |
| flatnonzero | 3 elements | 795.5 | 217.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.0 | 115.8 | 3.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| flatnonzero | 1,024 elements | 2,786.5 | 752.5 | 3.70× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,000.0 | 1,350.0 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.3 | 112.4 | 3.70× faster |
| 2D vector subtraction | existing row, tuple as left operand | 441.5 | 119.1 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| deg2rad | 1,024 elements | 1,191.4 | 320.3 | 3.72× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,265.0 | 340.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| identity | 32 × 32 | 1,391.5 | 373.5 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| vecdot | 3 elements | 410.0 | 110.0 | 3.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,015.0 | 1,345.0 | 3.73× faster |
| integer true divide | 3 elements, int64 | 521.5 | 139.7 | 3.73× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.7 | 119.6 | 3.73× faster |
| hstack | 1,024 elements | 1,442.4 | 386.0 | 3.74× faster |
| where | 1,024 elements | 1,066.8 | 285.2 | 3.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,740.1 | 1,265.0 | 3.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.6 | 119.7 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| meshgrid | two 32-element vectors | 7,825.6 | 2,086.5 | 3.75× faster |
| linspace: dtype=bool | 512 samples | 3,590.1 | 955.0 | 3.76× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,700.0 | 1,250.0 | 3.76× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,355.0 | 360.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| diff | 3 elements | 1,445.5 | 383.5 | 3.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 427.6 | 113.3 | 3.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 435.4 | 115.3 | 3.78× faster |
| fromiter | 1,024 elements | 13,616.1 | 3,605.5 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.0 | 360.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 486.8 | 128.0 | 3.80× faster |
| broadcast arrays | 1,024 elements | 1,026.5 | 269.5 | 3.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.8 | 110.2 | 3.81× faster |
| 2D vector addition | existing row, tuple as right operand | 431.7 | 113.2 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.5 | 1,100.0 | 3.82× faster |
| radians | 1,024 elements | 1,182.8 | 309.5 | 3.82× faster |
| where | 3 elements | 519.0 | 135.7 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| integer divide | 3 elements, int64 | 541.2 | 140.8 | 3.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 443.6 | 115.4 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,735.0 | 450.0 | 3.86× faster |
| isposinf | 1,024 elements | 1,371.0 | 353.5 | 3.88× faster |
| linalg.norm | 1,024 elements | 1,279.4 | 329.7 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 469.0 | 120.7 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 570.1 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector addition | existing row, tuple as right operand | 447.4 | 114.5 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| broadcast shapes | 1,024 elements | 961.0 | 244.5 | 3.93× faster |
| ravel multi index | 3 elements | 639.5 | 162.5 | 3.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| matmul | 1,024 elements | 943.9 | 238.9 | 3.95× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 437.3 | 110.2 | 3.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,429.2 | 5,362.3 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 850.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 850.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,485.0 | 370.0 | 4.01× faster |
| Array method: all | 3 elements | 652.0 | 162.0 | 4.02× faster |
| take | 3 elements | 667.5 | 165.0 | 4.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 415.0 | 4.05× faster |
| integer operator.true divide | 3 elements, int64 | 552.9 | 136.5 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.7 | 115.1 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| rollaxis | 16 × 64 | 530.5 | 129.5 | 4.10× faster |
| round | 1,024 elements | 822.0 | 200.2 | 4.11× faster |
| rollaxis | 1 × 3 | 532.0 | 129.5 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,950.0 | 960.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,980.2 | 7,020.0 | 4.13× faster |
| identity | 2 × 2 | 1,093.5 | 264.5 | 4.13× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.0 | 960.0 | 4.14× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,560.1 | 2,310.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,650.0 | 2,800.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Arguments: var correction | 512 × 3, float64 | 14,270.1 | 3,420.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.5 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,220.1 | 3,400.0 | 4.18× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.0 | 1,035.1 | 4.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 680.0 | 4.21× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,525.1 | 3,445.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,355.2 | 6,955.1 | 4.22× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,960.0 | 1,640.0 | 4.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| unique: return index | 512 elements | 8,580.0 | 2,005.0 | 4.28× faster |
| broadcast shapes | 3 elements | 1,021.5 | 238.5 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,805.0 | 420.0 | 4.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 530.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| full | 3 elements | 494.5 | 114.0 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 21,945.7 | 5,031.2 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 190.0 | 4.37× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.0 | 1,080.0 | 4.37× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 580.0 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,345.2 | 6,000.0 | 4.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 795.0 | 180.0 | 4.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 335.0 | 4.42× faster |
| full like | 3 elements | 608.0 | 137.5 | 4.42× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,080.0 | 470.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,472.0 | 1,010.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| clip | 1,024 elements | 1,644.0 | 371.0 | 4.43× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 640.0 | 4.44× faster |
| Output reuse: amax | 512 × 3, float64 | 8,920.1 | 2,010.0 | 4.44× faster |
| ptp | 1,024 elements | 1,564.5 | 352.0 | 4.44× faster |
| expand dims | 1,024 elements | 1,258.5 | 282.0 | 4.46× faster |
| expand dims | 3 elements | 1,267.0 | 282.5 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 2,800.0 | 4.50× faster |
| Output reuse: take | 512 × 3, float64 | 2,025.0 | 450.0 | 4.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 370.0 | 4.51× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 280.0 | 4.54× faster |
| degrees | 1,024 elements | 1,191.9 | 262.7 | 4.54× faster |
| broadcast to | 1,024 elements | 1,676.0 | 368.5 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.5 | 800.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,165.2 | 5,950.1 | 4.57× faster |
| Output reuse: var | 512 × 3, float64 | 15,980.1 | 3,500.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,665.0 | 1,020.0 | 4.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,400.0 | 4.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D vector cross product | pre-existing rows | 344.3 | 74.4 | 4.63× faster |
| 3D vector dot product | pre-existing rows | 348.1 | 74.9 | 4.65× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 360.0 | 4.67× faster |
| vecdot | 1,024 elements | 851.0 | 182.0 | 4.68× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,245.0 | 1,120.0 | 4.68× faster |
| operator.matmul | 3 elements | 457.0 | 97.5 | 4.69× faster |
| around | 1,024 elements | 949.5 | 202.5 | 4.69× faster |
| argwhere | 1,024 elements | 3,649.0 | 778.2 | 4.69× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 520.0 | 4.69× faster |
| Output reuse: prod | 512 × 3, float64 | 4,530.0 | 965.0 | 4.69× faster |
| rad2deg | 1,024 elements | 1,194.1 | 253.8 | 4.70× faster |
| distance | 1,024 elements | 1,877.6 | 396.1 | 4.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.5 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=float | 8 elements | 855.0 | 180.0 | 4.75× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 980.0 | 4.79× faster |
| array | 1,024 elements | 18,562.1 | 3,878.3 | 4.79× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,500.0 | 2,400.0 | 4.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 480.0 | 4.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| Array method: mean | 1,024 elements | 1,559.0 | 324.0 | 4.81× faster |
| bincount | 1,024 elements | 1,304.5 | 271.0 | 4.81× faster |
| interp.unordered | 3 elements | 564.0 | 117.0 | 4.82× faster |
| operator.matmul | 1,024 elements | 868.0 | 180.0 | 4.82× faster |
| interp | 1,024 elements | 3,352.0 | 692.0 | 4.84× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,755.0 | 980.0 | 4.85× faster |
| 2D vector dot product | pre-existing rows | 359.8 | 73.8 | 4.88× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,050.5 | 4.88× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| array split | 3 elements | 4,160.5 | 849.0 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 210.0 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,355.0 | 480.0 | 4.91× faster |
| dot | 3 elements | 368.5 | 75.1 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 355.0 | 4.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 600.0 | 4.93× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 150.0 | 4.93× faster |
| interp | 3 elements | 580.0 | 117.5 | 4.94× faster |
| meshgrid | two 3-element vectors | 7,324.5 | 1,482.5 | 4.94× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 360.0 | 4.94× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,890.0 | 380.0 | 4.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 800.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| linalg.det | 32 × 32 | 6,367.6 | 1,267.8 | 5.02× faster |
| inner | 1,024 elements | 892.5 | 177.0 | 5.04× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 650.0 | 5.05× faster |
| prod | 1,024 elements | 2,248.5 | 444.5 | 5.06× faster |
| split | 3 elements | 4,619.5 | 912.5 | 5.06× faster |
| broadcast to | 3 elements | 1,871.0 | 369.0 | 5.07× faster |
| dot | 1,024 elements | 784.8 | 154.2 | 5.09× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.1 | 370.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,565.0 | 500.0 | 5.13× faster |
| inner | 3 elements | 472.0 | 92.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| std | 1,024 elements | 5,953.5 | 1,139.0 | 5.23× faster |
| squared length | 1,024 elements | 814.2 | 155.6 | 5.23× faster |
| determinant | 32 × 32 | 6,383.0 | 1,216.2 | 5.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| amax | 1,024 elements | 1,033.4 | 194.7 | 5.31× faster |
| repeat | 3 elements | 732.5 | 137.5 | 5.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 505.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| hstack | 3 elements | 965.9 | 179.3 | 5.39× faster |
| 3D vector squared length | pre-existing rows | 377.1 | 70.0 | 5.39× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 185.0 | 5.41× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,285.1 | 1,340.0 | 5.44× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| Array method: mean | 3 elements | 1,390.5 | 253.5 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| array split | 1,024 elements | 5,496.5 | 986.5 | 5.57× faster |
| amin | 1,024 elements | 1,078.9 | 193.4 | 5.58× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 190.0 | 5.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: take | 8 × 3, float64 | 1,075.0 | 190.0 | 5.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,210.1 | 1,270.0 | 5.68× faster |
| squared length | 3 elements | 396.1 | 69.6 | 5.69× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 235.0 | 5.74× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| 2D vector squared length | pre-existing rows | 396.7 | 68.9 | 5.76× faster |
| ravel multi index | 1,024 elements | 3,732.0 | 647.5 | 5.76× faster |
| argmin | 1,024 elements | 1,056.0 | 182.5 | 5.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,030.2 | 2,940.0 | 5.79× faster |
| zeros like | 1,024 elements | 921.2 | 158.5 | 5.81× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.1 | 490.0 | 5.82× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 330.0 | 5.82× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| ones | 3 elements | 566.8 | 97.2 | 5.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 490.0 | 5.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,070.1 | 1,710.0 | 5.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| diagflat | 32 elements | 2,618.0 | 442.5 | 5.92× faster |
| Arguments: unique options | 512 elements | 16,625.1 | 2,810.0 | 5.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,910.0 | 1,840.0 | 5.93× faster |
| split | 1,024 elements | 9,254.6 | 1,558.5 | 5.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,635.1 | 1,790.0 | 5.94× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,675.0 | 450.0 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,620.1 | 1,780.1 | 5.97× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,680.0 | 280.0 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,225.4 | 203.4 | 6.02× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| isclose | 1,024 elements | 10,801.6 | 1,782.5 | 6.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,850.5 | 800.0 | 6.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 140.0 | 6.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| Output reuse: any | 8 × 3, float64 | 1,355.0 | 220.0 | 6.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,365.1 | 2,150.0 | 6.22× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 440.0 | 6.23× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,800.0 | 6.28× faster |
| Output reuse: amin | 512 × 3, float64 | 8,920.1 | 1,415.1 | 6.30× faster |
| unique: return index | 8 elements | 2,790.1 | 440.0 | 6.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,285.0 | 200.0 | 6.42× faster |
| argmax | 3 elements | 774.5 | 119.0 | 6.51× faster |
| random.uniform | 3 elements | 1,077.0 | 164.5 | 6.55× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 500.0 | 6.56× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 1,900.0 | 6.58× faster |
| linspace | 1,024 elements | 3,332.1 | 505.8 | 6.59× faster |
| linspace: retstep=True | 8 samples | 2,645.0 | 400.0 | 6.61× faster |
| argmin | 3 elements | 785.0 | 118.0 | 6.65× faster |
| tile | 1,024 elements | 2,410.5 | 362.0 | 6.66× faster |
| around | 3 elements | 769.5 | 115.5 | 6.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,350.0 | 1,100.0 | 6.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.5 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.5 | 1,100.0 | 6.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,475.2 | 4,080.0 | 6.73× faster |
| allclose | 1,024 elements | 11,470.6 | 1,692.0 | 6.78× faster |
| sum | 1,024 elements | 1,167.6 | 172.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.5 | 1,000.0 | 6.80× faster |
| round | 3 elements | 660.7 | 96.6 | 6.84× faster |
| isneginf | 3 elements | 813.5 | 117.5 | 6.92× faster |
| argsort | 3 elements, non-monotonic | 890.0 | 128.5 | 6.93× faster |
| ones like | 3 elements | 801.5 | 115.0 | 6.97× faster |
| searchsorted | 3 elements | 645.5 | 92.5 | 6.98× faster |
| linspace: dtype=float64 | 8 samples | 3,080.0 | 440.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 440.1 | 7.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| diagflat | 3 elements | 2,410.0 | 339.0 | 7.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,305.1 | 1,720.0 | 7.15× faster |
| Arguments: interp period | 8 elements | 5,810.0 | 810.0 | 7.17× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,050.0 | 7.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| zeros like | 3 elements | 689.0 | 94.6 | 7.28× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 450.0 | 7.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,630.2 | 3,470.1 | 7.39× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,335.0 | 180.1 | 7.41× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.1 | 240.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,650.0 | 1,700.0 | 7.44× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,675.2 | 3,450.0 | 7.44× faster |
| ptp | 3 elements | 1,405.5 | 186.5 | 7.54× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 140.0 | 7.57× faster |
| outer | 3 elements | 1,264.5 | 165.5 | 7.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 950.0 | 7.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,300.0 | 1,600.0 | 7.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,480.2 | 3,440.0 | 7.70× faster |
| prod | 3 elements | 960.5 | 124.5 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,395.0 | 180.0 | 7.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,110.2 | 3,490.0 | 7.77× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,505.2 | 3,410.0 | 7.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 900.0 | 7.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,410.0 | 180.0 | 7.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,265.2 | 3,470.0 | 7.86× faster |
| any | 3 elements | 1,236.0 | 155.5 | 7.95× faster |
| nansum | 1,024 elements, finite/NaN | 4,388.0 | 550.5 | 7.97× faster |
| interp.unordered | 1,024 elements | 42,248.8 | 5,285.0 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,690.2 | 3,450.0 | 8.03× faster |
| cumsum | 3 elements | 1,031.5 | 128.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 596.9 | 73.2 | 8.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,550.0 | 800.0 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| cumprod | 3 elements | 957.7 | 116.7 | 8.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 220.0 | 8.23× faster |
| 3D vector squared distance | pre-existing rows | 598.6 | 72.4 | 8.27× faster |
| amax | 3 elements | 903.7 | 108.6 | 8.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| amin | 3 elements | 905.1 | 105.7 | 8.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| sum | 3 elements | 978.9 | 113.9 | 8.59× faster |
| isposinf | 3 elements | 1,002.0 | 116.5 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.5 | 800.0 | 8.63× faster |
| mean | 1,024 elements | 1,859.0 | 215.0 | 8.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| 3D vector length (norm) | pre-existing rows | 736.0 | 84.5 | 8.71× faster |
| squared distance | 3 elements | 637.5 | 73.1 | 8.72× faster |
| indices | 2 × 2 | 1,688.5 | 193.5 | 8.73× faster |
| clip | 3 elements | 1,325.0 | 151.6 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| cross | 1,024 × 3 | 17,366.6 | 1,976.6 | 8.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 260.0 | 8.92× faster |
| any | 1,024 elements | 1,399.0 | 155.5 | 9.00× faster |
| 2D vector length (norm) | pre-existing rows | 732.7 | 80.4 | 9.11× faster |
| linalg.norm | 3 elements | 787.4 | 84.8 | 9.29× faster |
| 2D vector distance | pre-existing rows | 1,017.8 | 109.1 | 9.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| fabs | 1,024 elements | 2,126.5 | 226.5 | 9.39× faster |
| 3D vector distance | pre-existing rows | 1,014.4 | 106.6 | 9.52× faster |
| roll | 1,024 elements | 4,555.5 | 473.0 | 9.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 700.0 | 9.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,510.1 | 880.0 | 9.67× faster |
| interp.periodic | 3 elements | 5,595.5 | 573.5 | 9.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,680.0 | 170.0 | 9.88× faster |
| Output reuse: any | 512 × 3, float64 | 5,150.0 | 520.0 | 9.90× faster |
| Output reuse: mean | 8 × 3, float64 | 2,380.0 | 240.0 | 9.92× faster |
| distance | 3 elements | 1,090.5 | 109.2 | 9.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,925.0 | 190.0 | 10.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 700.0 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| all | 3 elements | 1,135.6 | 111.6 | 10.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 700.0 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.5 | 600.0 | 10.50× faster |
| linspace | 3 elements | 2,605.4 | 247.7 | 10.52× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,818.6 | 1,841.5 | 10.76× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,750.6 | 1,737.0 | 10.79× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 185.0 | 10.81× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 280.0 | 10.96× faster |
| Output reuse: all | 512 × 3, float64 | 5,285.1 | 480.0 | 11.01× faster |
| mean | 3 elements | 1,670.5 | 151.0 | 11.06× faster |
| linalg.det | 3 × 3 | 1,504.1 | 133.2 | 11.29× faster |
| determinant | 3 × 3 | 1,512.2 | 132.9 | 11.38× faster |
| nansum | 3 elements, finite/NaN | 2,385.0 | 208.5 | 11.44× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,135.2 | 2,420.0 | 11.63× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.1 | 470.0 | 11.72× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 230.0 | 11.96× faster |
| Output reuse: var | 8 × 3, float64 | 5,220.0 | 430.0 | 12.14× faster |
| normalize | 3 elements | 1,201.3 | 96.4 | 12.46× faster |
| unique: return counts | 8 elements | 5,130.0 | 410.0 | 12.51× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,590.3 | 2,440.0 | 12.54× faster |
| 3D vector normalization | pre-existing rows | 1,165.6 | 92.5 | 12.60× faster |
| 2D vector normalization | pre-existing rows | 1,165.3 | 91.7 | 12.71× faster |
| Arguments: unique equal nan | 8 elements | 5,000.0 | 390.0 | 12.82× faster |
| argwhere | 3 elements | 1,544.4 | 119.7 | 12.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,880.2 | 2,390.0 | 12.92× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,935.3 | 2,390.0 | 12.94× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,595.2 | 2,110.0 | 13.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,535.2 | 2,100.0 | 13.11× faster |
| random.randint | 3 elements | 2,777.0 | 209.5 | 13.26× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,915.1 | 590.0 | 13.42× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,810.2 | 2,070.1 | 13.43× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,825.2 | 2,070.0 | 13.44× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,720.1 | 630.0 | 13.84× faster |
| roll | 3 elements | 4,245.5 | 294.0 | 14.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 370.0 | 14.54× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,650.1 | 380.0 | 14.87× faster |
| tile | 3 elements | 2,047.5 | 137.5 | 14.89× faster |
| nanmax | 3 elements, finite/NaN | 1,652.0 | 110.5 | 14.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,625.1 | 370.0 | 15.20× faster |
| Arguments: unique options | 8 elements | 8,840.1 | 580.0 | 15.24× faster |
| nanmin | 3 elements, finite/NaN | 1,665.0 | 109.0 | 15.28× faster |
| Array protocol: contains | 3 int64 elements | 1,059.6 | 68.0 | 15.58× faster |
| Arguments: std correction | 8 × 3, float64 | 5,665.0 | 360.0 | 15.74× faster |
| Arguments: var correction | 8 × 3, float64 | 5,360.0 | 340.0 | 15.76× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,790.2 | 1,590.0 | 16.22× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,630.2 | 1,640.0 | 16.24× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,980.1 | 1,590.0 | 16.34× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,350.1 | 320.0 | 16.72× faster |
| unique | 1,024 elements | 8,239.7 | 485.2 | 16.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,555.2 | 1,550.0 | 17.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,090.2 | 810.0 | 21.10× faster |
| unique | 3 elements | 4,800.0 | 223.7 | 21.46× faster |
| std | 3 elements | 5,126.5 | 211.0 | 24.30× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,465.1 | 675.0 | 28.84× faster |
| unique: axis=0, return index | 8 × 2 | 15,845.1 | 520.0 | 30.47× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,035.2 | 710.0 | 31.04× faster |
| unique: axis=0, return counts | 512 × 2 | 134,345.9 | 4,280.0 | 31.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,746.1 | 4,570.0 | 32.33× faster |
| unique: axis=0, return counts | 8 × 2 | 17,970.1 | 530.0 | 33.91× faster |
| isclose | 3 elements | 8,996.6 | 258.0 | 34.87× faster |
| unique: axis=0, return index | 512 × 2 | 139,376.0 | 3,890.0 | 35.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 190,986.3 | 5,040.0 | 37.89× faster |
| allclose | 3 elements | 9,499.6 | 145.0 | 65.51× faster |
| 3D vector cross product | pre-existing rows | 11,012.1 | 94.9 | 116.04× faster |
| Array protocol: repr | 3 int64 elements | 12,755.1 | 107.6 | 118.54× faster |
| cross | 3 elements | 11,623.6 | 94.4 | 123.13× faster |
| coplanar | 4 points | 14,155.1 | 53.5 | 264.58× faster |
| coplanar | 1,024 points | 740,255.5 | 982.5 | 753.44× faster |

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
