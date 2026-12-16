# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.12× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 65.5 | 70.5 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 71.5 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 54.9 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,831.5 | 71,856.5 | 1.01× faster |
| Array method: tolist | 3 elements | 130.0 | 127.5 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,944.5 | 87,972.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 221.5 | 213.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,304.0 | 15,350.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 97.7 | 91.7 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,444.5 | 66,917.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,229.5 | 1,115.4 | 1.10× faster |
| Array method: transpose | 3 elements | 181.0 | 164.0 | 1.10× faster |
| Array method: reshape | 1,024 elements | 168.0 | 149.9 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 283.6 | 252.6 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,456.5 | 51,356.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 189.0 | 166.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,486.3 | 1,295.3 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.0 | 129.5 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 230.5 | 196.0 | 1.18× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 390.0 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,355.5 | 1,071.6 | 1.26× faster |
| Array method: ravel | 1,024 elements | 113.3 | 88.6 | 1.28× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 115.5 | 89.2 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| zeros | 1,024 elements | 212.3 | 162.2 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 640.0 | 1.31× faster |
| Array method: reshape | 3 elements | 167.8 | 127.7 | 1.31× faster |
| nvarray | 3 elements | 128.3 | 97.3 | 1.32× faster |
| true divide | 1,024 elements | 456.7 | 344.3 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,500.0 | 1.33× faster |
| divide | 1,024 elements | 452.9 | 338.7 | 1.34× faster |
| empty | 3 elements | 123.8 | 92.4 | 1.34× faster |
| isnan | 1,024 elements | 359.5 | 266.5 | 1.35× faster |
| nvarray | 1,024 elements | 200.9 | 148.1 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| empty | 1,024 elements | 154.8 | 113.1 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 715.0 | 520.0 | 1.38× faster |
| minimum | 1,024 elements | 460.3 | 333.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,105.0 | 9,450.0 | 1.39× faster |
| atleast 1d | 1,024 elements | 205.0 | 147.0 | 1.39× faster |
| random.seed | seed value | 1,329.5 | 951.5 | 1.40× faster |
| maximum | 1,024 elements | 463.2 | 331.2 | 1.40× faster |
| count nonzero | 1,024 elements | 507.0 | 362.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| square | 1,024 elements | 392.0 | 280.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,650.0 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,270.0 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,170.0 | 9,265.0 | 1.42× faster |
| logical xor | 1,024 elements | 900.5 | 631.7 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,305.0 | 9,330.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| zeros | 3 elements | 129.5 | 90.6 | 1.43× faster |
| add | 1,024 elements | 435.6 | 304.3 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,191.5 | 831.5 | 1.43× faster |
| sqrt | 1,024 elements | 570.7 | 397.6 | 1.44× faster |
| pow | 1,024 elements | 6,814.3 | 4,726.6 | 1.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 940.0 | 1.45× faster |
| multiply | 1,024 elements | 458.2 | 315.3 | 1.45× faster |
| less | 1,024 elements | 406.0 | 279.3 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| operator.floordiv | 1,024 elements | 1,220.0 | 836.1 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 650.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| flip | 3 elements | 345.0 | 235.5 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| equal | 1,024 elements | 401.3 | 271.9 | 1.48× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,945.2 | 1,991.3 | 1.48× faster |
| array | 3 elements | 217.2 | 146.7 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| atleast 1d | 3 elements | 207.0 | 139.5 | 1.48× faster |
| flip | 1,024 elements | 348.0 | 234.5 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 215.0 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,460.0 | 1.49× faster |
| remainder | 3 elements | 260.2 | 174.1 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,330.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| integer equal | 1,024 elements, int64 | 400.1 | 265.8 | 1.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 6,600.0 | 1.52× faster |
| arcsin | 1,024 elements | 4,084.5 | 2,684.5 | 1.52× faster |
| power | 1,024 elements | 6,823.4 | 4,479.4 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,125.0 | 4,660.0 | 1.53× faster |
| Array method: copy | 3 elements | 170.3 | 111.3 | 1.53× faster |
| float64 | scalar 1,024 | 122.5 | 80.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 414.8 | 270.5 | 1.53× faster |
| isinf | 1,024 elements | 370.5 | 241.5 | 1.53× faster |
| float64 | scalar 3 | 122.0 | 79.5 | 1.53× faster |
| mod | 3 elements | 263.2 | 171.5 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 2,450.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| random.rand | 1,024 elements | 3,796.0 | 2,466.5 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 400.3 | 259.9 | 1.54× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 285.0 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 550.0 | 1.55× faster |
| degrees | 3 elements | 220.4 | 142.5 | 1.55× faster |
| greater equal | 1,024 elements | 400.5 | 258.4 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 3,755.0 | 1.55× faster |
| integer operator.subtract | 1,024 elements, int64 | 488.4 | 314.7 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 470.0 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 3,990.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 404.9 | 260.5 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 420.0 | 270.0 | 1.56× faster |
| greater | 1,024 elements | 401.8 | 257.9 | 1.56× faster |
| radians | 3 elements | 214.0 | 137.3 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,740.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,250.0 | 800.0 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| deg2rad | 3 elements | 220.7 | 141.2 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Array method: astype | 1,024 elements | 487.6 | 311.1 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,150.0 | 1.57× faster |
| indices | 32 × 32 | 2,373.5 | 1,500.5 | 1.58× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| integer operator.less | 1,024 elements, int64 | 410.1 | 258.3 | 1.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 850.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 415.6 | 261.4 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| bitwise and | 1,024 elements | 487.5 | 305.7 | 1.59× faster |
| floor divide | 1,024 elements | 4,840.9 | 3,034.9 | 1.60× faster |
| arctan | 1,024 elements | 3,433.5 | 2,150.0 | 1.60× faster |
| Array method: flatten | 3 elements | 182.4 | 114.2 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| iterable | 1,024 elements | 112.0 | 70.0 | 1.60× faster |
| Array method: all | 1,024 elements | 783.4 | 488.4 | 1.60× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| iterable | 3 elements | 112.5 | 70.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 342.9 | 212.9 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 493.2 | 305.6 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 650.0 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.1 | 262.9 | 1.62× faster |
| integer multiply | 1,024 elements, int64 | 617.0 | 381.4 | 1.62× faster |
| rad2deg | 3 elements | 232.2 | 143.5 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| var | 3 elements | 4,876.5 | 3,009.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 580.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 9,200.0 | 1.63× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.0 | 310.2 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 444.3 | 272.3 | 1.63× faster |
| less equal | 1,024 elements | 429.6 | 263.1 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,800.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| fmin | 1,024 elements | 455.5 | 276.0 | 1.65× faster |
| bitwise or | 1,024 elements | 480.1 | 290.9 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Array method: flatten | 1,024 elements | 335.3 | 202.9 | 1.65× faster |
| bincount | 3 elements | 239.5 | 144.5 | 1.66× faster |
| Arguments: empty like shape | 512 × 3, float64 | 365.0 | 220.0 | 1.66× faster |
| operator.xor | 1,024 elements | 498.0 | 300.1 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.5 | 5,600.0 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.9 | 289.0 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 435.7 | 261.8 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 454.9 | 273.1 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,850.0 | 7,100.0 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,360.0 | 9,200.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,965.0 | 4,140.0 | 1.68× faster |
| take | 1,024 elements | 1,353.5 | 804.0 | 1.68× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 405.0 | 240.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| fmax | 1,024 elements | 450.0 | 266.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.6 | 128.7 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 642.7 | 377.9 | 1.70× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,720.4 | 1,595.4 | 1.71× faster |
| bitwise xor | 1,024 elements | 518.4 | 303.8 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| integer minimum | 1,024 elements, int64 | 425.9 | 249.4 | 1.71× faster |
| fabs | 3 elements | 228.0 | 133.5 | 1.71× faster |
| signbit | 1,024 elements | 330.0 | 193.0 | 1.71× faster |
| arcsinh | 1,024 elements | 6,839.0 | 3,995.5 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,935.0 | 1,130.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,300.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| integer add | 3 elements, int64 | 241.8 | 140.4 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 448.4 | 260.3 | 1.72× faster |
| integer multiply | 3 elements, int64 | 241.2 | 139.7 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| round.decimals | 1,024 elements | 2,337.5 | 1,346.0 | 1.74× faster |
| floor divide | 3 elements | 262.3 | 151.0 | 1.74× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 345.0 | 1.74× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 1,770.0 | 1,015.0 | 1.74× faster |
| fmin.different | 1,024 elements | 420.0 | 240.5 | 1.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| isfinite | 1,024 elements | 362.0 | 206.5 | 1.75× faster |
| logical and | 1,024 elements | 796.3 | 453.7 | 1.76× faster |
| frombuffer.writable | 3 elements | 194.0 | 110.5 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,600.0 | 1.76× faster |
| Arguments: astype dtype | 8 × 3, float64 | 255.0 | 145.0 | 1.76× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,290.0 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 194.0 | 110.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,970.0 | 1.76× faster |
| trunc | 3 elements | 239.0 | 135.5 | 1.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 740.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.6 | 261.0 | 1.77× faster |
| operator.divmod | 3 elements | 572.7 | 323.1 | 1.77× faster |
| true divide | 3 elements | 247.4 | 139.5 | 1.77× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,639.6 | 2,606.0 | 1.78× faster |
| not equal | 1,024 elements | 463.7 | 260.2 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| trunc | 1,024 elements | 386.5 | 215.5 | 1.79× faster |
| var | 1,024 elements | 6,336.0 | 3,529.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| logical xor | 3 elements | 255.0 | 141.6 | 1.80× faster |
| subtract | 1,024 elements | 441.7 | 244.6 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 432.0 | 238.7 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| integer subtract | 3 elements, int64 | 258.3 | 142.5 | 1.81× faster |
| divide | 3 elements | 237.1 | 130.5 | 1.82× faster |
| integer add | 1,024 elements, int64 | 499.4 | 274.8 | 1.82× faster |
| logical or | 1,024 elements | 796.5 | 438.2 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| arctan2 | 3 elements | 257.3 | 141.0 | 1.82× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,315.0 | 720.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| logical not | 1,024 elements | 669.3 | 365.0 | 1.83× faster |
| integer power | 3 elements, int64 | 239.5 | 130.5 | 1.84× faster |
| rint | 1,024 elements | 387.5 | 211.0 | 1.84× faster |
| integer pow | 3 elements, int64 | 240.3 | 130.8 | 1.84× faster |
| sinh | 3 elements | 248.5 | 135.0 | 1.84× faster |
| atleast 2d | 3 elements | 376.5 | 204.5 | 1.84× faster |
| around.decimals | 1,024 elements | 2,329.0 | 1,264.5 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,150.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 325.0 | 1.85× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| integer operator.add | 1,024 elements, int64 | 483.3 | 260.6 | 1.85× faster |
| integer divmod | 3 elements, int64 | 546.0 | 294.4 | 1.85× faster |
| ndim | 3 elements | 159.5 | 86.0 | 1.85× faster |
| ndim | 1,024 elements | 160.5 | 86.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 420.0 | 1.86× faster |
| fmax | 3 elements | 266.5 | 143.5 | 1.86× faster |
| Array method: min | 1,024 elements | 466.9 | 251.4 | 1.86× faster |
| atleast 2d | 1,024 elements | 384.5 | 207.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| empty like | 3 elements | 204.0 | 109.5 | 1.86× faster |
| abs | 1,024 elements | 380.4 | 203.7 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,910.0 | 4,230.0 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| arcsinh | 3 elements | 255.0 | 136.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 325.0 | 1.88× faster |
| concatenate | 1,024 elements | 699.5 | 372.5 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 820.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 415.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,240.0 | 3,850.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,150.0 | 1.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,100.0 | 1.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 595.0 | 315.0 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,210.2 | 638.8 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| fmin | 3 elements | 277.0 | 145.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 640.0 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 1,280.1 | 671.5 | 1.91× faster |
| random.uniform | 1,024 elements | 4,789.5 | 2,509.5 | 1.91× faster |
| Output reuse: exp | 512 × 3, float64 | 4,600.0 | 2,410.0 | 1.91× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 367.1 | 191.9 | 1.91× faster |
| copy | 1,024 elements | 456.5 | 238.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| Arguments: take clip | 512 × 3, float64 | 1,960.0 | 1,020.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| bitwise xor | 3 elements | 241.6 | 125.6 | 1.92× faster |
| rint | 3 elements | 230.5 | 119.5 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| fromiter | 3 elements | 431.0 | 223.0 | 1.93× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| negative | 1,024 elements | 371.6 | 191.9 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| log10 | 3 elements | 244.0 | 125.5 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 5,700.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: less equal | 512 × 3, float64 | 605.0 | 310.0 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,251.4 | 640.7 | 1.95× faster |
| Array method: max | 1,024 elements | 467.3 | 239.2 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 239.7 | 122.6 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,950.0 | 5,600.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,150.0 | 5,700.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,450.0 | 5,850.0 | 1.96× faster |
| signbit | 3 elements | 233.5 | 119.0 | 1.96× faster |
| Array method: astype | 3 elements | 234.7 | 119.3 | 1.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| expm1 | 3 elements | 241.5 | 122.5 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 5,700.0 | 1.97× faster |
| log1p | 3 elements | 245.0 | 124.0 | 1.98× faster |
| logical or | 3 elements | 266.6 | 134.9 | 1.98× faster |
| ceil | 1,024 elements | 373.1 | 188.5 | 1.98× faster |
| hypot | 3 elements | 243.9 | 123.1 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 570.0 | 1.98× faster |
| Output reuse: invert | 512 × 3, int64 | 575.0 | 290.0 | 1.98× faster |
| bitwise and | 3 elements | 248.3 | 125.1 | 1.98× faster |
| absolute | 1,024 elements | 377.2 | 189.9 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,690.0 | 1.99× faster |
| right shift | 3 elements | 254.8 | 128.2 | 1.99× faster |
| logical and | 3 elements | 253.7 | 127.6 | 1.99× faster |
| log1p | 1,024 elements | 4,965.5 | 2,496.0 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| arctan | 3 elements | 238.5 | 119.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,927.5 | 1,958.9 | 2.00× faster |
| sign | 1,024 elements | 690.1 | 343.8 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,300.0 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 394.0 | 196.0 | 2.01× faster |
| integer operator.multiply | 3 elements, int64 | 270.8 | 134.7 | 2.01× faster |
| bitwise or | 3 elements | 242.8 | 120.7 | 2.01× faster |
| isfinite | 3 elements | 241.5 | 120.0 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,570.0 | 780.0 | 2.01× faster |
| exp | 1,024 elements | 3,196.0 | 1,587.0 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 268.7 | 133.4 | 2.01× faster |
| isinf | 3 elements | 242.0 | 120.0 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| log | 3 elements | 239.5 | 118.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,950.0 | 5,400.0 | 2.03× faster |
| integer mod | 3 elements, int64 | 241.2 | 118.8 | 2.03× faster |
| Output reuse: isfinite | 8 × 3, float64 | 315.0 | 155.0 | 2.03× faster |
| Output reuse: invert | 8 × 3, int64 | 305.0 | 150.0 | 2.03× faster |
| square | 3 elements | 243.0 | 119.5 | 2.03× faster |
| isnan | 3 elements | 242.0 | 119.0 | 2.03× faster |
| exp | 3 elements | 239.0 | 117.5 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 409.6 | 201.1 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| tan | 3 elements | 218.0 | 106.9 | 2.04× faster |
| integer remainder | 3 elements, int64 | 240.5 | 117.8 | 2.04× faster |
| floor | 1,024 elements | 369.8 | 181.1 | 2.04× faster |
| sin | 3 elements | 218.3 | 106.8 | 2.04× faster |
| integer not equal | 3 elements, int64 | 254.1 | 124.2 | 2.05× faster |
| integer equal | 3 elements, int64 | 244.1 | 119.3 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 243.5 | 119.0 | 2.05× faster |
| arcsin | 3 elements | 253.0 | 123.5 | 2.05× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| logical not | 3 elements | 219.7 | 106.6 | 2.06× faster |
| integer less equal | 3 elements, int64 | 242.6 | 117.7 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 436.9 | 211.9 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 460.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| integer less | 3 elements, int64 | 243.7 | 117.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.subtract | 3 elements, int64 | 268.7 | 129.6 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,500.0 | 2.08× faster |
| less | 3 elements | 248.8 | 119.7 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 500.0 | 2.08× faster |
| tan | 1,024 elements | 4,350.0 | 2,090.8 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,800.0 | 2.09× faster |
| log2 | 3 elements | 247.5 | 118.5 | 2.09× faster |
| bitwise not | 3 elements | 219.0 | 104.8 | 2.09× faster |
| operator.right shift | 3 elements | 268.4 | 128.4 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 260.0 | 124.3 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| arccos | 3 elements | 223.0 | 106.5 | 2.09× faster |
| not equal | 3 elements | 256.0 | 122.2 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| cos | 3 elements | 229.7 | 109.4 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: ceil | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 280.1 | 133.3 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 4,810.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| fmin.different | 3 elements | 242.0 | 115.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,700.0 | 2.11× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| positive | 3 elements | 226.3 | 107.2 | 2.11× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| greater equal | 3 elements | 247.3 | 116.9 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| left shift | 3 elements | 257.2 | 121.4 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| equal | 3 elements | 247.0 | 116.5 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,430.0 | 1,145.0 | 2.12× faster |
| expm1 | 1,024 elements | 3,834.5 | 1,805.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,600.0 | 2.12× faster |
| isscalar | 3 elements | 528.0 | 248.0 | 2.13× faster |
| integer positive | 3 elements, int64 | 217.1 | 101.9 | 2.13× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer minimum | 3 elements, int64 | 241.4 | 113.0 | 2.14× faster |
| integer greater | 3 elements, int64 | 250.5 | 117.2 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,800.0 | 2.14× faster |
| empty like | 1,024 elements | 232.0 | 108.5 | 2.14× faster |
| invert | 3 elements | 214.5 | 100.3 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| interp.periodic | 1,024 elements | 24,966.5 | 11,654.0 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| concatenate | 3 elements | 397.5 | 185.5 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,550.0 | 2.14× faster |
| operator.floordiv | 3 elements | 268.1 | 124.9 | 2.15× faster |
| left shift | 1,024 elements | 517.6 | 241.1 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,400.0 | 2.15× faster |
| right shift | 1,024 elements | 555.2 | 258.3 | 2.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| copy | 3 elements | 301.0 | 140.0 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 285.8 | 132.8 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| column stack | 1,024 elements | 1,675.0 | 777.5 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,350.0 | 4,800.0 | 2.16× faster |
| integer absolute | 3 elements, int64 | 217.6 | 100.9 | 2.16× faster |
| less equal | 3 elements | 260.9 | 120.9 | 2.16× faster |
| integer negative | 3 elements, int64 | 217.2 | 100.6 | 2.16× faster |
| isscalar | 1,024 elements | 526.0 | 243.0 | 2.16× faster |
| bitwise invert | 3 elements | 217.3 | 100.3 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 267.9 | 123.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 4,700.0 | 2.17× faster |
| greater | 3 elements | 248.6 | 114.5 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,680.0 | 2.18× faster |
| size | 1,024 elements | 197.0 | 90.5 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,600.0 | 2.18× faster |
| operator.right shift | 1,024 elements | 564.4 | 258.7 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| maximum | 3 elements | 256.6 | 117.6 | 2.18× faster |
| size | 3 elements | 197.5 | 90.5 | 2.18× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 490.0 | 2.18× faster |
| Output reuse: cos | 512 × 3, float64 | 5,505.0 | 2,520.0 | 2.18× faster |
| minimum | 3 elements | 259.4 | 118.6 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,200.0 | 2.19× faster |
| sign | 3 elements | 230.5 | 104.8 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 200.0 | 2.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,910.0 | 1,320.0 | 2.20× faster |
| operator.left shift | 3 elements | 271.9 | 123.2 | 2.21× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D vector absolute value | pre-existing rows | 216.7 | 98.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| operator.left shift | 1,024 elements | 528.6 | 238.6 | 2.22× faster |
| 3D vector absolute value | pre-existing rows | 218.9 | 98.7 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 5,500.0 | 2.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.2 | 120.4 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| operator.xor | 3 elements | 272.7 | 122.2 | 2.23× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 690.0 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.4 | 119.3 | 2.23× faster |
| integer maximum | 3 elements, int64 | 251.4 | 112.5 | 2.23× faster |
| integer operator.less | 3 elements, int64 | 262.6 | 117.4 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 9,400.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 267.8 | 119.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 4,700.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 106.5 | 2.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.0 | 470.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,850.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 218.7 | 96.6 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 266.6 | 117.7 | 2.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 750.0 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 441.7 | 194.6 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| negative | 3 elements | 221.4 | 96.4 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 269.9 | 116.7 | 2.31× faster |
| copysign | 1,024 elements | 711.0 | 307.0 | 2.32× faster |
| sqrt | 3 elements | 223.5 | 96.2 | 2.32× faster |
| abs | 3 elements | 219.5 | 94.4 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| arange | 3 elements | 273.1 | 117.2 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| result type | 3 elements | 165.4 | 70.8 | 2.34× faster |
| result type | 1,024 elements | 165.4 | 70.7 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,710.0 | 2.34× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| integer absolute | 1,024 elements, int64 | 459.3 | 194.7 | 2.36× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,500.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| copysign | 3 elements | 259.0 | 109.5 | 2.37× faster |
| integer operator.invert | 1,024 elements, int64 | 449.4 | 189.9 | 2.37× faster |
| floor | 3 elements | 227.2 | 96.0 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| bitwise not | 1,024 elements | 461.9 | 194.5 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 400.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| integer operator.absolute | 1,024 elements, int64 | 455.7 | 191.7 | 2.38× faster |
| arccos | 1,024 elements | 4,352.7 | 1,829.6 | 2.38× faster |
| ceil | 3 elements | 228.5 | 96.0 | 2.38× faster |
| 3D vector unary plus | pre-existing rows | 249.9 | 104.9 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| 2D vector unary plus | pre-existing rows | 247.8 | 103.9 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,550.0 | 4,000.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| integer operator.equal | 3 elements, int64 | 278.2 | 116.3 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 461.1 | 192.7 | 2.39× faster |
| operator.divmod | 1,024 elements | 2,021.4 | 844.5 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 235.4 | 98.0 | 2.40× faster |
| divmod | 1,024 elements | 5,183.5 | 2,153.9 | 2.41× faster |
| absolute | 3 elements | 229.4 | 95.3 | 2.41× faster |
| invert | 1,024 elements | 453.8 | 188.5 | 2.41× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| bitwise invert | 1,024 elements | 447.0 | 185.4 | 2.41× faster |
| power | 3 elements | 271.6 | 112.5 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| vstack | 1,024 elements | 1,620.0 | 670.0 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 605.0 | 250.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 250.2 | 103.1 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 279.9 | 115.3 | 2.43× faster |
| hypot | 1,024 elements | 4,246.0 | 1,748.3 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 455.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,148.0 | 3,747.5 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,500.0 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 670.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,090.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 244.2 | 99.2 | 2.46× faster |
| Output reuse: log | 512 × 3, float64 | 5,270.0 | 2,140.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,050.0 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 237.8 | 96.3 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| pow | 3 elements | 264.5 | 107.0 | 2.47× faster |
| Array method: max | 3 elements | 371.9 | 150.2 | 2.48× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,005.0 | 3,230.0 | 2.48× faster |
| integer divmod | 1,024 elements, int64 | 1,927.8 | 776.7 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,900.0 | 2.49× faster |
| repeat | 1,024 elements | 1,847.5 | 742.5 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,850.0 | 2.49× faster |
| reshape | 1,024 elements | 502.0 | 201.5 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,792.0 | 716.5 | 2.50× faster |
| add | 3 elements | 255.4 | 102.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,550.0 | 2.52× faster |
| array equiv | 1,024 elements | 1,253.0 | 496.5 | 2.52× faster |
| Array method: min | 3 elements | 388.2 | 153.1 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| array equal | 1,024 elements | 1,071.0 | 420.5 | 2.55× faster |
| 3D vector negation | pre-existing rows | 236.5 | 92.8 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| diag | 32 elements | 935.0 | 365.0 | 2.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 820.0 | 320.0 | 2.56× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 490.0 | 2.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,235.0 | 480.0 | 2.57× faster |
| unravel index | 3 elements | 510.0 | 197.5 | 2.58× faster |
| around.decimals | 3 elements | 1,654.5 | 640.5 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| log | 1,024 elements | 3,652.5 | 1,413.5 | 2.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,600.0 | 2.59× faster |
| log2 | 1,024 elements | 3,651.0 | 1,411.0 | 2.59× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 305.0 | 2.59× faster |
| 2D vector negation | pre-existing rows | 238.5 | 92.0 | 2.59× faster |
| shape | 3 elements | 181.5 | 70.0 | 2.59× faster |
| round.decimals | 3 elements | 1,659.5 | 640.0 | 2.59× faster |
| shape | 1,024 elements | 180.5 | 69.5 | 2.60× faster |
| column stack | 3 elements | 1,128.5 | 434.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: multiply | 8 × 3, float64 | 455.0 | 175.0 | 2.60× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,030.0 | 2.60× faster |
| cos | 1,024 elements | 4,221.6 | 1,621.5 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 830.0 | 2.61× faster |
| Output reuse: sum | 512 × 3, float64 | 4,710.0 | 1,805.0 | 2.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 700.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| bool | scalar 1,024 | 187.0 | 71.5 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,700.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| bool | scalar 3 | 186.5 | 71.0 | 2.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,655.0 | 630.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,300.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 690.0 | 2.64× faster |
| subtract | 3 elements | 246.7 | 93.5 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 295.0 | 2.64× faster |
| full | 1,024 elements | 710.0 | 268.5 | 2.64× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,600.0 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 850.0 | 2.65× faster |
| Array method: prod | 3 elements | 442.5 | 166.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 810.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| divmod | 3 elements | 545.6 | 204.4 | 2.67× faster |
| multiply | 3 elements | 260.1 | 97.4 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.0 | 6,380.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,125.0 | 420.0 | 2.68× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 290.0 | 2.69× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,740.0 | 1,390.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 890.0 | 2.70× faster |
| nonzero | 3 elements | 411.5 | 152.5 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| sinh | 1,024 elements | 6,450.0 | 2,387.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 285.5 | 105.5 | 2.71× faster |
| ones | 1,024 elements | 778.0 | 287.4 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.0 | 730.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,450.0 | 2.72× faster |
| Arguments: unique equal nan | 512 elements | 7,320.0 | 2,680.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| sin | 1,024 elements | 3,906.6 | 1,429.1 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,560.0 | 2.74× faster |
| arctan2 | 1,024 elements | 8,395.0 | 3,064.4 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,950.0 | 4,350.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| vstack | 3 elements | 1,278.0 | 463.0 | 2.76× faster |
| Output reuse: sin | 512 × 3, float64 | 6,165.0 | 2,230.0 | 2.76× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 600.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,750.0 | 4,600.0 | 2.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 393.3 | 141.8 | 2.77× faster |
| frombuffer | 3 elements | 230.5 | 83.0 | 2.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,600.0 | 2.78× faster |
| frombuffer | 1,024 elements | 229.5 | 82.5 | 2.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| reshape | 3 elements | 522.0 | 185.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,000.0 | 2.83× faster |
| outer | 1,024 elements | 6,390.5 | 2,255.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: logical not | 512 × 3, float64 | 935.0 | 330.0 | 2.83× faster |
| array equiv | 3 elements | 1,030.5 | 363.5 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| count nonzero | 3 elements | 219.0 | 77.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| full like | 1,024 elements | 851.0 | 299.0 | 2.85× faster |
| Output reuse: std | 512 × 3, float64 | 14,720.0 | 5,165.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| normalize | 1,024 elements | 1,852.2 | 647.3 | 2.86× faster |
| 3D vector addition | pre-existing rows | 270.4 | 94.3 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,749.5 | 610.0 | 2.87× faster |
| eye | 32 × 32 | 993.0 | 346.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,350.0 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,015.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| 3D vector subtraction | pre-existing rows | 275.6 | 95.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D vector addition | pre-existing rows | 270.2 | 93.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| stack | 1,024 elements | 1,802.1 | 620.9 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Array method: any | 3 elements | 744.0 | 255.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| diag | 3 elements | 760.5 | 259.5 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 760.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,793.5 | 610.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,350.0 | 4,200.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| integer power | 1,024 elements, int64 | 1,485.9 | 504.3 | 2.95× faster |
| all | 1,024 elements | 1,317.1 | 446.6 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| transpose | 16 × 64 | 313.5 | 106.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| transpose | 1 × 3 | 312.5 | 105.5 | 2.96× faster |
| 2D vector subtraction | pre-existing rows | 281.3 | 94.8 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,850.0 | 5,000.0 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| diagonal | 1 × 3 | 501.0 | 167.5 | 2.99× faster |
| eye | 2 × 2 | 748.5 | 250.0 | 2.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.6 | 89.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,350.0 | 450.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: interp period | 512 elements | 9,540.0 | 3,180.0 | 3.00× faster |
| arange | 1,024 elements | 623.9 | 207.5 | 3.01× faster |
| Array method: sum | 1,024 elements | 516.6 | 171.4 | 3.01× faster |
| int64 | scalar 3 | 214.0 | 71.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 5,000.0 | 3.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.8 | 89.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| intp | scalar 3 | 214.0 | 70.5 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,000.0 | 3.04× faster |
| intp | scalar 1,024 | 211.5 | 69.5 | 3.04× faster |
| integer pow | 1,024 elements, int64 | 1,500.6 | 492.4 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| Arguments: take clip | 8 × 3, float64 | 825.0 | 270.0 | 3.06× faster |
| int64 | scalar 1,024 | 215.5 | 70.5 | 3.06× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 520.0 | 170.0 | 3.06× faster |
| array equal | 3 elements | 844.0 | 275.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| diagonal | 32 × 32 | 512.0 | 166.5 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 480.0 | 3.08× faster |
| Array protocol: iter | 3 int64 elements | 479.9 | 155.6 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| Output reuse: round | 512 × 3, float64 | 930.0 | 300.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 492.6 | 158.4 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,700.0 | 4,720.0 | 3.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| isneginf | 1,024 elements | 1,103.0 | 353.5 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| positive | 1,024 elements | 635.4 | 202.8 | 3.13× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 150.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,770.0 | 4,700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,800.0 | 3.15× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 200.0 | 3.15× faster |
| random.rand | 3 elements | 402.0 | 127.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| integer operator.power | 1,024 elements, int64 | 1,513.4 | 479.8 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 4,800.0 | 3.16× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,020.0 | 640.0 | 3.16× faster |
| matmul | 3 elements | 455.1 | 144.1 | 3.16× faster |
| 2D vector addition | indexed row, tuple as right operand | 505.9 | 160.0 | 3.16× faster |
| random.randint | 1,024 elements | 8,714.0 | 2,754.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| stack | 3 elements | 1,377.4 | 433.9 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 800.0 | 3.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.1 | 163.3 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 670.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,100.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 3,275.0 | 1,015.0 | 3.23× faster |
| cumprod | 1,024 elements | 4,507.6 | 1,395.0 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 470.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| trace | 32 × 32 | 763.0 | 235.5 | 3.24× faster |
| sort | 3 elements, non-monotonic | 573.5 | 176.5 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,800.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 950.0 | 3.26× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,750.0 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: mean | 512 × 3, float64 | 5,915.0 | 1,805.0 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| ix  | 1,024 elements | 1,685.3 | 512.7 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 380.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,240.0 | 680.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,200.0 | 3.30× faster |
| integer remainder | 1,024 elements, int64 | 1,631.2 | 494.6 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,640.0 | 4,730.0 | 3.31× faster |
| squeeze | 1 × 3 | 233.5 | 70.5 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| argmax | 1,024 elements | 1,059.5 | 318.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 540.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| integer mod | 1,024 elements, int64 | 1,637.8 | 491.3 | 3.33× faster |
| trace | 1 × 3 | 737.0 | 221.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 2,115.0 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 610.0 | 3.34× faster |
| Array method: sum | 3 elements | 360.0 | 107.6 | 3.35× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.1 | 152.3 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 2,100.0 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,560.0 | 2,250.0 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.6 | 148.9 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 533.4 | 158.1 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as left operand | 524.4 | 155.2 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,662.0 | 491.5 | 3.38× faster |
| Array protocol: repr | 1,024 int64 elements | 18,472.0 | 5,459.0 | 3.38× faster |
| Array method: any | 1,024 elements | 873.0 | 257.5 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 530.7 | 156.3 | 3.40× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 350.0 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 524.5 | 154.0 | 3.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| ix  | 3 elements | 1,659.9 | 486.8 | 3.41× faster |
| 3D vector addition | indexed row, tuple as right operand | 522.7 | 153.2 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,650.6 | 483.4 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| where | 3 elements | 491.3 | 143.7 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 548.4 | 160.1 | 3.43× faster |
| fliplr | 3 elements | 277.5 | 81.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| fliplr | 1,024 elements | 278.0 | 80.5 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.8 | 149.4 | 3.47× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.5 | 153.1 | 3.48× faster |
| mod | 1,024 elements | 5,118.5 | 1,467.5 | 3.49× faster |
| remainder | 1,024 elements | 5,127.9 | 1,465.9 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| nonzero | 1,024 elements | 2,286.0 | 652.5 | 3.50× faster |
| frombuffer.offset | 1,024 elements | 431.5 | 122.5 | 3.52× faster |
| Arguments: searchsorted right | 512 elements | 775.0 | 220.0 | 3.52× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 537.6 | 152.3 | 3.53× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,710.0 | 1,330.0 | 3.54× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 550.0 | 3.55× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 600.0 | 3.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 290.0 | 3.55× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 290.0 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 6,965.0 | 1,960.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| vecdot | 3 elements | 400.0 | 112.5 | 3.56× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| flatnonzero | 3 elements | 748.0 | 210.0 | 3.56× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,745.0 | 1,330.0 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 549.8 | 154.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| log10 | 1,024 elements | 5,250.0 | 1,467.0 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.6 | 153.4 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,800.0 | 3.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,115.0 | 590.0 | 3.58× faster |
| frombuffer.offset | 3 elements | 437.5 | 122.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| linspace: dtype=int64 | 512 samples | 3,975.0 | 1,100.0 | 3.61× faster |
| squared distance | 1,024 elements | 1,227.7 | 339.1 | 3.62× faster |
| diff | 1,024 elements | 1,639.5 | 452.5 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| ones like | 1,024 elements | 1,016.0 | 279.5 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.2 | 118.0 | 3.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.5 | 118.9 | 3.65× faster |
| broadcast arrays | 3 elements | 928.0 | 254.5 | 3.65× faster |
| integer operator.matmul | 3 elements, int64 | 459.5 | 126.0 | 3.65× faster |
| linspace: retstep=True | 512 samples | 3,035.0 | 830.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| moveaxis | 16 × 64 | 2,002.5 | 545.5 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 425.5 | 115.7 | 3.68× faster |
| deg2rad | 1,024 elements | 1,185.4 | 321.8 | 3.68× faster |
| broadcast arrays | 1,024 elements | 928.5 | 251.5 | 3.69× faster |
| where | 1,024 elements | 1,063.0 | 287.7 | 3.69× faster |
| moveaxis | 1 × 3 | 2,024.5 | 547.5 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,760.0 | 475.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,990.0 | 1,880.0 | 3.72× faster |
| integer divide | 3 elements, int64 | 520.7 | 140.0 | 3.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| meshgrid | two 32-element vectors | 7,813.0 | 2,099.5 | 3.72× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,350.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.1 | 112.7 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.3 | 115.9 | 3.73× faster |
| hstack | 1,024 elements | 1,343.3 | 360.1 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 960.0 | 3.74× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,350.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 825.0 | 220.0 | 3.75× faster |
| fromiter | 1,024 elements | 13,446.5 | 3,579.0 | 3.76× faster |
| integer true divide | 3 elements, int64 | 544.4 | 144.5 | 3.77× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.7 | 119.6 | 3.77× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| matmul | 1,024 elements | 882.4 | 232.8 | 3.79× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,820.0 | 480.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,550.0 | 3.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 450.0 | 118.2 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| flatnonzero | 1,024 elements | 2,697.0 | 707.0 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector subtraction | existing row, tuple as right operand | 453.2 | 118.5 | 3.82× faster |
| 2D vector addition | existing row, tuple as left operand | 435.1 | 113.7 | 3.83× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,340.0 | 350.0 | 3.83× faster |
| identity | 32 × 32 | 1,426.5 | 372.0 | 3.83× faster |
| linalg.norm | 1,024 elements | 1,199.0 | 312.3 | 3.84× faster |
| broadcast shapes | 1,024 elements | 889.5 | 231.5 | 3.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 437.1 | 113.7 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 770.0 | 200.0 | 3.85× faster |
| broadcast shapes | 3 elements | 896.5 | 232.5 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| radians | 1,024 elements | 1,179.3 | 305.3 | 3.86× faster |
| isposinf | 1,024 elements | 1,366.5 | 353.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| ravel multi index | 3 elements | 631.5 | 162.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.1 | 113.9 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| diff | 3 elements | 1,380.0 | 350.5 | 3.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 452.9 | 114.8 | 3.95× faster |
| 2D vector addition | existing row, tuple as right operand | 454.0 | 113.9 | 3.99× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.4 | 110.4 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 537.9 | 134.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 605.0 | 4.00× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,120.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as left operand | 459.8 | 114.5 | 4.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,000.0 | 4.05× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,420.0 | 350.0 | 4.06× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,505.1 | 370.0 | 4.07× faster |
| rollaxis | 16 × 64 | 494.5 | 121.5 | 4.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,900.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 14,320.0 | 3,480.0 | 4.11× faster |
| take | 3 elements | 682.0 | 165.5 | 4.12× faster |
| expand dims | 3 elements | 1,183.0 | 287.0 | 4.12× faster |
| identity | 2 × 2 | 1,112.5 | 269.0 | 4.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 350.0 | 4.14× faster |
| rollaxis | 1 × 3 | 504.0 | 121.5 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| Array method: all | 3 elements | 648.9 | 155.4 | 4.18× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 680.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| ptp | 1,024 elements | 1,535.0 | 365.0 | 4.21× faster |
| Arguments: var correction | 512 × 3, float64 | 14,265.0 | 3,390.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,160.0 | 3,360.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 485.2 | 114.9 | 4.22× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,015.0 | 950.0 | 4.23× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,120.0 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,850.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 950.0 | 4.26× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 190.0 | 4.26× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,940.0 | 6,775.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 440.0 | 4.30× faster |
| round | 1,024 elements | 862.5 | 200.6 | 4.30× faster |
| unique: return index | 512 elements | 8,620.0 | 2,000.0 | 4.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 650.0 | 4.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,889.0 | 5,042.9 | 4.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 530.0 | 4.36× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,900.0 | 7,070.0 | 4.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 290.0 | 4.38× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| expand dims | 1,024 elements | 1,176.5 | 268.0 | 4.39× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,935.0 | 440.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,451.5 | 1,010.0 | 4.41× faster |
| around | 1,024 elements | 948.0 | 215.0 | 4.41× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,090.0 | 3,405.0 | 4.43× faster |
| operator.matmul | 3 elements | 425.5 | 96.0 | 4.43× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 340.1 | 76.5 | 4.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,590.0 | 1,030.0 | 4.46× faster |
| Output reuse: take | 512 × 3, float64 | 2,010.0 | 450.0 | 4.47× faster |
| clip | 1,024 elements | 1,632.3 | 365.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.0 | 960.0 | 4.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,220.0 | 940.0 | 4.49× faster |
| vecdot | 1,024 elements | 851.5 | 189.5 | 4.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,270.0 | 5,780.0 | 4.54× faster |
| full like | 3 elements | 614.5 | 135.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| Array protocol: iter | 1,024 int64 elements | 22,606.0 | 4,940.6 | 4.58× faster |
| full | 3 elements | 476.5 | 103.5 | 4.60× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,020.0 | 4.61× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| bincount | 1,024 elements | 1,254.5 | 270.5 | 4.64× faster |
| argwhere | 1,024 elements | 3,432.2 | 738.9 | 4.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,650.0 | 1,000.0 | 4.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,190.0 | 1,115.0 | 4.65× faster |
| broadcast to | 1,024 elements | 1,605.0 | 344.0 | 4.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| distance | 1,024 elements | 1,740.7 | 372.2 | 4.68× faster |
| array split | 1,024 elements | 4,390.0 | 938.5 | 4.68× faster |
| degrees | 1,024 elements | 1,190.0 | 251.5 | 4.73× faster |
| interp | 1,024 elements | 3,299.5 | 696.0 | 4.74× faster |
| dot | 3 elements | 347.1 | 73.1 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 200.0 | 4.75× faster |
| interp.unordered | 3 elements | 563.0 | 118.5 | 4.75× faster |
| rad2deg | 1,024 elements | 1,247.4 | 262.5 | 4.75× faster |
| prod | 1,024 elements | 2,176.5 | 456.5 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,625.0 | 340.0 | 4.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,685.0 | 980.0 | 4.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 380.0 | 4.79× faster |
| interp | 3 elements | 558.0 | 116.5 | 4.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 510.0 | 4.79× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 200.0 | 4.80× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 350.0 | 4.80× faster |
| operator.matmul | 1,024 elements | 864.5 | 179.5 | 4.82× faster |
| broadcast to | 3 elements | 1,669.0 | 345.5 | 4.83× faster |
| repeat | 3 elements | 635.5 | 131.0 | 4.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,400.0 | 700.0 | 4.86× faster |
| 3D vector dot product | pre-existing rows | 357.3 | 73.5 | 4.86× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 475.0 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,200.0 | 2,300.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 160.0 | 4.88× faster |
| array split | 3 elements | 3,816.0 | 782.5 | 4.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 385.0 | 4.91× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,035.0 | 210.0 | 4.93× faster |
| array | 1,024 elements | 18,645.5 | 3,775.2 | 4.94× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,165.0 | 5,695.0 | 4.95× faster |
| 2D vector dot product | pre-existing rows | 360.6 | 72.9 | 4.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 470.0 | 4.98× faster |
| meshgrid | two 3-element vectors | 7,385.0 | 1,482.0 | 4.98× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,940.0 | 990.0 | 4.99× faster |
| split | 1,024 elements | 4,972.0 | 995.5 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| dot | 1,024 elements | 783.0 | 156.6 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,800.0 | 5.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,235.0 | 645.0 | 5.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 750.0 | 5.07× faster |
| inner | 3 elements | 457.0 | 90.0 | 5.08× faster |
| split | 3 elements | 4,358.0 | 857.0 | 5.09× faster |
| inner | 1,024 elements | 896.5 | 176.0 | 5.09× faster |
| amax | 1,024 elements | 1,026.2 | 201.1 | 5.10× faster |
| squared length | 1,024 elements | 850.4 | 164.7 | 5.16× faster |
| Array method: mean | 1,024 elements | 1,591.0 | 308.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| determinant | 32 × 32 | 6,239.9 | 1,202.8 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| linalg.det | 32 × 32 | 6,279.9 | 1,197.9 | 5.24× faster |
| amin | 1,024 elements | 1,026.2 | 195.7 | 5.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,850.0 | 350.0 | 5.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 500.0 | 5.34× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,110.0 | 580.0 | 5.36× faster |
| std | 1,024 elements | 5,937.5 | 1,107.0 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 290.0 | 5.38× faster |
| Output reuse: logical and | 8 × 3, float64 | 970.0 | 180.0 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,860.0 | 1,270.0 | 5.40× faster |
| hstack | 3 elements | 900.2 | 166.4 | 5.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| squared length | 3 elements | 377.6 | 69.5 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 800.0 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 400.4 | 72.5 | 5.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| 2D vector squared length | pre-existing rows | 410.8 | 73.5 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 160.0 | 5.62× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,710.0 | 480.0 | 5.65× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,495.0 | 5.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,950.0 | 340.0 | 5.74× faster |
| Arguments: unique options | 512 elements | 16,535.0 | 2,880.0 | 5.74× faster |
| argmin | 1,024 elements | 1,048.5 | 182.5 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,238.4 | 214.7 | 5.77× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,895.0 | 2,910.0 | 5.81× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,675.0 | 1,320.0 | 5.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,370.0 | 235.0 | 5.83× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 180.0 | 5.83× faster |
| isclose | 1,024 elements | 10,212.5 | 1,744.0 | 5.86× faster |
| Array method: mean | 3 elements | 1,415.5 | 241.5 | 5.86× faster |
| ones | 3 elements | 572.3 | 97.6 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,754.5 | 636.5 | 5.90× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,900.0 | 5.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,400.0 | 1,745.0 | 5.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,160.0 | 1,700.0 | 5.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,110.0 | 1,690.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,840.0 | 470.0 | 6.04× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,905.0 | 480.0 | 6.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 450.0 | 6.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| zeros like | 1,024 elements | 917.5 | 148.6 | 6.17× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,400.0 | 2,150.0 | 6.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| diagflat | 32 elements | 2,615.5 | 419.0 | 6.24× faster |
| Output reuse: amin | 8 × 3, float64 | 1,445.0 | 230.0 | 6.28× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| unique: return index | 8 elements | 2,810.0 | 440.0 | 6.39× faster |
| linspace | 1,024 elements | 3,107.5 | 485.4 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,115.0 | 330.0 | 6.41× faster |
| sum | 1,024 elements | 1,112.8 | 173.3 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 1,800.0 | 6.50× faster |
| linspace: dtype=float64 | 8 samples | 2,865.0 | 440.0 | 6.51× faster |
| argmax | 3 elements | 782.5 | 120.0 | 6.52× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 500.0 | 6.54× faster |
| argmin | 3 elements | 775.5 | 118.5 | 6.54× faster |
| around | 3 elements | 803.0 | 122.0 | 6.58× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,115.0 | 470.0 | 6.63× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 270.0 | 6.67× faster |
| random.uniform | 3 elements | 1,097.5 | 163.0 | 6.73× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| round | 3 elements | 657.4 | 97.5 | 6.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,285.0 | 190.0 | 6.76× faster |
| ones like | 3 elements | 771.5 | 114.0 | 6.77× faster |
| searchsorted | 3 elements | 632.0 | 93.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,630.0 | 4,030.0 | 6.86× faster |
| tile | 1,024 elements | 2,212.5 | 321.0 | 6.89× faster |
| isneginf | 3 elements | 829.0 | 120.0 | 6.91× faster |
| allclose | 1,024 elements | 11,380.5 | 1,644.5 | 6.92× faster |
| linspace: dtype=bool | 8 samples | 3,050.0 | 440.0 | 6.93× faster |
| linspace: retstep=True | 8 samples | 2,635.0 | 380.0 | 6.93× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,790.0 | 4,000.0 | 6.95× faster |
| linspace: endpoint=False | 8 samples | 2,430.0 | 345.0 | 7.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| outer | 3 elements | 1,083.5 | 152.0 | 7.13× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,320.0 | 1,720.0 | 7.16× faster |
| zeros like | 3 elements | 679.7 | 94.8 | 7.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| diagflat | 3 elements | 2,293.0 | 310.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,655.0 | 3,460.0 | 7.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,855.0 | 250.0 | 7.42× faster |
| cumsum | 3 elements | 1,013.5 | 136.0 | 7.45× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 150.0 | 7.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,710.0 | 3,440.0 | 7.47× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 440.0 | 7.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| ptp | 3 elements | 1,395.0 | 184.5 | 7.56× faster |
| interp.unordered | 1,024 elements | 42,154.5 | 5,541.5 | 7.61× faster |
| argsort | 3 elements, non-monotonic | 958.5 | 126.0 | 7.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 190.0 | 7.68× faster |
| Arguments: interp period | 8 elements | 6,090.0 | 790.0 | 7.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,550.0 | 7.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,565.0 | 3,430.0 | 7.74× faster |
| any | 3 elements | 1,189.5 | 153.5 | 7.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,045.0 | 3,490.0 | 7.75× faster |
| prod | 3 elements | 952.0 | 122.5 | 7.77× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,180.0 | 3,470.0 | 7.83× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,900.0 | 240.0 | 7.92× faster |
| nansum | 1,024 elements, finite/NaN | 4,383.5 | 553.5 | 7.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,465.0 | 3,460.0 | 7.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| cumprod | 3 elements | 939.6 | 116.9 | 8.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,865.0 | 230.0 | 8.11× faster |
| squared distance | 3 elements | 603.7 | 71.9 | 8.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| amax | 3 elements | 923.8 | 109.4 | 8.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| isposinf | 3 elements | 1,019.0 | 119.5 | 8.53× faster |
| mean | 1,024 elements | 1,843.5 | 216.0 | 8.53× faster |
| sum | 3 elements | 934.1 | 109.3 | 8.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| cross | 1,024 × 3 | 16,210.0 | 1,846.0 | 8.78× faster |
| 2D vector squared distance | pre-existing rows | 642.5 | 73.1 | 8.79× faster |
| indices | 2 × 2 | 1,666.5 | 189.0 | 8.82× faster |
| amin | 3 elements | 960.3 | 108.5 | 8.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| 3D vector squared distance | pre-existing rows | 645.4 | 72.8 | 8.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| clip | 3 elements | 1,310.2 | 145.6 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 540.0 | 9.04× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,995.0 | 220.0 | 9.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,325.0 | 255.0 | 9.12× faster |
| any | 1,024 elements | 1,433.5 | 153.5 | 9.34× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| 2D vector distance | pre-existing rows | 1,045.5 | 111.5 | 9.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 190.0 | 9.53× faster |
| fabs | 1,024 elements | 2,131.5 | 223.5 | 9.54× faster |
| roll | 1,024 elements | 4,557.0 | 476.5 | 9.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 170.0 | 9.59× faster |
| 3D vector length (norm) | pre-existing rows | 751.8 | 78.4 | 9.59× faster |
| 2D vector length (norm) | pre-existing rows | 756.4 | 78.3 | 9.66× faster |
| distance | 3 elements | 1,024.4 | 105.0 | 9.76× faster |
| Output reuse: all | 512 × 3, float64 | 5,010.0 | 510.0 | 9.82× faster |
| interp.periodic | 3 elements | 5,651.0 | 573.5 | 9.85× faster |
| linalg.norm | 3 elements | 797.2 | 80.9 | 9.85× faster |
| 3D vector distance | pre-existing rows | 1,037.8 | 105.1 | 9.87× faster |
| all | 3 elements | 1,121.5 | 112.4 | 9.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,425.0 | 840.0 | 10.03× faster |
| Output reuse: mean | 8 × 3, float64 | 2,470.0 | 240.0 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,778.0 | 1,890.5 | 10.46× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,350.0 | 600.0 | 10.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| mean | 3 elements | 1,662.5 | 151.5 | 10.97× faster |
| nansum | 3 elements, finite/NaN | 2,286.0 | 206.0 | 11.10× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 275.0 | 11.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,795.5 | 1,646.5 | 11.42× faster |
| linalg.det | 3 × 3 | 1,513.1 | 132.1 | 11.45× faster |
| determinant | 3 × 3 | 1,518.6 | 131.9 | 11.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| linspace | 3 elements | 2,418.0 | 199.6 | 12.11× faster |
| normalize | 3 elements | 1,143.9 | 92.3 | 12.39× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,290.0 | 2,280.0 | 12.41× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,860.0 | 230.0 | 12.43× faster |
| unique: return counts | 8 elements | 5,100.0 | 405.0 | 12.59× faster |
| Output reuse: std | 8 × 3, float64 | 5,810.0 | 460.0 | 12.63× faster |
| Arguments: unique equal nan | 8 elements | 5,250.0 | 410.0 | 12.80× faster |
| Output reuse: var | 8 × 3, float64 | 5,530.0 | 430.0 | 12.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,980.0 | 2,230.0 | 13.00× faster |
| 2D vector normalization | pre-existing rows | 1,200.7 | 92.1 | 13.04× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,620.1 | 2,110.0 | 13.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,435.0 | 2,090.0 | 13.13× faster |
| argwhere | 3 elements | 1,540.7 | 115.1 | 13.39× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 580.0 | 13.52× faster |
| 3D vector normalization | pre-existing rows | 1,256.0 | 92.5 | 13.58× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,735.0 | 630.0 | 13.87× faster |
| random.randint | 3 elements | 2,763.5 | 199.0 | 13.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,450.0 | 2,160.0 | 14.10× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,665.0 | 2,080.0 | 14.26× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,940.0 | 2,135.0 | 14.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,270.0 | 2,080.0 | 14.55× faster |
| Array protocol: contains | 3 int64 elements | 1,007.0 | 68.2 | 14.77× faster |
| nanmax | 3 elements, finite/NaN | 1,653.5 | 111.5 | 14.83× faster |
| roll | 3 elements | 4,245.0 | 285.5 | 14.87× faster |
| Arguments: unique options | 8 elements | 9,255.0 | 610.0 | 15.17× faster |
| nanmin | 3 elements, finite/NaN | 1,670.0 | 108.0 | 15.46× faster |
| tile | 3 elements | 2,014.5 | 129.5 | 15.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,730.0 | 360.0 | 15.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,000.0 | 375.0 | 16.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,980.0 | 370.0 | 16.16× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,865.0 | 1,600.0 | 16.17× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,865.0 | 1,590.0 | 16.27× faster |
| Arguments: var correction | 8 × 3, float64 | 5,665.0 | 340.0 | 16.66× faster |
| Arguments: std correction | 8 × 3, float64 | 5,985.0 | 350.0 | 17.10× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,225.0 | 1,640.0 | 17.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,745.0 | 330.0 | 17.41× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,325.0 | 1,565.0 | 18.10× faster |
| unique | 1,024 elements | 8,549.1 | 466.5 | 18.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 850.0 | 19.06× faster |
| unique | 3 elements | 4,700.0 | 233.3 | 20.15× faster |
| std | 3 elements | 5,146.5 | 213.0 | 24.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,345.0 | 710.0 | 28.65× faster |
| unique: axis=0, return index | 8 × 2 | 15,840.0 | 510.0 | 31.06× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,910.0 | 690.0 | 31.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,900.0 | 4,590.0 | 32.22× faster |
| unique: axis=0, return counts | 512 × 2 | 139,930.0 | 4,285.0 | 32.66× faster |
| unique: axis=0, return counts | 8 × 2 | 17,900.0 | 530.0 | 33.77× faster |
| isclose | 3 elements | 8,322.5 | 242.0 | 34.39× faster |
| unique: axis=0, return index | 512 × 2 | 138,465.0 | 3,880.0 | 35.69× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,225.0 | 5,030.0 | 37.22× faster |
| allclose | 3 elements | 9,491.0 | 144.0 | 65.91× faster |
| Array protocol: repr | 3 int64 elements | 12,825.5 | 113.6 | 112.90× faster |
| cross | 3 elements | 10,968.0 | 95.9 | 114.37× faster |
| 3D vector cross product | pre-existing rows | 11,602.5 | 101.1 | 114.76× faster |
| coplanar | 4 points | 13,504.5 | 50.5 | 267.42× faster |
| coplanar | 1,024 points | 714,820.5 | 978.5 | 730.53× faster |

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
