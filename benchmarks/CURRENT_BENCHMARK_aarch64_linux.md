# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:17 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.08× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 72.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 71.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 71.5 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 71.0 | 72.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.7 | 53.8 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 54.4 | 54.5 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 129.4 | 126.5 | 1.02× faster |
| Array method: tolist | 1,024 elements | 16,370.0 | 15,973.0 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,155.0 | 72,028.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| zeros | 1,024 elements | 210.3 | 195.5 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 225.2 | 208.5 | 1.08× faster |
| Array method: tobytes | 3 elements | 102.1 | 92.8 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 271.5 | 246.6 | 1.10× faster |
| Array method: reshape | 1,024 elements | 167.2 | 148.7 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,979.5 | 65,581.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,220.4 | 1,070.8 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 219.5 | 191.5 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,841.0 | 51,117.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 190.0 | 163.5 | 1.16× faster |
| Array method: transpose | 3 elements | 200.5 | 171.0 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 415.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 154.0 | 130.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,470.6 | 1,234.4 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 650.0 | 1.23× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 108,310.5 | 87,808.0 | 1.23× faster |
| empty | 1,024 elements | 141.2 | 113.9 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Array method: reshape | 3 elements | 167.8 | 130.4 | 1.29× faster |
| minimum | 1,024 elements | 431.6 | 334.9 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| Array method: ravel | 3 elements | 114.2 | 87.8 | 1.30× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 530.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 114.7 | 87.9 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 800.0 | 1.31× faster |
| divide | 1,024 elements | 478.2 | 359.8 | 1.33× faster |
| true divide | 1,024 elements | 454.4 | 341.2 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| nvarray | 3 elements | 129.1 | 96.7 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,790.0 | 10,305.0 | 1.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 1,010.0 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,190.0 | 10,445.0 | 1.36× faster |
| nvarray | 1,024 elements | 201.3 | 148.0 | 1.36× faster |
| maximum | 1,024 elements | 454.3 | 332.4 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.0 | 10,250.0 | 1.37× faster |
| square | 1,024 elements | 390.0 | 284.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 1,700.0 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,570.0 | 2,580.0 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 650.0 | 1.38× faster |
| count nonzero | 1,024 elements | 504.5 | 361.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 270.0 | 1.41× faster |
| empty | 3 elements | 124.0 | 88.1 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.0 | 5,250.0 | 1.42× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 400.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 7,000.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| zeros | 3 elements | 129.0 | 90.2 | 1.43× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| multiply | 1,024 elements | 436.7 | 304.6 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 705.0 | 490.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| sqrt | 1,024 elements | 586.5 | 406.9 | 1.44× faster |
| add | 1,024 elements | 451.1 | 312.8 | 1.44× faster |
| integer greater | 1,024 elements, int64 | 399.4 | 276.8 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| where(condition): 1d | 8 elements | 320.0 | 220.0 | 1.45× faster |
| random.seed | seed value | 1,409.5 | 966.5 | 1.46× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 650.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 455.0 | 310.0 | 1.47× faster |
| deg2rad | 3 elements | 219.0 | 148.6 | 1.47× faster |
| isinf | 1,024 elements | 363.5 | 246.0 | 1.48× faster |
| greater | 1,024 elements | 410.3 | 275.5 | 1.49× faster |
| isnan | 1,024 elements | 365.0 | 244.5 | 1.49× faster |
| atleast 1d | 3 elements | 215.0 | 143.5 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 435.0 | 290.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 3,510.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 221.5 | 147.5 | 1.50× faster |
| flip | 3 elements | 344.0 | 229.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,848.0 | 1,890.0 | 1.51× faster |
| array | 3 elements | 218.8 | 145.0 | 1.51× faster |
| flip | 1,024 elements | 346.5 | 229.5 | 1.51× faster |
| greater equal | 1,024 elements | 414.6 | 273.4 | 1.52× faster |
| radians | 3 elements | 215.9 | 142.1 | 1.52× faster |
| arcsin | 1,024 elements | 4,092.0 | 2,688.0 | 1.52× faster |
| float64 | scalar 3 | 129.5 | 85.0 | 1.52× faster |
| float64 | scalar 1,024 | 129.5 | 85.0 | 1.52× faster |
| arctan | 1,024 elements | 3,379.0 | 2,217.5 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,505.0 | 4,920.0 | 1.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 3,420.0 | 1.53× faster |
| iterable | 3 elements | 111.0 | 72.5 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 399.1 | 260.2 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,460.0 | 1.53× faster |
| Array method: all | 1,024 elements | 788.5 | 512.9 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| mod | 3 elements | 255.9 | 165.9 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 400.8 | 259.8 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 3,750.0 | 1.55× faster |
| remainder | 3 elements | 256.3 | 165.2 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,825.0 | 3,750.0 | 1.55× faster |
| less equal | 1,024 elements | 402.4 | 258.7 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| iterable | 1,024 elements | 112.0 | 72.0 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 473.3 | 303.8 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 435.0 | 1.56× faster |
| equal | 1,024 elements | 407.9 | 260.5 | 1.57× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Array method: astype | 1,024 elements | 463.2 | 295.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| var | 1,024 elements | 5,599.5 | 3,560.5 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,500.0 | 1.57× faster |
| integer less | 1,024 elements, int64 | 408.7 | 259.7 | 1.57× faster |
| integer operator.subtract | 1,024 elements, int64 | 495.6 | 314.1 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 3,000.0 | 1.58× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 240.0 | 1.58× faster |
| Array method: copy | 3 elements | 170.2 | 107.2 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 424.6 | 267.4 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 590.0 | 1.59× faster |
| subtract | 1,024 elements | 433.2 | 271.9 | 1.59× faster |
| Array method: flatten | 3 elements | 174.3 | 109.4 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 425.0 | 266.6 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,600.0 | 7,900.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| bitwise and | 1,024 elements | 478.4 | 298.7 | 1.60× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.2 | 397.1 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 416.0 | 259.5 | 1.60× faster |
| Array method: flatten | 1,024 elements | 341.0 | 212.4 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 310.0 | 1.61× faster |
| pow | 1,024 elements | 6,816.1 | 4,210.4 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| power | 1,024 elements | 6,800.0 | 4,192.9 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 430.9 | 265.5 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 650.0 | 400.0 | 1.62× faster |
| random.rand | 1,024 elements | 4,086.5 | 2,513.0 | 1.63× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 350.0 | 1.63× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,840.0 | 4,200.0 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 426.8 | 262.0 | 1.63× faster |
| indices | 32 × 32 | 2,401.5 | 1,471.5 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 616.8 | 376.5 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,548.0 | 1,555.2 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| var | 3 elements | 4,894.0 | 2,976.0 | 1.64× faster |
| floor divide | 1,024 elements | 5,083.4 | 3,080.9 | 1.65× faster |
| Array method: copy | 1,024 elements | 331.0 | 200.6 | 1.65× faster |
| bitwise or | 1,024 elements | 488.1 | 295.8 | 1.65× faster |
| bitwise xor | 1,024 elements | 484.9 | 293.2 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| sin out | 8 elements | 315.0 | 190.0 | 1.66× faster |
| fmin | 1,024 elements | 477.0 | 287.5 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| less | 1,024 elements | 433.9 | 260.4 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,515.0 | 9,310.0 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| floor divide | 3 elements | 258.9 | 155.2 | 1.67× faster |
| not equal | 1,024 elements | 462.7 | 276.1 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.3 | 264.4 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 438.7 | 261.5 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| take | 1,024 elements | 1,369.0 | 815.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| around.decimals | 1,024 elements | 2,216.0 | 1,317.0 | 1.68× faster |
| bincount | 3 elements | 248.5 | 147.5 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.4 | 129.7 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,950.0 | 1.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 497.7 | 293.8 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 525.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| rad2deg | 3 elements | 217.9 | 127.7 | 1.71× faster |
| isfinite | 1,024 elements | 360.5 | 211.0 | 1.71× faster |
| arcsinh | 1,024 elements | 6,848.5 | 4,004.5 | 1.71× faster |
| operator.xor | 1,024 elements | 510.1 | 298.1 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 520.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 1,190.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| degrees | 3 elements | 227.2 | 132.4 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,300.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 508.6 | 295.0 | 1.72× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: log1p | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| fmax | 1,024 elements | 498.0 | 288.0 | 1.73× faster |
| round.decimals | 1,024 elements | 2,246.5 | 1,298.5 | 1.73× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,080.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| signbit | 1,024 elements | 338.5 | 195.0 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 720.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,270.0 | 730.0 | 1.74× faster |
| fabs | 3 elements | 237.5 | 136.5 | 1.74× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| trunc | 3 elements | 243.0 | 139.5 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 185.0 | 106.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.3 | 275.1 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,650.0 | 6,650.0 | 1.75× faster |
| trunc | 1,024 elements | 386.0 | 219.0 | 1.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,280.0 | 4,130.0 | 1.76× faster |
| integer add | 3 elements, int64 | 243.7 | 138.2 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 510.0 | 1.76× faster |
| logical and | 1,024 elements | 755.7 | 428.0 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,110.0 | 6,290.0 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 186.5 | 105.5 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,518.7 | 2,553.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,280.0 | 1.77× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| operator.divmod | 3 elements | 567.1 | 318.5 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 422.8 | 236.4 | 1.79× faster |
| integer maximum | 1,024 elements, int64 | 445.9 | 248.6 | 1.79× faster |
| divide | 3 elements | 238.0 | 132.6 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| fmax | 3 elements | 288.5 | 160.0 | 1.80× faster |
| integer multiply | 3 elements, int64 | 240.5 | 133.1 | 1.81× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,200.0 | 1.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| concatenate | 1,024 elements | 678.0 | 374.5 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| integer add | 1,024 elements, int64 | 500.4 | 275.8 | 1.81× faster |
| integer subtract | 3 elements, int64 | 243.9 | 134.4 | 1.81× faster |
| logical or | 3 elements | 245.0 | 134.8 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| rint | 1,024 elements | 383.0 | 210.5 | 1.82× faster |
| atleast 2d | 3 elements | 395.0 | 216.5 | 1.82× faster |
| integer divmod | 3 elements, int64 | 532.9 | 291.9 | 1.83× faster |
| fmin | 3 elements | 287.0 | 157.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 980.0 | 1.84× faster |
| true divide | 3 elements | 237.0 | 129.0 | 1.84× faster |
| fmin.different | 1,024 elements | 462.5 | 251.5 | 1.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 2,200.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| logical not | 1,024 elements | 674.3 | 365.2 | 1.85× faster |
| integer negative | 1,024 elements, int64 | 358.2 | 194.0 | 1.85× faster |
| logical xor | 3 elements | 243.6 | 131.8 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,200.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| ndim | 1,024 elements | 160.0 | 86.0 | 1.86× faster |
| arctan2 | 3 elements | 263.5 | 141.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| logical or | 1,024 elements | 791.9 | 424.9 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| rint | 3 elements | 233.5 | 125.0 | 1.87× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,100.0 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| integer pow | 3 elements, int64 | 239.7 | 127.5 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,955.0 | 4,230.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| ndim | 3 elements | 160.0 | 85.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,245.0 | 3,845.0 | 1.88× faster |
| integer power | 3 elements, int64 | 239.9 | 127.2 | 1.89× faster |
| arcsinh | 3 elements | 258.5 | 137.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| fromiter | 3 elements | 428.0 | 226.5 | 1.89× faster |
| copy | 1,024 elements | 446.0 | 236.0 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 820.0 | 1.89× faster |
| atleast 2d | 1,024 elements | 397.0 | 209.5 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| empty like | 3 elements | 224.5 | 118.0 | 1.90× faster |
| sinh | 3 elements | 257.0 | 135.0 | 1.90× faster |
| Output reuse: exp | 512 × 3, float64 | 4,855.0 | 2,550.0 | 1.90× faster |
| Array method: astype | 3 elements | 231.8 | 121.7 | 1.90× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 640.0 | 1.91× faster |
| absolute | 1,024 elements | 377.6 | 197.1 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer divide | 1,024 elements, int64 | 1,227.0 | 639.3 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 530.0 | 1.92× faster |
| abs | 1,024 elements | 379.1 | 196.9 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,232.3 | 639.5 | 1.93× faster |
| integer operator.add | 3 elements, int64 | 266.2 | 137.9 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 280.0 | 145.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| integer remainder | 3 elements, int64 | 238.9 | 123.5 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 498.0 | 256.4 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| integer mod | 3 elements, int64 | 241.3 | 123.8 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 610.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,300.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| integer less | 3 elements, int64 | 241.1 | 123.3 | 1.96× faster |
| log10 | 3 elements | 247.5 | 126.5 | 1.96× faster |
| 3D vector component-wise division | pre-existing rows | 258.3 | 132.0 | 1.96× faster |
| 2D vector component-wise division | pre-existing rows | 261.9 | 133.6 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 5,650.0 | 1.96× faster |
| Output reuse: sqrt | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| arcsin | 3 elements | 244.0 | 124.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| log1p | 3 elements | 248.5 | 126.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 5,700.0 | 1.97× faster |
| bitwise or | 3 elements | 244.1 | 123.6 | 1.97× faster |
| exp | 1,024 elements | 3,160.0 | 1,600.0 | 1.97× faster |
| arccos | 3 elements | 222.3 | 112.5 | 1.98× faster |
| random.uniform | 1,024 elements | 4,884.5 | 2,471.5 | 1.98× faster |
| integer less equal | 3 elements, int64 | 241.0 | 121.8 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 5,600.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 5,700.0 | 1.98× faster |
| expm1 | 3 elements | 244.0 | 123.0 | 1.98× faster |
| log1p | 1,024 elements | 4,969.0 | 2,503.5 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,261.5 | 635.5 | 1.99× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 7,700.0 | 1.99× faster |
| bitwise and | 3 elements | 246.8 | 124.0 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 3,880.0 | 1.99× faster |
| left shift | 3 elements | 248.3 | 124.5 | 1.99× faster |
| square | 3 elements | 237.5 | 119.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 205.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| log2 | 3 elements | 241.0 | 120.5 | 2.00× faster |
| arctan | 3 elements | 240.0 | 120.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,450.0 | 5,700.0 | 2.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,250.0 | 5,600.0 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,750.0 | 10,300.0 | 2.01× faster |
| integer floor divide | 3 elements, int64 | 250.1 | 124.1 | 2.02× faster |
| ceil | 1,024 elements | 392.7 | 194.7 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,400.0 | 2.02× faster |
| isfinite | 3 elements | 247.5 | 122.5 | 2.02× faster |
| signbit | 3 elements | 241.5 | 119.5 | 2.02× faster |
| floor | 1,024 elements | 373.9 | 184.8 | 2.02× faster |
| Array method: max | 1,024 elements | 478.2 | 236.3 | 2.02× faster |
| isnan | 3 elements | 246.0 | 121.5 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 760.0 | 2.03× faster |
| negative | 1,024 elements | 390.3 | 192.4 | 2.03× faster |
| isinf | 3 elements | 247.5 | 122.0 | 2.03× faster |
| log | 3 elements | 243.5 | 120.0 | 2.03× faster |
| bitwise xor | 3 elements | 249.0 | 122.5 | 2.03× faster |
| right shift | 1,024 elements | 549.1 | 269.9 | 2.03× faster |
| sign | 1,024 elements | 711.1 | 348.9 | 2.04× faster |
| hypot | 3 elements | 256.1 | 125.5 | 2.04× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 5,220.0 | 2.04× faster |
| tan | 1,024 elements | 4,521.5 | 2,212.4 | 2.04× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| exp | 3 elements | 243.0 | 118.5 | 2.05× faster |
| right shift | 3 elements | 253.5 | 123.6 | 2.05× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| integer not equal | 3 elements, int64 | 244.4 | 119.1 | 2.05× faster |
| integer greater | 3 elements, int64 | 242.4 | 117.8 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| fmin.different | 3 elements | 252.5 | 122.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 4,088.7 | 1,975.4 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 280.0 | 2.07× faster |
| integer operator.subtract | 3 elements, int64 | 267.3 | 129.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,500.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 243.5 | 117.2 | 2.08× faster |
| size | 3 elements | 197.5 | 95.0 | 2.08× faster |
| sin | 3 elements | 219.6 | 105.6 | 2.08× faster |
| column stack | 1,024 elements | 1,643.0 | 790.0 | 2.08× faster |
| Array method: min | 1,024 elements | 490.9 | 236.0 | 2.08× faster |
| tan | 3 elements | 222.1 | 106.7 | 2.08× faster |
| logical and | 3 elements | 255.2 | 122.6 | 2.08× faster |
| integer positive | 3 elements, int64 | 210.7 | 101.2 | 2.08× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| integer equal | 3 elements, int64 | 243.5 | 116.8 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| expm1 | 1,024 elements | 3,824.0 | 1,826.5 | 2.09× faster |
| greater equal | 3 elements | 259.2 | 123.8 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 268.5 | 127.9 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| empty like | 1,024 elements | 249.0 | 118.0 | 2.11× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 530.0 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| logical not | 3 elements | 222.3 | 105.0 | 2.12× faster |
| size | 1,024 elements | 198.0 | 93.5 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| copy | 3 elements | 305.5 | 144.0 | 2.12× faster |
| positive | 3 elements | 217.3 | 102.4 | 2.12× faster |
| not equal | 3 elements | 247.4 | 116.5 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,425.0 | 1,140.0 | 2.13× faster |
| greater | 3 elements | 251.3 | 118.0 | 2.13× faster |
| integer minimum | 3 elements, int64 | 239.7 | 112.5 | 2.13× faster |
| integer operator.multiply | 3 elements, int64 | 277.5 | 130.2 | 2.13× faster |
| concatenate | 3 elements | 415.0 | 194.5 | 2.13× faster |
| left shift | 1,024 elements | 507.5 | 237.7 | 2.14× faster |
| equal | 3 elements | 250.1 | 117.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 500.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| less | 3 elements | 249.4 | 116.3 | 2.14× faster |
| integer abs | 1,024 elements, int64 | 432.9 | 201.5 | 2.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| less equal | 3 elements | 250.0 | 116.2 | 2.15× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 411.0 | 191.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,600.0 | 2.16× faster |
| sign | 3 elements | 219.2 | 101.4 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 5,550.0 | 2.16× faster |
| cos | 3 elements | 231.2 | 106.9 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 434.9 | 200.9 | 2.16× faster |
| bitwise invert | 3 elements | 225.3 | 104.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,905.0 | 1,340.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 244.9 | 112.9 | 2.17× faster |
| integer negative | 3 elements, int64 | 215.3 | 99.2 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,180.0 | 2,845.0 | 2.17× faster |
| invert | 3 elements | 216.9 | 99.7 | 2.18× faster |
| isscalar | 3 elements | 557.5 | 256.0 | 2.18× faster |
| integer operator.less equal | 3 elements, int64 | 272.0 | 124.7 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| operator.floordiv | 3 elements | 282.2 | 129.3 | 2.18× faster |
| Output reuse: cos | 512 × 3, float64 | 5,525.0 | 2,530.0 | 2.18× faster |
| integer positive | 1,024 elements, int64 | 433.0 | 198.2 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 107.5 | 2.19× faster |
| Output reuse: sin | 8 × 3, float64 | 395.0 | 180.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| maximum | 3 elements | 245.1 | 111.3 | 2.20× faster |
| minimum | 3 elements | 257.9 | 116.9 | 2.21× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 5,800.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,300.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| isscalar | 1,024 elements | 560.5 | 253.0 | 2.22× faster |
| bitwise not | 3 elements | 230.0 | 103.8 | 2.22× faster |
| copysign | 1,024 elements | 744.5 | 335.5 | 2.22× faster |
| integer absolute | 3 elements, int64 | 213.5 | 96.2 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.7 | 123.2 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,300.0 | 2.23× faster |
| integer abs | 3 elements, int64 | 214.5 | 96.3 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,200.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,050.0 | 5,400.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,600.0 | 3,400.0 | 2.24× faster |
| operator.right shift | 1,024 elements | 573.2 | 256.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| Output reuse: fabs | 8 × 3, float64 | 325.0 | 145.0 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 266.1 | 118.7 | 2.24× faster |
| operator.left shift | 1,024 elements | 533.0 | 237.6 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 262.5 | 117.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| operator.xor | 3 elements | 284.3 | 126.5 | 2.25× faster |
| operator.left shift | 3 elements | 285.3 | 126.9 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 269.0 | 119.2 | 2.26× faster |
| negative | 3 elements | 220.5 | 97.7 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 278.5 | 123.1 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,840.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,300.0 | 2.26× faster |
| integer operator.equal | 3 elements, int64 | 269.6 | 118.7 | 2.27× faster |
| interp.periodic | 1,024 elements | 25,285.5 | 11,114.0 | 2.28× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 690.0 | 2.28× faster |
| bitwise invert | 1,024 elements | 469.2 | 205.4 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place left shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| in-place right shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| operator.right shift | 3 elements | 282.4 | 123.3 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| arange | 3 elements | 269.6 | 117.1 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,590.0 | 690.0 | 2.30× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,200.0 | 2.31× faster |
| integer floor divide | 1,024 elements, int64 | 1,182.5 | 512.2 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| ceil | 3 elements | 222.3 | 96.1 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 275.1 | 118.8 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 5,300.0 | 2.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,790.0 | 3,355.0 | 2.32× faster |
| result type | 1,024 elements | 164.4 | 70.8 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| arccos | 1,024 elements | 4,551.6 | 1,957.8 | 2.32× faster |
| result type | 3 elements | 164.5 | 70.7 | 2.33× faster |
| abs | 3 elements | 218.5 | 93.9 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 445.0 | 191.0 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 278.7 | 119.5 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 228.9 | 98.1 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.0 | 4,970.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,300.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| copysign | 3 elements | 275.5 | 117.0 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 335.0 | 2.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 232.7 | 98.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| floor | 3 elements | 220.2 | 93.1 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 218.9 | 92.5 | 2.37× faster |
| 2D vector unary plus | pre-existing rows | 234.6 | 99.1 | 2.37× faster |
| sqrt | 3 elements | 222.2 | 93.6 | 2.37× faster |
| integer operator.positive | 3 elements, int64 | 248.6 | 104.7 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,210.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| power | 3 elements | 258.8 | 108.2 | 2.39× faster |
| operator.divmod | 1,024 elements | 1,896.3 | 792.2 | 2.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| add | 3 elements | 255.7 | 106.3 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,850.0 | 1,600.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,700.0 | 3,200.0 | 2.41× faster |
| divmod | 1,024 elements | 5,225.5 | 2,171.4 | 2.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,110.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| Array method: min | 3 elements | 361.0 | 149.5 | 2.41× faster |
| hypot | 1,024 elements | 4,230.8 | 1,751.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 240.0 | 2.42× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 310.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| Array method: max | 3 elements | 363.0 | 149.8 | 2.42× faster |
| bitwise not | 1,024 elements | 450.1 | 185.5 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 238.9 | 98.4 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| vstack | 1,024 elements | 1,614.0 | 663.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,900.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 473.4 | 194.2 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| invert | 1,024 elements | 480.4 | 196.5 | 2.44× faster |
| absolute | 3 elements | 228.8 | 93.5 | 2.45× faster |
| searchsorted | 1,024 elements | 9,111.5 | 3,722.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 4,450.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 244.4 | 99.3 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.absolute | 3 elements, int64 | 234.2 | 95.1 | 2.46× faster |
| integer divmod | 1,024 elements, int64 | 1,905.6 | 773.1 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 320.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 7,700.0 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,050.0 | 2.48× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 640.0 | 2.48× faster |
| reshape | 1,024 elements | 501.0 | 201.5 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 467.1 | 187.4 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,565.0 | 1,430.0 | 2.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 459.5 | 183.6 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,750.0 | 2.51× faster |
| diag | 32 elements | 944.5 | 375.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,000.0 | 2.52× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,200.0 | 475.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,150.0 | 2.53× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 470.0 | 2.53× faster |
| Array method: prod | 3 elements | 434.5 | 171.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,590.0 | 2,200.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| pow | 3 elements | 276.5 | 108.5 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 4,310.0 | 1,690.0 | 2.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 435.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 238.0 | 93.0 | 2.56× faster |
| unravel index | 3 elements | 507.5 | 198.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| log2 | 1,024 elements | 3,639.0 | 1,418.0 | 2.57× faster |
| repeat | 1,024 elements | 1,916.0 | 745.5 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 1,024 | 194.5 | 75.5 | 2.58× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,270.0 | 2.58× faster |
| operator.floordiv | 1,024 elements | 1,269.6 | 492.1 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| log | 1,024 elements | 3,652.0 | 1,413.0 | 2.58× faster |
| unravel index | 1,024 elements | 1,792.5 | 693.5 | 2.58× faster |
| bool | scalar 3 | 193.0 | 74.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 7,030.0 | 2,710.0 | 2.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 880.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,785.0 | 1,070.0 | 2.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.0 | 690.0 | 2.61× faster |
| full | 1,024 elements | 743.5 | 285.0 | 2.61× faster |
| column stack | 3 elements | 1,118.0 | 428.5 | 2.61× faster |
| cos | 1,024 elements | 4,216.9 | 1,613.7 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,700.0 | 2.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 500.0 | 2.62× faster |
| array equiv | 1,024 elements | 1,248.5 | 476.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| multiply | 3 elements | 242.3 | 92.1 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,900.0 | 3,000.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| nonzero | 3 elements | 417.0 | 158.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 900.0 | 2.64× faster |
| subtract | 3 elements | 242.2 | 91.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| around.decimals | 3 elements | 1,624.0 | 607.5 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 690.0 | 2.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 295.0 | 2.68× faster |
| sin | 1,024 elements | 4,008.3 | 1,495.8 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.1 | 6,360.0 | 2.68× faster |
| sinh | 1,024 elements | 6,416.5 | 2,390.5 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.0 | 4,600.0 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 890.0 | 2.69× faster |
| frombuffer | 1,024 elements | 235.0 | 87.5 | 2.69× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,070.0 | 770.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| 3D vector addition | pre-existing rows | 268.6 | 99.6 | 2.70× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| frombuffer | 3 elements | 220.0 | 81.5 | 2.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D vector negation | pre-existing rows | 248.9 | 92.1 | 2.70× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,850.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 300.5 | 111.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,455.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,305.0 | 850.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| arctan2 | 1,024 elements | 8,410.4 | 3,097.1 | 2.72× faster |
| array equal | 1,024 elements | 1,078.5 | 397.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,600.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,275.0 | 3,775.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 610.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,450.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,155.0 | 420.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| ones | 1,024 elements | 788.4 | 285.7 | 2.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 395.4 | 143.2 | 2.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| round.decimals | 3 elements | 1,612.0 | 581.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,050.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,900.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| stack | 1,024 elements | 1,771.9 | 631.7 | 2.80× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.4 | 477.7 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 290.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 800.0 | 2.81× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| logical xor | 1,024 elements | 854.0 | 302.2 | 2.83× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| outer | 1,024 elements | 6,432.0 | 2,271.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 900.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| 3D vector subtraction | pre-existing rows | 266.3 | 93.9 | 2.84× faster |
| divmod | 3 elements | 570.7 | 201.2 | 2.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 155.0 | 2.84× faster |
| vstack | 3 elements | 1,250.5 | 440.5 | 2.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| reshape | 3 elements | 524.0 | 183.5 | 2.86× faster |
| full like | 1,024 elements | 904.0 | 316.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 280.0 | 2.86× faster |
| 2D vector addition | pre-existing rows | 278.1 | 97.3 | 2.86× faster |
| Output reuse: sum | 512 × 3, float64 | 5,180.0 | 1,810.0 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,150.0 | 2.87× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 275.0 | 2.87× faster |
| Array method: any | 3 elements | 719.5 | 250.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| diag | 3 elements | 767.0 | 265.5 | 2.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 280.0 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 490.0 | 2.90× faster |
| eye | 32 × 32 | 1,055.5 | 364.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| transpose | 16 × 64 | 314.0 | 108.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.1 | 90.7 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| normalize | 1,024 elements | 1,891.2 | 646.8 | 2.92× faster |
| all | 1,024 elements | 1,325.4 | 452.4 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,350.0 | 2.94× faster |
| diagonal | 1 × 3 | 504.0 | 171.5 | 2.94× faster |
| transpose | 1 × 3 | 313.0 | 106.5 | 2.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,893.5 | 643.0 | 2.94× faster |
| count nonzero | 3 elements | 224.0 | 76.0 | 2.95× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 485.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.4 | 89.2 | 2.96× faster |
| stack | 3 elements | 1,307.8 | 439.7 | 2.97× faster |
| eye | 2 × 2 | 778.0 | 261.0 | 2.98× faster |
| Arguments: interp period | 512 elements | 9,570.0 | 3,210.0 | 2.98× faster |
| diagonal | 32 × 32 | 511.5 | 171.5 | 2.98× faster |
| integer power | 1,024 elements, int64 | 1,481.8 | 494.6 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,020.0 | 340.0 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 720.0 | 3.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| Array method: sum | 1,024 elements | 537.8 | 178.8 | 3.01× faster |
| arange | 1,024 elements | 624.9 | 207.6 | 3.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 640.0 | 3.02× faster |
| integer pow | 1,024 elements, int64 | 1,482.0 | 491.3 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.0 | 2,000.0 | 3.02× faster |
| isneginf | 1,024 elements | 1,085.0 | 357.5 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,508.4 | 494.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,000.0 | 3.06× faster |
| intp | scalar 1,024 | 226.5 | 74.0 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 451.3 | 147.4 | 3.06× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 800.0 | 3.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| 2D vector subtraction | pre-existing rows | 271.1 | 88.5 | 3.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,875.5 | 612.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| int64 | scalar 1,024 | 231.5 | 75.0 | 3.09× faster |
| positive | 1,024 elements | 611.5 | 197.8 | 3.09× faster |
| intp | scalar 3 | 229.0 | 74.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 498.1 | 160.3 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| array equiv | 3 elements | 1,046.0 | 336.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,160.0 | 690.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| int64 | scalar 3 | 232.5 | 74.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 512.3 | 161.8 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 558.0 | 176.0 | 3.17× faster |
| matmul | 3 elements | 450.6 | 142.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,150.0 | 4,750.0 | 3.19× faster |
| ix  | 1,024 elements | 1,662.8 | 521.2 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| trace | 32 × 32 | 757.0 | 236.5 | 3.20× faster |
| random.randint | 1,024 elements | 8,817.0 | 2,747.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,600.0 | 3.23× faster |
| random.rand | 3 elements | 436.0 | 135.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 670.0 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,340.0 | 1,030.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,732.0 | 5,460.3 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,800.0 | 3.25× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,647.7 | 502.4 | 3.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,265.0 | 690.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 380.0 | 3.29× faster |
| squeeze | 1 × 3 | 234.0 | 71.0 | 3.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 370.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.0 | 160.5 | 3.30× faster |
| 2D vector addition | indexed row, tuple as right operand | 523.2 | 158.2 | 3.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| argmax | 1,024 elements | 1,040.5 | 314.5 | 3.31× faster |
| integer mod | 1,024 elements, int64 | 1,619.8 | 489.1 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| Array method: any | 1,024 elements | 857.0 | 258.5 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| array equal | 3 elements | 851.0 | 256.0 | 3.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,595.0 | 4,990.0 | 3.33× faster |
| integer remainder | 1,024 elements, int64 | 1,617.0 | 485.2 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| ix  | 3 elements | 1,747.3 | 523.5 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.0 | 660.0 | 3.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.8 | 152.4 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| Output reuse: std | 512 × 3, float64 | 16,365.0 | 4,880.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| fliplr | 1,024 elements | 274.0 | 81.5 | 3.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| Output reuse: round | 512 × 3, float64 | 945.0 | 280.0 | 3.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 290.0 | 3.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 290.0 | 3.38× faster |
| Array method: sum | 3 elements | 358.3 | 106.0 | 3.38× faster |
| squared distance | 1,024 elements | 1,244.6 | 368.2 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.1 | 154.3 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| trace | 1 × 3 | 756.5 | 222.0 | 3.41× faster |
| cumprod | 1,024 elements | 4,704.5 | 1,379.4 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,630.0 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 524.1 | 153.3 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 517.2 | 151.2 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,030.0 | 2,340.0 | 3.43× faster |
| 3D vector addition | indexed row, tuple as right operand | 552.4 | 160.9 | 3.43× faster |
| fliplr | 3 elements | 280.0 | 81.5 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 530.3 | 154.2 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,656.0 | 481.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,600.0 | 4,800.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.6 | 152.3 | 3.48× faster |
| 2D vector subtraction | existing row, tuple as left operand | 428.9 | 123.2 | 3.48× faster |
| fromiter | 1,024 elements | 13,705.0 | 3,934.5 | 3.48× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 422.5 | 121.1 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,200.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 230.0 | 3.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,050.0 | 3.52× faster |
| hstack | 1,024 elements | 1,335.1 | 378.7 | 3.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,480.0 | 2,120.0 | 3.53× faster |
| Arguments: std correction | 512 × 3, float64 | 16,585.0 | 4,700.0 | 3.53× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 116.5 | 3.54× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 1,960.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| frombuffer.offset | 3 elements | 412.0 | 116.0 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 537.0 | 151.1 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| linspace: dtype=int64 | 512 samples | 3,950.0 | 1,110.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,700.0 | 3.56× faster |
| nonzero | 1,024 elements | 2,303.0 | 646.5 | 3.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,150.0 | 3.57× faster |
| remainder | 1,024 elements | 4,917.7 | 1,378.9 | 3.57× faster |
| 3D vector addition | indexed row, tuple as left operand | 552.8 | 155.0 | 3.57× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,770.0 | 4,700.0 | 3.57× faster |
| log10 | 1,024 elements | 5,247.0 | 1,470.0 | 3.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,715.0 | 480.0 | 3.57× faster |
| mod | 1,024 elements | 4,894.2 | 1,369.7 | 3.57× faster |
| flatnonzero | 3 elements | 758.0 | 212.0 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| integer operator.matmul | 3 elements, int64 | 457.6 | 127.5 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,125.0 | 590.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 542.6 | 150.5 | 3.61× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.5 | 115.5 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| moveaxis | 16 × 64 | 2,010.5 | 554.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,100.0 | 3.64× faster |
| 3D vector addition | existing row, tuple as left operand | 446.7 | 122.6 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 530.2 | 145.3 | 3.65× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 200.0 | 3.65× faster |
| broadcast arrays | 3 elements | 922.5 | 252.5 | 3.65× faster |
| identity | 32 × 32 | 1,449.5 | 396.5 | 3.66× faster |
| deg2rad | 1,024 elements | 1,190.5 | 325.5 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 544.5 | 148.3 | 3.67× faster |
| 2D vector addition | existing row, tuple as right operand | 424.3 | 115.5 | 3.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,150.0 | 1,400.0 | 3.68× faster |
| vecdot | 3 elements | 427.0 | 116.0 | 3.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,215.0 | 600.0 | 3.69× faster |
| linspace: retstep=True | 512 samples | 3,065.0 | 830.0 | 3.69× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,025.0 | 1,360.0 | 3.69× faster |
| integer divide | 3 elements, int64 | 511.7 | 138.4 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,035.0 | 1,360.0 | 3.70× faster |
| diff | 1,024 elements | 1,636.5 | 442.0 | 3.70× faster |
| moveaxis | 1 × 3 | 2,060.5 | 556.0 | 3.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 429.1 | 115.7 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,020.0 | 1,890.0 | 3.71× faster |
| where | 3 elements | 487.8 | 131.2 | 3.72× faster |
| 2D vector addition | existing row, tuple as left operand | 451.4 | 121.3 | 3.72× faster |
| integer true divide | 3 elements, int64 | 517.7 | 138.7 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,810.0 | 1,020.0 | 3.74× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 433.9 | 116.1 | 3.74× faster |
| Output reuse: mean | 512 × 3, float64 | 6,770.0 | 1,810.0 | 3.74× faster |
| 3D vector subtraction | existing row, tuple as left operand | 458.1 | 122.4 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.0 | 119.1 | 3.75× faster |
| broadcast arrays | 1,024 elements | 940.0 | 249.5 | 3.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.8 | 114.0 | 3.77× faster |
| radians | 1,024 elements | 1,192.5 | 316.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 360.0 | 3.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,285.0 | 340.0 | 3.78× faster |
| where | 1,024 elements | 1,065.4 | 281.8 | 3.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.3 | 116.7 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 750.0 | 3.80× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,250.0 | 3.80× faster |
| ravel multi index | 3 elements | 612.5 | 161.0 | 3.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 360.0 | 3.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,780.0 | 1,255.0 | 3.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 800.0 | 3.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 800.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| linalg.norm | 1,024 elements | 1,199.3 | 314.0 | 3.82× faster |
| 3D vector addition | existing row, tuple as right operand | 439.8 | 115.1 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,701.5 | 705.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,050.0 | 3.84× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 460.0 | 3.84× faster |
| meshgrid | two 32-element vectors | 8,394.5 | 2,184.0 | 3.84× faster |
| diff | 3 elements | 1,401.5 | 364.5 | 3.84× faster |
| ones like | 1,024 elements | 1,137.0 | 295.5 | 3.85× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 460.0 | 3.85× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,350.0 | 3.85× faster |
| isposinf | 1,024 elements | 1,381.0 | 357.0 | 3.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 442.8 | 114.3 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 580.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 380.0 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,010.0 | 2,310.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| broadcast shapes | 1,024 elements | 894.5 | 227.0 | 3.94× faster |
| matmul | 1,024 elements | 883.4 | 224.0 | 3.94× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| broadcast shapes | 3 elements | 894.5 | 225.5 | 3.97× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 433.7 | 109.1 | 3.98× faster |
| Array method: all | 3 elements | 615.8 | 154.8 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.2 | 110.1 | 3.98× faster |
| rad2deg | 1,024 elements | 1,195.3 | 299.7 | 3.99× faster |
| degrees | 1,024 elements | 1,200.4 | 300.7 | 3.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 540.4 | 135.1 | 4.00× faster |
| Output reuse: argmin | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| unique: return index | 512 elements | 8,555.0 | 2,135.0 | 4.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,250.0 | 1,300.0 | 4.04× faster |
| take | 3 elements | 678.5 | 167.5 | 4.05× faster |
| identity | 2 × 2 | 1,153.0 | 284.0 | 4.06× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,990.0 | 7,130.0 | 4.07× faster |
| rollaxis | 1 × 3 | 501.0 | 123.0 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| rollaxis | 16 × 64 | 506.0 | 122.5 | 4.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,495.0 | 360.0 | 4.15× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,445.0 | 7,070.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,730.0 | 415.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,045.0 | 6,460.0 | 4.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,985.0 | 950.0 | 4.19× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 685.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.0 | 1,130.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 550.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,010.0 | 4.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,300.0 | 4.23× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 945.0 | 4.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| distance | 1,024 elements | 1,737.8 | 409.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.0 | 1,010.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 840.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,045.0 | 5,130.9 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| zeros like: dtype=float | 8 elements | 820.0 | 190.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| full like | 3 elements | 637.5 | 147.5 | 4.32× faster |
| cumsum | 1,024 elements | 4,388.0 | 1,009.5 | 4.35× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 650.0 | 4.35× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 190.0 | 4.37× faster |
| Output reuse: var | 512 × 3, float64 | 15,960.0 | 3,650.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| around | 1,024 elements | 900.0 | 205.5 | 4.38× faster |
| round | 1,024 elements | 841.2 | 191.8 | 4.39× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| ptp | 1,024 elements | 1,565.0 | 354.5 | 4.41× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 885.0 | 200.0 | 4.42× faster |
| expand dims | 3 elements | 1,187.0 | 268.0 | 4.43× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 440.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,030.0 | 6,090.0 | 4.44× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,580.0 | 1,030.0 | 4.45× faster |
| expand dims | 1,024 elements | 1,185.5 | 266.5 | 4.45× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,170.0 | 3,620.0 | 4.47× faster |
| Array protocol: iter | 1,024 int64 elements | 23,183.0 | 5,183.8 | 4.47× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,840.0 | 410.0 | 4.49× faster |
| clip | 1,024 elements | 1,635.5 | 363.8 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 280.0 | 4.54× faster |
| 2D vector dot product | pre-existing rows | 355.9 | 78.4 | 4.54× faster |
| Output reuse: take | 512 × 3, float64 | 2,045.0 | 450.0 | 4.54× faster |
| 3D vector dot product | pre-existing rows | 356.5 | 78.1 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| full | 3 elements | 504.0 | 110.0 | 4.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,030.0 | 4.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,400.0 | 4.58× faster |
| vecdot | 1,024 elements | 886.0 | 193.0 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,730.0 | 1,030.0 | 4.59× faster |
| bincount | 1,024 elements | 1,257.0 | 273.5 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 550.0 | 4.64× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.0 | 530.0 | 4.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.0 | 1,120.0 | 4.65× faster |
| broadcast to | 1,024 elements | 1,623.0 | 348.0 | 4.66× faster |
| broadcast to | 3 elements | 1,622.5 | 346.5 | 4.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 360.0 | 4.69× faster |
| array | 1,024 elements | 18,529.0 | 3,944.6 | 4.70× faster |
| Arguments: var correction | 512 × 3, float64 | 16,105.0 | 3,420.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,055.0 | 3,405.0 | 4.72× faster |
| repeat | 3 elements | 629.5 | 133.5 | 4.72× faster |
| array split | 1,024 elements | 4,434.0 | 937.5 | 4.73× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| interp | 3 elements | 549.0 | 115.0 | 4.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,745.0 | 365.0 | 4.78× faster |
| meshgrid | two 3-element vectors | 7,240.0 | 1,510.0 | 4.79× faster |
| 2D vector cross product | pre-existing rows | 351.2 | 73.2 | 4.80× faster |
| interp.unordered | 3 elements | 559.5 | 116.5 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,300.0 | 4.80× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 210.0 | 4.81× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,940.0 | 610.0 | 4.82× faster |
| interp | 1,024 elements | 3,330.0 | 690.0 | 4.83× faster |
| dot | 3 elements | 356.4 | 73.6 | 4.84× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 210.0 | 4.86× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 360.0 | 4.86× faster |
| operator.matmul | 1,024 elements | 876.0 | 180.0 | 4.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 480.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| operator.matmul | 3 elements | 476.0 | 96.5 | 4.93× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 660.0 | 4.94× faster |
| array split | 3 elements | 3,910.5 | 789.5 | 4.95× faster |
| split | 1,024 elements | 4,982.0 | 1,005.5 | 4.95× faster |
| prod | 1,024 elements | 2,234.0 | 450.0 | 4.96× faster |
| argwhere | 1,024 elements | 3,695.6 | 744.3 | 4.97× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| inner | 3 elements | 452.5 | 90.5 | 5.00× faster |
| split | 3 elements | 4,329.5 | 861.0 | 5.03× faster |
| dot | 1,024 elements | 792.9 | 156.6 | 5.06× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 470.0 | 5.09× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,020.0 | 200.0 | 5.10× faster |
| inner | 1,024 elements | 895.0 | 175.0 | 5.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,575.0 | 500.0 | 5.15× faster |
| linalg.det | 32 × 32 | 6,388.9 | 1,230.5 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| amax | 1,024 elements | 1,029.8 | 197.8 | 5.21× faster |
| determinant | 32 × 32 | 6,298.0 | 1,202.7 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.0 | 1,720.0 | 5.25× faster |
| amin | 1,024 elements | 1,092.1 | 207.2 | 5.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| std | 1,024 elements | 5,994.0 | 1,135.0 | 5.28× faster |
| Array method: mean | 1,024 elements | 1,609.5 | 302.5 | 5.32× faster |
| hstack | 3 elements | 902.6 | 169.5 | 5.33× faster |
| squared length | 1,024 elements | 825.1 | 154.2 | 5.35× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,285.0 | 240.0 | 5.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 180.0 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D vector squared length | pre-existing rows | 392.8 | 72.5 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,710.0 | 500.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 800.0 | 5.44× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 160.0 | 5.44× faster |
| Arguments: unique options | 512 elements | 16,430.0 | 3,020.0 | 5.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 401.0 | 73.2 | 5.48× faster |
| ravel multi index | 1,024 elements | 3,734.5 | 681.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 190.0 | 5.53× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,270.0 | 950.0 | 5.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,995.0 | 3,050.0 | 5.57× faster |
| squared length | 3 elements | 388.1 | 69.5 | 5.58× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 235.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,465.0 | 1,320.0 | 5.66× faster |
| Array method: mean | 3 elements | 1,390.5 | 245.5 | 5.66× faster |
| argmin | 1,024 elements | 1,038.5 | 181.5 | 5.72× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 450.0 | 5.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,970.0 | 340.0 | 5.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 490.0 | 5.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,250.6 | 214.7 | 5.82× faster |
| isclose | 1,024 elements | 10,177.0 | 1,742.0 | 5.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,330.0 | 1,750.0 | 5.90× faster |
| ones | 3 elements | 577.4 | 97.8 | 5.90× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,450.0 | 1,260.0 | 5.91× faster |
| diagflat | 32 elements | 2,583.5 | 435.0 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,640.0 | 1,790.0 | 5.94× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,420.0 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,735.0 | 1,790.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,735.0 | 450.0 | 6.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 480.0 | 6.08× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 280.0 | 6.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,755.0 | 450.0 | 6.12× faster |
| zeros like | 1,024 elements | 970.4 | 158.5 | 6.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,350.0 | 1,850.0 | 6.14× faster |
| Output reuse: amax | 8 × 3, float64 | 1,475.0 | 240.0 | 6.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,075.0 | 2,260.0 | 6.23× faster |
| unique: return index | 8 elements | 2,805.0 | 450.0 | 6.23× faster |
| random.uniform | 3 elements | 1,069.0 | 168.0 | 6.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| sum | 1,024 elements | 1,171.7 | 182.3 | 6.43× faster |
| Output reuse: all | 8 × 3, float64 | 1,385.0 | 215.0 | 6.44× faster |
| around | 3 elements | 745.0 | 115.5 | 6.45× faster |
| argmax | 3 elements | 762.0 | 117.5 | 6.49× faster |
| linspace | 1,024 elements | 3,122.0 | 478.8 | 6.52× faster |
| linspace: dtype=int64 | 8 samples | 3,275.0 | 500.0 | 6.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| Output reuse: any | 8 × 3, float64 | 1,465.0 | 220.0 | 6.66× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 430.0 | 6.70× faster |
| argmin | 3 elements | 782.0 | 116.5 | 6.71× faster |
| searchsorted | 3 elements | 632.0 | 94.0 | 6.72× faster |
| ones like | 3 elements | 819.0 | 121.5 | 6.74× faster |
| isneginf | 3 elements | 826.0 | 122.0 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Output reuse: amin | 8 × 3, float64 | 1,500.0 | 220.0 | 6.82× faster |
| argsort | 3 elements, non-monotonic | 896.0 | 131.0 | 6.84× faster |
| Arguments: interp period | 8 elements | 5,815.0 | 850.0 | 6.84× faster |
| round | 3 elements | 667.5 | 96.9 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| linspace: dtype=bool | 8 samples | 3,260.0 | 470.0 | 6.94× faster |
| allclose | 1,024 elements | 11,413.0 | 1,636.0 | 6.98× faster |
| outer | 3 elements | 1,087.0 | 155.5 | 6.99× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,090.0 | 4,010.0 | 7.00× faster |
| tile | 1,024 elements | 2,246.5 | 320.0 | 7.02× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,800.0 | 4,060.0 | 7.09× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,350.0 | 190.0 | 7.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,265.0 | 4,100.0 | 7.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 950.0 | 7.16× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 370.0 | 7.16× faster |
| linspace: endpoint=False | 8 samples | 2,445.0 | 340.0 | 7.19× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,985.0 | 1,805.0 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| diagflat | 3 elements | 2,294.0 | 317.5 | 7.23× faster |
| ptp | 3 elements | 1,366.0 | 188.0 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| zeros like | 3 elements | 717.9 | 98.2 | 7.31× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 450.0 | 7.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,800.0 | 1,600.0 | 7.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 185.0 | 7.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| any | 3 elements | 1,178.5 | 155.5 | 7.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 950.0 | 7.58× faster |
| prod | 3 elements | 948.5 | 123.5 | 7.68× faster |
| cumsum | 3 elements | 1,007.5 | 131.0 | 7.69× faster |
| amax | 3 elements | 913.5 | 116.9 | 7.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,175.0 | 3,470.0 | 7.83× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,440.0 | 3,455.0 | 7.94× faster |
| isposinf | 3 elements | 1,045.0 | 131.5 | 7.95× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 230.0 | 7.96× faster |
| nansum | 1,024 elements, finite/NaN | 4,450.0 | 550.0 | 8.09× faster |
| sum | 3 elements | 945.5 | 116.5 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,045.0 | 3,435.0 | 8.16× faster |
| interp.unordered | 1,024 elements | 42,293.5 | 5,172.0 | 8.18× faster |
| cumprod | 3 elements | 1,002.4 | 122.4 | 8.19× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,890.0 | 230.0 | 8.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,975.0 | 240.0 | 8.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,835.0 | 3,470.0 | 8.31× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,040.0 | 3,450.0 | 8.42× faster |
| mean | 1,024 elements | 1,828.5 | 217.0 | 8.43× faster |
| squared distance | 3 elements | 610.3 | 72.1 | 8.46× faster |
| 3D vector squared distance | pre-existing rows | 615.8 | 72.6 | 8.48× faster |
| amin | 3 elements | 970.0 | 114.1 | 8.50× faster |
| cross | 1,024 × 3 | 16,265.0 | 1,894.0 | 8.59× faster |
| 2D vector squared distance | pre-existing rows | 628.6 | 73.1 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| any | 1,024 elements | 1,355.5 | 157.0 | 8.63× faster |
| indices | 2 × 2 | 1,758.5 | 201.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,100.0 | 800.0 | 8.88× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 260.0 | 9.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 750.0 | 9.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,995.0 | 220.0 | 9.07× faster |
| 2D vector length (norm) | pre-existing rows | 757.3 | 83.3 | 9.09× faster |
| clip | 3 elements | 1,394.5 | 153.1 | 9.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| 3D vector distance | pre-existing rows | 1,023.5 | 110.0 | 9.30× faster |
| fabs | 1,024 elements | 2,126.0 | 227.5 | 9.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,920.0 | 520.0 | 9.46× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,720.0 | 180.0 | 9.56× faster |
| 2D vector distance | pre-existing rows | 1,071.4 | 111.8 | 9.58× faster |
| 3D vector length (norm) | pre-existing rows | 791.9 | 82.6 | 9.59× faster |
| linalg.norm | 3 elements | 754.9 | 78.1 | 9.67× faster |
| interp.periodic | 3 elements | 5,558.0 | 571.5 | 9.73× faster |
| all | 3 elements | 1,148.5 | 116.3 | 9.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 600.0 | 10.08× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,875.0 | 880.0 | 10.09× faster |
| roll | 1,024 elements | 4,632.0 | 459.0 | 10.09× faster |
| distance | 3 elements | 1,046.0 | 103.1 | 10.15× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,365.0 | 230.0 | 10.28× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 480.0 | 10.48× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| mean | 3 elements | 1,652.5 | 156.0 | 10.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 185.0 | 10.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,967.0 | 1,843.0 | 10.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 290.0 | 11.14× faster |
| nansum | 3 elements, finite/NaN | 2,332.5 | 207.5 | 11.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,798.0 | 1,667.0 | 11.28× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| normalize | 3 elements | 1,209.8 | 105.8 | 11.43× faster |
| determinant | 3 × 3 | 1,495.5 | 130.5 | 11.46× faster |
| Output reuse: std | 8 × 3, float64 | 5,570.0 | 470.0 | 11.85× faster |
| linalg.det | 3 × 3 | 1,578.5 | 130.8 | 12.07× faster |
| linspace | 3 elements | 2,423.6 | 199.8 | 12.13× faster |
| Arguments: unique equal nan | 8 elements | 5,000.0 | 410.0 | 12.20× faster |
| 3D vector normalization | pre-existing rows | 1,246.8 | 101.9 | 12.24× faster |
| Output reuse: var | 8 × 3, float64 | 5,405.0 | 440.0 | 12.28× faster |
| 2D vector normalization | pre-existing rows | 1,251.9 | 100.8 | 12.42× faster |
| unique: return counts | 8 elements | 5,165.0 | 410.0 | 12.60× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,615.0 | 2,285.0 | 12.96× faster |
| argwhere | 3 elements | 1,549.9 | 118.2 | 13.11× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,790.0 | 2,130.0 | 13.52× faster |
| random.randint | 3 elements | 2,745.5 | 202.5 | 13.56× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,310.0 | 610.0 | 13.62× faster |
| Output reuse: nansum | 8 × 3, float64 | 3,020.0 | 220.0 | 13.73× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,735.0 | 630.0 | 13.87× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,460.0 | 2,100.0 | 14.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,670.0 | 2,170.0 | 14.13× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,775.0 | 2,100.0 | 14.18× faster |
| roll | 3 elements | 4,260.0 | 295.5 | 14.42× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,060.0 | 2,140.0 | 14.51× faster |
| tile | 3 elements | 1,945.5 | 134.0 | 14.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,250.0 | 2,075.0 | 14.58× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,435.0 | 2,070.0 | 14.70× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,435.0 | 365.0 | 14.89× faster |
| Arguments: unique options | 8 elements | 8,825.0 | 590.0 | 14.96× faster |
| Arguments: var correction | 8 × 3, float64 | 5,385.0 | 360.0 | 14.96× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,720.0 | 380.0 | 15.05× faster |
| nanmax | 3 elements, finite/NaN | 1,750.5 | 116.0 | 15.09× faster |
| nanmin | 3 elements, finite/NaN | 1,739.5 | 114.5 | 15.19× faster |
| Arguments: std correction | 8 × 3, float64 | 5,640.0 | 370.0 | 15.24× faster |
| Array protocol: contains | 3 int64 elements | 1,052.1 | 67.9 | 15.49× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,645.0 | 360.0 | 15.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,405.0 | 330.0 | 16.38× faster |
| unique | 1,024 elements | 8,477.0 | 486.7 | 17.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 29,600.0 | 1,680.0 | 17.62× faster |
| sum method: out | 512 × 4 × 3, float64 | 29,670.0 | 1,680.0 | 17.66× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,710.0 | 1,560.0 | 18.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,770.0 | 1,560.0 | 18.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,220.0 | 850.0 | 19.08× faster |
| unique | 3 elements | 4,600.0 | 225.0 | 20.44× faster |
| std | 3 elements | 5,192.5 | 220.0 | 23.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,420.0 | 720.0 | 26.97× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,815.0 | 700.0 | 31.16× faster |
| unique: axis=0, return index | 8 × 2 | 16,085.0 | 510.0 | 31.54× faster |
| unique: axis=0, return counts | 512 × 2 | 139,065.0 | 4,350.0 | 31.97× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,910.1 | 4,610.0 | 32.08× faster |
| unique: axis=0, return index | 512 × 2 | 139,760.0 | 4,270.0 | 32.73× faster |
| isclose | 3 elements | 8,307.0 | 248.0 | 33.50× faster |
| unique: axis=0, return counts | 8 × 2 | 19,320.0 | 560.0 | 34.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,510.0 | 5,070.0 | 38.76× faster |
| allclose | 3 elements | 9,454.0 | 140.5 | 67.29× faster |
| 3D vector cross product | pre-existing rows | 11,591.5 | 100.8 | 115.00× faster |
| cross | 3 elements | 11,088.0 | 94.8 | 116.96× faster |
| Array protocol: repr | 3 int64 elements | 12,979.5 | 107.5 | 120.74× faster |
| coplanar | 4 points | 13,604.0 | 51.0 | 266.75× faster |
| coplanar | 1,024 points | 703,058.1 | 1,052.0 | 668.31× faster |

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
