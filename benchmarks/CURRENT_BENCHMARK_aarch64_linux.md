# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.05× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 70.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 70.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.1 | 56.2 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.3 | 56.7 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 128.0 | 126.2 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 211.9 | 205.3 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,255.5 | 83,388.5 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,655.9 | 69,894.9 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,000.1 | 15,031.6 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: reshape | 1,024 elements | 166.4 | 152.1 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 281.1 | 254.2 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,741.9 | 64,784.4 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,218.7 | 1,076.1 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,401.9 | 1,236.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,554.8 | 50,688.3 | 1.14× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 405.0 | 1.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.0 | 201.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 182.5 | 158.0 | 1.16× faster |
| Array method: tobytes | 3 elements | 102.6 | 88.8 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.0 | 127.0 | 1.16× faster |
| Array method: transpose | 3 elements | 187.5 | 158.5 | 1.18× faster |
| zeros | 1,024 elements | 201.7 | 167.8 | 1.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,995.2 | 10,660.1 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 795.0 | 640.0 | 1.24× faster |
| empty | 1,024 elements | 148.4 | 119.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 3 elements | 111.1 | 87.7 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 1,000.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 111.2 | 87.5 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.1 | 10,260.1 | 1.27× faster |
| Array method: reshape | 3 elements | 166.0 | 130.2 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,190.1 | 10,340.1 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 700.0 | 1.29× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.8 | 1,012.3 | 1.33× faster |
| nvarray | 3 elements | 128.7 | 96.8 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.5 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 450.0 | 1.33× faster |
| divide | 1,024 elements | 476.0 | 356.3 | 1.34× faster |
| minimum | 1,024 elements | 437.8 | 326.3 | 1.34× faster |
| maximum | 1,024 elements | 440.6 | 326.6 | 1.35× faster |
| square | 1,024 elements | 408.5 | 302.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 500.0 | 1.38× faster |
| sqrt | 1,024 elements | 588.4 | 423.1 | 1.39× faster |
| nvarray | 1,024 elements | 201.9 | 144.8 | 1.39× faster |
| flip | 1,024 elements | 345.5 | 247.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: isfinite | 512 × 3, float64 | 435.0 | 310.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| flip | 3 elements | 347.5 | 247.5 | 1.40× faster |
| count nonzero | 1,024 elements | 510.5 | 362.0 | 1.41× faster |
| logical xor | 1,024 elements | 852.4 | 602.5 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,410.1 | 5,230.0 | 1.42× faster |
| true divide | 1,024 elements | 493.4 | 347.3 | 1.42× faster |
| add | 1,024 elements | 427.4 | 300.6 | 1.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| zeros | 3 elements | 129.3 | 90.5 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 620.0 | 1.44× faster |
| empty | 3 elements | 133.9 | 93.1 | 1.44× faster |
| atleast 1d | 3 elements | 206.5 | 143.5 | 1.44× faster |
| integer divmod | 1,024 elements, int64 | 1,986.5 | 1,380.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 7,000.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.5 | 450.0 | 1.45× faster |
| random.seed | seed value | 1,378.5 | 951.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| var | 3 elements | 4,823.0 | 3,310.5 | 1.46× faster |
| isinf | 1,024 elements | 381.0 | 260.5 | 1.46× faster |
| var | 1,024 elements | 5,543.0 | 3,789.0 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,211.9 | 828.2 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| atleast 1d | 1,024 elements | 208.5 | 142.0 | 1.47× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 435.0 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| frombuffer.writable | 3 elements | 184.0 | 124.5 | 1.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 4,190.1 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,951.4 | 1,994.0 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,485.0 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 124.5 | 1.48× faster |
| integer less equal | 1,024 elements, int64 | 401.8 | 271.0 | 1.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,980.0 | 3,325.1 | 1.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,315.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 260.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.1 | 460.0 | 1.50× faster |
| isnan | 1,024 elements | 391.0 | 260.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.0 | 2,440.0 | 1.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,950.0 | 6,600.0 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 1,243.4 | 824.3 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,250.0 | 1.51× faster |
| arcsin | 1,024 elements | 4,077.5 | 2,690.0 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| bincount | 3 elements | 240.0 | 158.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| less equal | 1,024 elements | 403.5 | 265.2 | 1.52× faster |
| multiply | 1,024 elements | 451.7 | 296.7 | 1.52× faster |
| integer less | 1,024 elements, int64 | 400.5 | 262.1 | 1.53× faster |
| Array method: astype | 1,024 elements | 454.2 | 296.9 | 1.53× faster |
| random.rand | 1,024 elements | 3,758.5 | 2,455.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,145.1 | 4,660.0 | 1.53× faster |
| float64 | scalar 1,024 | 125.0 | 81.5 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| remainder | 3 elements | 249.1 | 162.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,001.6 | 1,299.6 | 1.54× faster |
| sqrt out | 512 elements | 470.1 | 305.0 | 1.54× faster |
| mod | 3 elements | 249.4 | 161.8 | 1.54× faster |
| Array protocol: unpickle | 3 int64 elements | 2,555.6 | 1,657.1 | 1.54× faster |
| float64 | scalar 3 | 125.0 | 81.0 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,790.1 | 3,750.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| power | 3 elements | 255.8 | 165.5 | 1.55× faster |
| multiply | 3 elements | 244.2 | 157.5 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 422.8 | 272.5 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.1 | 3,750.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.5 | 1,900.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 610.0 | 1.56× faster |
| greater equal | 1,024 elements | 401.9 | 257.7 | 1.56× faster |
| deg2rad | 3 elements | 213.6 | 136.9 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| add | 3 elements | 241.8 | 154.9 | 1.56× faster |
| pow | 3 elements | 260.8 | 166.8 | 1.56× faster |
| degrees | 3 elements | 225.0 | 143.8 | 1.56× faster |
| greater | 1,024 elements | 404.4 | 258.4 | 1.57× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.1 | 4,410.0 | 1.57× faster |
| radians | 3 elements | 213.8 | 136.4 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 2,200.0 | 1.57× faster |
| array | 3 elements | 227.0 | 144.7 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 407.8 | 259.4 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.5 | 700.0 | 1.57× faster |
| arctan | 1,024 elements | 3,404.0 | 2,163.5 | 1.57× faster |
| integer subtract | 1,024 elements, int64 | 468.1 | 296.9 | 1.58× faster |
| equal | 1,024 elements | 423.3 | 268.3 | 1.58× faster |
| Array method: all | 1,024 elements | 779.3 | 493.7 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,001.0 | 7,600.0 | 1.58× faster |
| indices | 32 × 32 | 2,377.0 | 1,504.0 | 1.58× faster |
| less | 1,024 elements | 408.3 | 258.2 | 1.58× faster |
| bitwise and | 1,024 elements | 481.3 | 304.3 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 950.0 | 600.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 950.0 | 600.0 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,000.0 | 1.58× faster |
| Array method: copy | 3 elements | 171.4 | 108.2 | 1.58× faster |
| Array method: copy | 1,024 elements | 332.4 | 209.8 | 1.58× faster |
| iterable | 3 elements | 112.5 | 71.0 | 1.58× faster |
| fmax | 1,024 elements | 444.5 | 280.5 | 1.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,750.0 | 1,100.0 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| bitwise or | 1,024 elements | 468.2 | 294.2 | 1.59× faster |
| subtract | 3 elements | 242.0 | 151.9 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 590.0 | 1.59× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 2,590.0 | 1.59× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,420.0 | 9,670.1 | 1.59× faster |
| Output reuse: minimum | 512 × 3, float64 | 830.0 | 520.0 | 1.60× faster |
| power | 1,024 elements | 6,799.4 | 4,258.2 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| iterable | 1,024 elements | 113.0 | 70.5 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 437.5 | 272.5 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 418.7 | 260.6 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Array method: flatten | 3 elements | 174.9 | 108.8 | 1.61× faster |
| bitwise xor | 1,024 elements | 466.7 | 290.2 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 417.9 | 259.3 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 285.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,850.0 | 9,200.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,140.0 | 1,325.0 | 1.62× faster |
| pow | 1,024 elements | 6,817.3 | 4,215.1 | 1.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.2 | 307.5 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: degrees | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 424.7 | 260.0 | 1.63× faster |
| fmin | 1,024 elements | 453.0 | 277.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| around.decimals | 1,024 elements | 2,141.5 | 1,307.5 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 614.7 | 374.2 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 329.0 | 200.2 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| floor divide | 1,024 elements | 4,937.8 | 2,998.3 | 1.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 474.7 | 288.0 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 495.0 | 300.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,750.5 | 7,100.0 | 1.66× faster |
| trunc | 3 elements | 238.5 | 144.0 | 1.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| rad2deg | 3 elements | 226.4 | 136.2 | 1.66× faster |
| operator.xor | 1,024 elements | 484.4 | 291.1 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 450.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.5 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.5 | 450.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 441.0 | 263.7 | 1.67× faster |
| isfinite | 1,024 elements | 377.0 | 225.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.1 | 6,260.1 | 1.68× faster |
| take | 1,024 elements | 1,380.0 | 820.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 487.7 | 288.8 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,837.5 | 4,043.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 443.3 | 260.8 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 445.2 | 261.7 | 1.70× faster |
| signbit | 1,024 elements | 351.5 | 206.5 | 1.70× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| not equal | 1,024 elements | 436.9 | 256.4 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,800.0 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 637.2 | 373.1 | 1.71× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 615.0 | 360.0 | 1.71× faster |
| fmax | 3 elements | 268.0 | 156.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| fabs | 3 elements | 246.0 | 143.5 | 1.71× faster |
| integer operator.not equal | 1,024 elements, int64 | 452.2 | 262.9 | 1.72× faster |
| concatenate | 1,024 elements | 675.5 | 392.5 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| floor divide | 3 elements | 265.8 | 154.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| fmin.different | 1,024 elements | 421.5 | 244.0 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,120.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.1 | 340.0 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 720.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D vector addition | pre-existing rows | 264.7 | 151.8 | 1.74× faster |
| atleast 2d | 3 elements | 384.0 | 220.0 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.9 | 128.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 730.0 | 1.75× faster |
| arcsinh | 3 elements | 254.5 | 145.0 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,600.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 330.0 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 430.5 | 244.2 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,500.0 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 430.0 | 243.8 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| fromiter | 3 elements | 432.0 | 244.5 | 1.77× faster |
| logical and | 1,024 elements | 750.1 | 424.2 | 1.77× faster |
| 3D vector addition | pre-existing rows | 270.0 | 152.6 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,825.0 | 4,420.0 | 1.77× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| true divide | 3 elements | 240.4 | 135.6 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| logical or | 1,024 elements | 744.5 | 419.2 | 1.78× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| trunc | 1,024 elements | 391.0 | 219.5 | 1.78× faster |
| atleast 2d | 1,024 elements | 383.0 | 215.0 | 1.78× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 267.9 | 149.6 | 1.79× faster |
| rint | 1,024 elements | 378.0 | 211.0 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 1,207.7 | 673.9 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 268.3 | 149.7 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 395.0 | 220.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 500.0 | 1.80× faster |
| sinh | 3 elements | 245.5 | 136.0 | 1.81× faster |
| ndim | 1,024 elements | 159.0 | 88.0 | 1.81× faster |
| frombuffer | 3 elements | 220.5 | 122.0 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| frombuffer | 1,024 elements | 221.0 | 122.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| fmin | 3 elements | 272.0 | 150.0 | 1.81× faster |
| empty like | 3 elements | 203.5 | 112.0 | 1.82× faster |
| integer subtract | 3 elements, int64 | 244.5 | 134.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| integer divmod | 3 elements, int64 | 553.0 | 303.6 | 1.82× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 450.0 | 1.82× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 565.0 | 310.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| ndim | 3 elements | 160.0 | 87.5 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.5 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,015.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,515.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.5 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,401.0 | 6,200.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.4 | 151.0 | 1.84× faster |
| logical not | 1,024 elements | 672.8 | 364.9 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,594.5 | 2,490.5 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| diagonal | 32 × 32 | 528.0 | 284.5 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.3 | 150.3 | 1.86× faster |
| diagonal | 1 × 3 | 523.5 | 281.5 | 1.86× faster |
| integer add | 1,024 elements, int64 | 509.7 | 274.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,050.5 | 5,400.0 | 1.86× faster |
| rint | 3 elements | 231.0 | 124.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| logical xor | 3 elements | 243.3 | 130.5 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 970.0 | 1.87× faster |
| Output reuse: tan | 512 × 3, float64 | 5,805.0 | 3,110.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| concatenate | 3 elements | 390.5 | 209.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.5 | 5,400.0 | 1.87× faster |
| subtract | 1,024 elements | 437.4 | 233.6 | 1.87× faster |
| unique: return counts | 512 elements | 7,575.1 | 4,040.1 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| copy | 1,024 elements | 453.5 | 241.5 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| log1p | 3 elements | 240.5 | 128.0 | 1.88× faster |
| operator.divmod | 3 elements | 593.9 | 316.0 | 1.88× faster |
| integer multiply | 3 elements, int64 | 242.0 | 128.7 | 1.88× faster |
| Array method: astype | 3 elements | 221.9 | 118.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,545.1 | 820.0 | 1.88× faster |
| log10 | 3 elements | 248.0 | 131.5 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.1 | 3,890.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.5 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 481.9 | 255.1 | 1.89× faster |
| integer true divide | 1,024 elements, int64 | 1,207.6 | 638.5 | 1.89× faster |
| integer add | 3 elements, int64 | 255.7 | 135.1 | 1.89× faster |
| arctan2 | 3 elements | 271.8 | 143.5 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| logical or | 3 elements | 245.0 | 128.8 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 1,487.9 | 780.1 | 1.91× faster |
| random.uniform | 1,024 elements | 4,750.5 | 2,490.5 | 1.91× faster |
| Output reuse: sign | 512 × 3, float64 | 955.0 | 500.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 450.0 | 1.91× faster |
| exp | 1,024 elements | 3,139.5 | 1,642.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| arcsin | 3 elements | 243.0 | 127.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 1,490.5 | 778.1 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| expm1 | 3 elements | 242.5 | 126.5 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| abs | 1,024 elements | 391.4 | 203.2 | 1.93× faster |
| negative | 1,024 elements | 369.5 | 191.8 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,225.7 | 635.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.5 | 5,900.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| arctan | 3 elements | 242.5 | 125.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,650.0 | 6,000.0 | 1.94× faster |
| Array method: min | 1,024 elements | 459.6 | 236.6 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.5 | 2,800.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,504.9 | 772.8 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 5,700.0 | 1.95× faster |
| sign | 1,024 elements | 699.0 | 358.7 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,900.0 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.5 | 189.5 | 1.95× faster |
| maximum | 3 elements | 257.8 | 132.2 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 119.0 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 660.0 | 1.95× faster |
| log2 | 3 elements | 238.5 | 122.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,250.0 | 7,800.0 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Array method: max | 1,024 elements | 459.7 | 234.3 | 1.96× faster |
| minimum | 3 elements | 244.8 | 124.7 | 1.96× faster |
| fmin.different | 3 elements | 238.0 | 121.0 | 1.97× faster |
| right shift | 3 elements | 241.2 | 122.6 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,550.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| square | 3 elements | 251.0 | 127.5 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| column stack | 1,024 elements | 1,665.0 | 844.5 | 1.97× faster |
| Output reuse: log | 8 × 3, float64 | 395.0 | 200.0 | 1.97× faster |
| integer operator.subtract | 3 elements, int64 | 264.1 | 133.6 | 1.98× faster |
| absolute | 1,024 elements | 378.0 | 191.1 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 251.6 | 127.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| divide | 3 elements | 268.7 | 135.4 | 1.98× faster |
| integer pow | 3 elements, int64 | 250.7 | 126.2 | 1.99× faster |
| integer mod | 3 elements, int64 | 243.8 | 122.6 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.5 | 2.00× faster |
| log1p | 1,024 elements | 4,967.0 | 2,484.5 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 570.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| less | 3 elements | 248.0 | 124.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| log | 3 elements | 258.0 | 129.0 | 2.00× faster |
| bitwise xor | 3 elements | 239.9 | 119.8 | 2.00× faster |
| isinf | 3 elements | 256.5 | 128.0 | 2.00× faster |
| left shift | 1,024 elements | 500.1 | 249.4 | 2.01× faster |
| bitwise and | 3 elements | 243.1 | 121.0 | 2.01× faster |
| integer power | 3 elements, int64 | 241.3 | 120.0 | 2.01× faster |
| empty like | 1,024 elements | 230.5 | 114.5 | 2.01× faster |
| signbit | 3 elements | 257.5 | 127.5 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 263.8 | 130.3 | 2.02× faster |
| logical and | 3 elements | 258.0 | 127.4 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,145.0 | 2.03× faster |
| isnan | 3 elements | 257.5 | 127.0 | 2.03× faster |
| floor | 1,024 elements | 392.2 | 193.0 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 381.5 | 187.7 | 2.03× faster |
| exp | 3 elements | 246.0 | 121.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 5,600.0 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 263.7 | 129.3 | 2.04× faster |
| bitwise or | 3 elements | 253.5 | 123.9 | 2.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 10,150.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 740.0 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 389.7 | 189.7 | 2.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,840.0 | 2.06× faster |
| integer not equal | 3 elements, int64 | 244.3 | 118.8 | 2.06× faster |
| hypot | 3 elements | 256.5 | 124.6 | 2.06× faster |
| left shift | 3 elements | 254.6 | 123.6 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| isfinite | 3 elements | 264.0 | 128.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| copy | 3 elements | 314.0 | 151.5 | 2.07× faster |
| tan | 3 elements | 227.8 | 109.8 | 2.07× faster |
| tan | 1,024 elements | 4,353.0 | 2,094.2 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| cos | 3 elements | 230.1 | 110.5 | 2.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| sin | 3 elements | 220.0 | 105.6 | 2.08× faster |
| arccos | 3 elements | 229.6 | 110.2 | 2.08× faster |
| integer less equal | 3 elements, int64 | 247.4 | 118.6 | 2.09× faster |
| integer equal | 3 elements, int64 | 261.6 | 125.4 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.1 | 500.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| expm1 | 1,024 elements | 3,840.5 | 1,836.0 | 2.09× faster |
| integer less | 3 elements, int64 | 249.9 | 119.4 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| right shift | 1,024 elements | 540.3 | 257.5 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise xor | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: ceil | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| equal | 3 elements | 246.1 | 117.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.1 | 4,800.0 | 2.11× faster |
| operator.right shift | 1,024 elements | 562.7 | 266.1 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,100.0 | 2.12× faster |
| size | 3 elements | 196.0 | 92.5 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| size | 1,024 elements | 198.0 | 93.0 | 2.13× faster |
| isscalar | 1,024 elements | 528.0 | 248.0 | 2.13× faster |
| integer remainder | 3 elements, int64 | 250.8 | 117.7 | 2.13× faster |
| not equal | 3 elements | 246.3 | 115.4 | 2.13× faster |
| positive | 3 elements | 227.4 | 106.5 | 2.14× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| greater | 3 elements | 247.4 | 115.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| operator.floordiv | 3 elements | 262.3 | 122.3 | 2.14× faster |
| less equal | 3 elements | 250.4 | 116.7 | 2.15× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| greater equal | 3 elements | 247.5 | 115.0 | 2.15× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,485.0 | 690.0 | 2.15× faster |
| integer maximum | 3 elements, int64 | 238.7 | 110.9 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.5 | 1,300.0 | 2.15× faster |
| isscalar | 3 elements | 530.0 | 246.0 | 2.15× faster |
| integer positive | 3 elements, int64 | 215.8 | 100.1 | 2.16× faster |
| Array protocol: pickle | 3 int64 elements | 4,155.3 | 1,927.3 | 2.16× faster |
| ceil | 1,024 elements | 403.4 | 187.0 | 2.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer greater | 3 elements, int64 | 255.3 | 118.3 | 2.16× faster |
| invert | 3 elements | 213.5 | 98.9 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 257.9 | 119.2 | 2.16× faster |
| integer minimum | 3 elements, int64 | 240.8 | 111.2 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| bitwise not | 3 elements | 214.2 | 98.8 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,250.5 | 5,650.5 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 271.1 | 125.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 215.4 | 99.2 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 271.4 | 124.8 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,600.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,000.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,500.0 | 2.18× faster |
| operator.right shift | 3 elements | 268.6 | 123.1 | 2.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,310.0 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 272.6 | 124.8 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.0 | 5,400.5 | 2.18× faster |
| sign | 3 elements | 219.5 | 100.4 | 2.19× faster |
| operator.left shift | 3 elements | 281.6 | 128.8 | 2.19× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,520.0 | 2.19× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 265.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,800.0 | 2.19× faster |
| copysign | 1,024 elements | 703.0 | 321.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 448.2 | 204.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 4,800.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| operator.xor | 3 elements | 265.2 | 120.5 | 2.20× faster |
| bitwise invert | 3 elements | 216.7 | 98.4 | 2.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| operator.left shift | 1,024 elements | 523.6 | 236.6 | 2.21× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| logical not | 3 elements | 235.1 | 105.9 | 2.22× faster |
| interp.periodic | 1,024 elements | 24,752.2 | 11,141.6 | 2.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.3 | 125.6 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 475.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| vstack | 1,024 elements | 1,597.0 | 715.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,950.0 | 5,350.0 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.7 | 119.1 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 266.6 | 118.8 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.5 | 2.25× faster |
| sqrt | 3 elements | 220.2 | 97.9 | 2.25× faster |
| integer operator.not equal | 3 elements, int64 | 264.8 | 117.7 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 495.0 | 220.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.5 | 400.0 | 2.25× faster |
| 3D vector unary plus | pre-existing rows | 233.5 | 103.7 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 264.4 | 117.3 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,700.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.1 | 2,850.0 | 2.26× faster |
| integer absolute | 3 elements, int64 | 216.4 | 95.9 | 2.26× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 350.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 5,400.5 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 500.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 216.9 | 95.9 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| copysign | 3 elements | 259.5 | 114.5 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 330.0 | 2.27× faster |
| integer operator.positive | 1,024 elements, int64 | 457.4 | 201.2 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 266.3 | 117.1 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 265.8 | 116.8 | 2.28× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 259.7 | 114.0 | 2.28× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| in-place bitwise xor | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 288.9 | 125.7 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Array method: min | 3 elements | 356.8 | 155.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| column stack | 3 elements | 1,119.0 | 483.5 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer operator.absolute | 1,024 elements, int64 | 463.1 | 199.8 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 5,300.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 435.5 | 187.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,250.0 | 2.33× faster |
| negative | 3 elements | 217.4 | 93.3 | 2.33× faster |
| result type | 1,024 elements | 165.6 | 71.0 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 436.9 | 187.3 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| reshape | 1,024 elements | 505.5 | 216.5 | 2.33× faster |
| abs | 3 elements | 229.3 | 98.2 | 2.34× faster |
| divmod | 1,024 elements | 5,187.3 | 2,221.4 | 2.34× faster |
| invert | 1,024 elements | 450.9 | 192.5 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 217.1 | 92.5 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 217.2 | 92.5 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.5 | 1,000.0 | 2.35× faster |
| integer operator.negative | 3 elements, int64 | 233.6 | 99.3 | 2.35× faster |
| unravel index | 1,024 elements | 1,789.5 | 760.5 | 2.35× faster |
| hypot | 1,024 elements | 4,358.7 | 1,852.3 | 2.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,200.0 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 232.2 | 98.5 | 2.36× faster |
| unravel index | 3 elements | 507.0 | 215.0 | 2.36× faster |
| 2D vector unary plus | pre-existing rows | 233.4 | 98.8 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,660.0 | 3,230.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,050.0 | 2.38× faster |
| ceil | 3 elements | 218.6 | 91.8 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| result type | 3 elements | 164.7 | 69.0 | 2.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 900.0 | 2.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.1 | 2,200.0 | 2.40× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.1 | 2,200.0 | 2.40× faster |
| diag | 32 elements | 927.5 | 385.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,450.0 | 4,740.0 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,105.1 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 435.0 | 180.0 | 2.42× faster |
| bitwise invert | 1,024 elements | 447.4 | 184.8 | 2.42× faster |
| arange | 3 elements | 284.3 | 117.4 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,100.5 | 5,800.0 | 2.43× faster |
| nonzero | 3 elements | 410.0 | 168.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,800.0 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 640.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,183.1 | 3,764.0 | 2.44× faster |
| integer operator.invert | 3 elements, int64 | 251.1 | 102.9 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| floor | 3 elements | 236.7 | 96.8 | 2.45× faster |
| repeat | 1,024 elements | 1,862.0 | 759.5 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| absolute | 3 elements | 230.6 | 93.8 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,050.0 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 237.1 | 96.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Array method: max | 3 elements | 363.1 | 146.9 | 2.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| array equiv | 1,024 elements | 1,311.5 | 529.5 | 2.48× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,115.0 | 450.0 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.5 | 1,150.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,250.0 | 2.48× faster |
| around.decimals | 3 elements | 1,549.0 | 623.5 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.5 | 1,650.0 | 2.49× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,100.5 | 4,050.0 | 2.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 900.1 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 4,500.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 3,900.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,150.5 | 4,050.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.5 | 2,900.0 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,400.0 | 2.52× faster |
| Array method: prod | 3 elements | 444.0 | 176.0 | 2.52× faster |
| 2D vector negation | pre-existing rows | 233.9 | 92.4 | 2.53× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,595.0 | 630.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 3,000.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| full | 1,024 elements | 710.5 | 279.5 | 2.54× faster |
| Arguments: index range | 512 × 3, float64 | 17,025.1 | 6,690.1 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| shape | 1,024 elements | 183.5 | 72.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 3,900.0 | 2.55× faster |
| vstack | 3 elements | 1,261.0 | 494.0 | 2.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,150.0 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| bitwise not | 1,024 elements | 475.8 | 186.1 | 2.56× faster |
| Array method: any | 3 elements | 729.0 | 284.5 | 2.56× faster |
| shape | 3 elements | 184.5 | 72.0 | 2.56× faster |
| Arguments: unique equal nan | 512 elements | 6,970.1 | 2,715.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,400.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| round.decimals | 3 elements | 1,598.5 | 619.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| bool | scalar 1,024 | 183.5 | 71.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| log2 | 1,024 elements | 3,648.5 | 1,407.5 | 2.59× faster |
| integer operator.invert | 1,024 elements, int64 | 476.6 | 183.7 | 2.59× faster |
| bool | scalar 3 | 187.0 | 72.0 | 2.60× faster |
| log | 1,024 elements | 3,853.5 | 1,482.5 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,750.0 | 2.60× faster |
| diag | 3 elements | 755.0 | 290.0 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,185.0 | 455.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,150.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| Output reuse: sum | 512 × 3, float64 | 4,700.1 | 1,800.0 | 2.61× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.1 | 1,390.1 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,400.0 | 2.61× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.5 | 108.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,000.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| eye | 32 × 32 | 999.0 | 379.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 690.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,750.0 | 1,800.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,220.0 | 2.64× faster |
| 3D vector negation | pre-existing rows | 244.7 | 92.7 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.1 | 475.0 | 2.65× faster |
| sin | 1,024 elements | 3,980.0 | 1,496.2 | 2.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 690.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 810.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| array equal | 1,024 elements | 1,149.5 | 431.0 | 2.67× faster |
| sinh | 1,024 elements | 6,413.0 | 2,399.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.5 | 1,100.0 | 2.68× faster |
| ones | 1,024 elements | 766.2 | 285.0 | 2.69× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 880.0 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,450.0 | 4,600.0 | 2.71× faster |
| reshape | 3 elements | 526.5 | 194.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.5 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.5 | 700.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.1 | 1,450.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,050.0 | 4,800.0 | 2.72× faster |
| transpose | 1 × 3 | 307.5 | 113.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,975.1 | 725.0 | 2.72× faster |
| transpose | 16 × 64 | 307.0 | 112.5 | 2.73× faster |
| arctan2 | 1,024 elements | 8,386.3 | 3,071.9 | 2.73× faster |
| sin out | 512 elements | 2,240.1 | 820.0 | 2.73× faster |
| cos | 1,024 elements | 4,420.0 | 1,611.9 | 2.74× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,775.0 | 1,010.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,600.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 340.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 4,600.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.5 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.5 | 900.0 | 2.78× faster |
| Output reuse: equal | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| arccos | 1,024 elements | 5,193.9 | 1,865.2 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.5 | 4,300.0 | 2.79× faster |
| outer | 1,024 elements | 6,717.5 | 2,405.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| eye | 2 × 2 | 762.0 | 272.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,450.0 | 2,300.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 4,600.0 | 2.80× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 290.0 | 2.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| array equiv | 3 elements | 1,082.0 | 384.5 | 2.81× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| full like | 1,024 elements | 854.0 | 302.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.5 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.5 | 5,800.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 950.5 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 275.0 | 2.87× faster |
| all | 1,024 elements | 1,292.8 | 448.6 | 2.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 780.0 | 2.88× faster |
| divmod | 3 elements | 599.7 | 207.6 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 270.0 | 2.89× faster |
| sort | 3 elements, non-monotonic | 571.0 | 197.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 389.1 | 134.1 | 2.90× faster |
| count nonzero | 3 elements | 226.5 | 78.0 | 2.90× faster |
| normalize | 1,024 elements | 1,857.5 | 638.7 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.5 | 2,300.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,785.0 | 612.5 | 2.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,400.0 | 480.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| stack | 1,024 elements | 1,814.5 | 620.6 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,300.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.5 | 2,300.0 | 2.94× faster |
| Array method: sum | 1,024 elements | 531.6 | 181.1 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,810.0 | 611.0 | 2.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,745.1 | 4,970.0 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,550.5 | 2,200.0 | 2.98× faster |
| Arguments: interp period | 512 elements | 9,540.1 | 3,200.0 | 2.98× faster |
| Array protocol: iter | 3 int64 elements | 462.5 | 154.7 | 2.99× faster |
| Arguments: std correction | 512 × 3, float64 | 14,770.1 | 4,940.0 | 2.99× faster |
| trace | 32 × 32 | 769.5 | 257.0 | 2.99× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.5 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,300.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 565.0 | 3.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,815.0 | 600.0 | 3.02× faster |
| intp | scalar 3 | 212.0 | 70.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,150.5 | 5,000.0 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 14,900.1 | 4,910.1 | 3.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,250.0 | 3.04× faster |
| int64 | scalar 1,024 | 211.5 | 69.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 340.0 | 3.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.5 | 2,200.0 | 3.07× faster |
| trace | 1 × 3 | 750.5 | 244.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.5 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| intp | scalar 1,024 | 214.5 | 69.5 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.5 | 1,100.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,177.0 | 380.0 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 655.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,150.5 | 5,200.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.5 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: index range | 8 × 3, float64 | 1,435.1 | 460.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,900.5 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| array equal | 3 elements | 896.0 | 286.5 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,650.0 | 5,000.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 680.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| fliplr | 3 elements | 270.0 | 86.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 390.0 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,145.0 | 680.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 950.0 | 3.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,910.1 | 4,720.0 | 3.16× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.5 | 3.16× faster |
| squeeze | 1 × 3 | 239.0 | 75.5 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Array method: sum | 3 elements | 354.8 | 111.9 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,000.0 | 3.18× faster |
| fliplr | 1,024 elements | 273.5 | 86.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,634.2 | 512.2 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.5 | 2,100.0 | 3.19× faster |
| random.randint | 1,024 elements | 8,753.0 | 2,743.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,050.0 | 4,400.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 670.0 | 3.19× faster |
| linspace: dtype=float64 | 512 samples | 3,420.0 | 1,070.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 413.0 | 129.0 | 3.20× faster |
| positive | 1,024 elements | 650.4 | 203.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 419.0 | 130.5 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.0 | 157.3 | 3.22× faster |
| ix  | 1,024 elements | 1,751.5 | 543.3 | 3.22× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.5 | 157.1 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.5 | 4,900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| stack | 3 elements | 1,400.3 | 433.8 | 3.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.1 | 2,340.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| cumprod | 1,024 elements | 4,482.9 | 1,381.4 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,692.1 | 5,437.7 | 3.25× faster |
| int64 | scalar 3 | 228.0 | 70.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,850.0 | 3.26× faster |
| arange | 1,024 elements | 669.0 | 205.3 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.5 | 4,800.0 | 3.26× faster |
| identity | 32 × 32 | 1,361.0 | 417.0 | 3.26× faster |
| flatnonzero | 3 elements | 752.5 | 230.5 | 3.26× faster |
| integer remainder | 1,024 elements, int64 | 1,623.5 | 496.6 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| argmax | 1,024 elements | 1,051.0 | 320.5 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| broadcast arrays | 3 elements | 917.5 | 279.5 | 3.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 540.0 | 3.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 370.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 520.5 | 157.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 520.5 | 156.6 | 3.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 500.5 | 150.5 | 3.33× faster |
| matmul | 3 elements | 494.2 | 148.6 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,664.5 | 499.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.5 | 600.0 | 3.33× faster |
| Array method: any | 1,024 elements | 864.0 | 259.0 | 3.34× faster |
| Output reuse: mean | 512 × 3, float64 | 6,010.0 | 1,800.0 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 3D vector addition | indexed row, tuple as right operand | 522.7 | 156.0 | 3.35× faster |
| broadcast arrays | 1,024 elements | 930.0 | 277.5 | 3.35× faster |
| integer mod | 1,024 elements, int64 | 1,704.5 | 508.5 | 3.35× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.4 | 158.1 | 3.35× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.1 | 163.9 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 610.0 | 3.36× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 975.0 | 290.0 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,095.0 | 2,110.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| diff | 1,024 elements | 1,609.5 | 476.5 | 3.38× faster |
| ix  | 3 elements | 1,746.3 | 515.8 | 3.39× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.2 | 150.6 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 504.8 | 148.5 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.5 | 1,000.0 | 3.40× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 625.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| moveaxis | 1 × 3 | 1,995.0 | 581.5 | 3.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| moveaxis | 16 × 64 | 2,013.0 | 583.5 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 2,020.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 2,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 518.9 | 150.0 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 516.0 | 148.9 | 3.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,650.0 | 2,200.0 | 3.48× faster |
| nonzero | 1,024 elements | 2,272.5 | 653.5 | 3.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.5 | 3.50× faster |
| random.rand | 3 elements | 453.0 | 129.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 529.0 | 151.1 | 3.50× faster |
| diff | 3 elements | 1,374.5 | 391.5 | 3.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.8 | 117.8 | 3.51× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 423.4 | 120.1 | 3.53× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 522.5 | 148.2 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,811.1 | 2,202.5 | 3.55× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 539.6 | 151.8 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,050.1 | 1,420.0 | 3.56× faster |
| remainder | 1,024 elements | 4,894.4 | 1,373.7 | 3.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 490.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| ravel multi index | 3 elements | 616.0 | 172.0 | 3.58× faster |
| linspace: dtype=int64 | 512 samples | 4,155.0 | 1,160.0 | 3.58× faster |
| 2D vector subtraction | existing row, tuple as right operand | 425.9 | 118.9 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,075.0 | 1,415.1 | 3.59× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 590.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| ones like | 1,024 elements | 1,026.0 | 284.5 | 3.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| log10 | 1,024 elements | 5,345.0 | 1,479.0 | 3.61× faster |
| 2D vector addition | existing row, tuple as left operand | 425.3 | 117.4 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 428.4 | 118.0 | 3.63× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 490.0 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 580.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,150.0 | 3.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.1 | 1,530.0 | 3.67× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,685.0 | 1,275.0 | 3.67× faster |
| mod | 1,024 elements | 5,191.2 | 1,411.8 | 3.68× faster |
| linspace: retstep=True | 512 samples | 3,200.0 | 870.0 | 3.68× faster |
| 2D vector addition | existing row, tuple as right operand | 430.2 | 116.7 | 3.69× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.2 | 119.8 | 3.69× faster |
| linspace: dtype=bool | 512 samples | 3,730.1 | 1,010.0 | 3.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,350.0 | 365.0 | 3.70× faster |
| deg2rad | 1,024 elements | 1,188.9 | 320.3 | 3.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.1 | 1,270.0 | 3.72× faster |
| integer operator.matmul | 3 elements, int64 | 456.8 | 122.9 | 3.72× faster |
| where | 1,024 elements | 1,071.4 | 287.9 | 3.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 426.2 | 114.5 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,266.3 | 339.7 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 556.0 | 149.1 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 429.8 | 114.9 | 3.74× faster |
| 3D vector subtraction | existing row, tuple as left operand | 445.9 | 119.1 | 3.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| identity | 2 × 2 | 1,108.0 | 295.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| flatnonzero | 1,024 elements | 2,697.5 | 716.5 | 3.76× faster |
| squared distance | 1,024 elements | 1,319.2 | 349.5 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| vecdot | 3 elements | 414.5 | 109.5 | 3.79× faster |
| hstack | 1,024 elements | 1,428.9 | 377.3 | 3.79× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.0 | 118.0 | 3.79× faster |
| integer divide | 3 elements, int64 | 519.4 | 137.1 | 3.79× faster |
| take | 3 elements | 678.5 | 179.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 3D vector addition | existing row, tuple as right operand | 446.6 | 117.4 | 3.80× faster |
| fromiter | 1,024 elements | 13,529.1 | 3,553.0 | 3.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| where | 3 elements | 509.8 | 133.3 | 3.82× faster |
| radians | 1,024 elements | 1,179.8 | 307.2 | 3.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,460.0 | 380.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| broadcast shapes | 3 elements | 912.5 | 236.5 | 3.86× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.1 | 430.0 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,310.0 | 3.89× faster |
| rollaxis | 16 × 64 | 501.5 | 129.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| isposinf | 1,024 elements | 1,469.0 | 377.5 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.5 | 1,000.0 | 3.90× faster |
| rollaxis | 1 × 3 | 503.5 | 129.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,050.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| broadcast shapes | 1,024 elements | 924.0 | 236.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 745.0 | 190.0 | 3.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.5 | 107.9 | 3.92× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,500.0 | 3.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 320.0 | 3.94× faster |
| 3D vector addition | existing row, tuple as left operand | 444.1 | 112.7 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.7 | 112.2 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.1 | 420.0 | 4.02× faster |
| expand dims | 3 elements | 1,170.0 | 290.0 | 4.03× faster |
| Arguments: var correction | 512 × 3, float64 | 14,245.1 | 3,530.0 | 4.04× faster |
| integer true divide | 3 elements, int64 | 557.1 | 137.7 | 4.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,245.1 | 3,520.0 | 4.05× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.1 | 1,730.0 | 4.05× faster |
| expand dims | 1,024 elements | 1,165.0 | 287.5 | 4.05× faster |
| Array method: all | 3 elements | 615.8 | 151.2 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.4 | 107.3 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,100.0 | 4.09× faster |
| broadcast to | 3 elements | 1,596.0 | 390.0 | 4.09× faster |
| integer operator.true divide | 3 elements, int64 | 550.0 | 134.2 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,810.2 | 6,990.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| Output reuse: var | 512 × 3, float64 | 14,370.1 | 3,480.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| broadcast to | 1,024 elements | 1,599.0 | 385.5 | 4.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,945.0 | 950.0 | 4.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 950.0 | 4.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| full like | 3 elements | 600.0 | 143.5 | 4.18× faster |
| clip | 1,024 elements | 1,618.1 | 386.3 | 4.19× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.1 | 580.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 200.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,320.2 | 6,970.0 | 4.21× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,960.0 | 940.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| matmul | 1,024 elements | 935.4 | 221.9 | 4.22× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,650.0 | 3,000.0 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 670.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.1 | 2,005.0 | 4.23× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,030.0 | 4.23× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 1,010.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,370.1 | 3,370.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| full | 3 elements | 480.5 | 112.0 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 22,557.2 | 5,252.9 | 4.29× faster |
| meshgrid | two 3-element vectors | 7,150.0 | 1,664.0 | 4.30× faster |
| array split | 1,024 elements | 4,420.0 | 1,021.5 | 4.33× faster |
| unique: return index | 512 elements | 9,010.0 | 2,080.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| bincount | 1,024 elements | 1,248.0 | 288.0 | 4.33× faster |
| linspace: endpoint=False | 512 samples | 2,950.1 | 680.0 | 4.34× faster |
| cumsum | 1,024 elements | 4,694.0 | 1,079.0 | 4.35× faster |
| zeros like: dtype=bool | 512 elements | 870.1 | 200.0 | 4.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,197.2 | 5,312.6 | 4.37× faster |
| operator.matmul | 3 elements | 431.0 | 98.5 | 4.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 435.0 | 4.39× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,070.0 | 4.39× faster |
| round | 1,024 elements | 823.6 | 187.5 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 835.0 | 190.0 | 4.39× faster |
| around | 1,024 elements | 905.5 | 206.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.0 | 445.0 | 4.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,335.1 | 530.0 | 4.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,650.0 | 600.0 | 4.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 600.0 | 4.42× faster |
| array split | 3 elements | 3,843.0 | 866.0 | 4.44× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,245.0 | 280.0 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 850.0 | 4.47× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 190.0 | 4.47× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,995.3 | 6,030.1 | 4.48× faster |
| split | 1,024 elements | 4,904.5 | 1,095.0 | 4.48× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,060.0 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 330.0 | 4.48× faster |
| repeat | 3 elements | 636.5 | 140.5 | 4.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 405.0 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,570.2 | 6,270.1 | 4.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| distance | 1,024 elements | 1,742.6 | 379.3 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D vector cross product | pre-existing rows | 346.8 | 74.6 | 4.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,165.0 | 1,110.0 | 4.65× faster |
| interp.unordered | 3 elements | 552.5 | 118.5 | 4.66× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.5 | 2,500.0 | 4.68× faster |
| interp | 1,024 elements | 3,283.5 | 701.0 | 4.68× faster |
| vecdot | 1,024 elements | 850.5 | 181.5 | 4.69× faster |
| split | 3 elements | 4,421.5 | 942.0 | 4.69× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,000.0 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,615.0 | 550.0 | 4.75× faster |
| rad2deg | 1,024 elements | 1,185.6 | 249.3 | 4.76× faster |
| degrees | 1,024 elements | 1,244.6 | 261.6 | 4.76× faster |
| 3D vector dot product | pre-existing rows | 350.7 | 73.6 | 4.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 350.0 | 4.80× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,730.0 | 360.0 | 4.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,665.0 | 970.0 | 4.81× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 12,050.0 | 2,500.0 | 4.82× faster |
| interp | 3 elements | 576.5 | 119.5 | 4.82× faster |
| Output reuse: take | 512 × 3, float64 | 2,030.0 | 420.0 | 4.83× faster |
| dot | 3 elements | 353.1 | 72.9 | 4.84× faster |
| operator.matmul | 1,024 elements | 867.5 | 179.0 | 4.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 470.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| argwhere | 1,024 elements | 3,800.8 | 778.9 | 4.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 480.0 | 4.90× faster |
| array | 1,024 elements | 18,443.3 | 3,758.5 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| prod | 1,024 elements | 2,189.5 | 443.0 | 4.94× faster |
| linalg.det | 32 × 32 | 6,364.4 | 1,284.2 | 4.96× faster |
| amin | 1,024 elements | 1,015.1 | 204.7 | 4.96× faster |
| 2D vector dot product | pre-existing rows | 361.6 | 72.8 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 205.0 | 4.98× faster |
| Array method: mean | 1,024 elements | 1,593.5 | 320.0 | 4.98× faster |
| inner | 3 elements | 461.0 | 92.5 | 4.98× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 210.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 590.0 | 5.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,695.1 | 935.0 | 5.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,715.0 | 340.0 | 5.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,550.0 | 900.0 | 5.06× faster |
| inner | 1,024 elements | 901.5 | 177.5 | 5.08× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 630.0 | 5.16× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 340.0 | 5.18× faster |
| dot | 1,024 elements | 818.4 | 157.9 | 5.18× faster |
| determinant | 32 × 32 | 6,682.9 | 1,288.4 | 5.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 360.0 | 5.25× faster |
| amax | 1,024 elements | 1,074.4 | 204.6 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,990.1 | 1,710.0 | 5.26× faster |
| Array method: mean | 3 elements | 1,397.0 | 265.5 | 5.26× faster |
| squared length | 1,024 elements | 814.7 | 154.8 | 5.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| std | 1,024 elements | 5,948.0 | 1,129.5 | 5.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,010.1 | 1,330.0 | 5.27× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,665.1 | 500.0 | 5.33× faster |
| hstack | 3 elements | 943.9 | 176.1 | 5.36× faster |
| diagflat | 32 elements | 2,496.5 | 464.0 | 5.38× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 245.0 | 5.39× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,600.0 | 480.0 | 5.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 230.0 | 5.48× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,245.0 | 1,320.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| 3D vector squared length | pre-existing rows | 385.1 | 69.7 | 5.53× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,930.1 | 3,035.1 | 5.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 6,700.5 | 1,200.0 | 5.58× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 180.0 | 5.61× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 190.0 | 5.63× faster |
| Arguments: unique options | 512 elements | 16,445.1 | 2,910.0 | 5.65× faster |
| Output reuse: amin | 512 × 3, float64 | 8,470.1 | 1,495.1 | 5.67× faster |
| argmin | 1,024 elements | 1,055.5 | 185.5 | 5.69× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| Array protocol: contains | 1,024 int64 elements | 1,175.8 | 206.3 | 5.70× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| 2D vector squared length | pre-existing rows | 394.9 | 68.7 | 5.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,825.0 | 490.0 | 5.77× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| squared length | 3 elements | 399.3 | 68.9 | 5.80× faster |
| Output reuse: amin | 8 × 3, float64 | 1,395.0 | 240.0 | 5.81× faster |
| ravel multi index | 1,024 elements | 3,761.0 | 645.5 | 5.83× faster |
| isclose | 1,024 elements | 10,330.6 | 1,767.5 | 5.84× faster |
| ones | 3 elements | 539.6 | 92.3 | 5.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,275.1 | 1,750.0 | 5.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,100.0 | 1,710.0 | 5.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.1 | 1,700.1 | 5.94× faster |
| ptp | 1,024 elements | 2,343.5 | 393.5 | 5.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,725.0 | 455.0 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 800.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 480.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 320.0 | 6.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| zeros like | 1,024 elements | 963.5 | 159.2 | 6.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 440.0 | 6.11× faster |
| Output reuse: all | 8 × 3, float64 | 1,295.0 | 210.0 | 6.17× faster |
| unique: return index | 8 elements | 2,970.0 | 480.0 | 6.19× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,095.1 | 2,250.0 | 6.26× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,705.1 | 270.0 | 6.32× faster |
| argmax | 3 elements | 766.0 | 121.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 1,100.0 | 6.41× faster |
| argmin | 3 elements | 780.5 | 121.0 | 6.45× faster |
| argsort | 3 elements, non-monotonic | 877.0 | 135.5 | 6.47× faster |
| outer | 3 elements | 1,146.0 | 177.0 | 6.47× faster |
| ones like | 3 elements | 766.5 | 118.0 | 6.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| random.uniform | 3 elements | 1,133.0 | 173.0 | 6.55× faster |
| around | 3 elements | 774.0 | 118.0 | 6.56× faster |
| linspace: dtype=int64 | 8 samples | 3,415.1 | 520.0 | 6.57× faster |
| linspace | 1,024 elements | 3,122.2 | 474.3 | 6.58× faster |
| diagflat | 3 elements | 2,289.5 | 347.0 | 6.60× faster |
| linspace: dtype=float64 | 8 samples | 2,990.1 | 450.0 | 6.64× faster |
| isneginf | 3 elements | 861.5 | 129.5 | 6.65× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,180.2 | 4,225.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| tile | 1,024 elements | 2,235.0 | 328.5 | 6.80× faster |
| sum | 1,024 elements | 1,171.7 | 172.2 | 6.80× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,595.2 | 4,035.0 | 6.84× faster |
| searchsorted | 3 elements | 657.0 | 96.0 | 6.84× faster |
| linspace: dtype=bool | 8 samples | 3,220.0 | 470.0 | 6.85× faster |
| Arguments: interp period | 8 elements | 5,785.0 | 840.0 | 6.89× faster |
| round | 3 elements | 660.6 | 95.8 | 6.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,285.0 | 185.0 | 6.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,650.0 | 1,100.0 | 6.95× faster |
| allclose | 1,024 elements | 11,506.6 | 1,644.5 | 7.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,800.0 | 7.00× faster |
| linspace: retstep=True | 8 samples | 2,745.0 | 390.0 | 7.04× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,685.3 | 4,060.1 | 7.07× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,275.0 | 180.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| ptp | 3 elements | 1,390.0 | 195.5 | 7.11× faster |
| linspace: endpoint=False | 8 samples | 2,565.1 | 360.0 | 7.13× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,895.1 | 1,800.0 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,000.0 | 1,800.0 | 7.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 450.0 | 7.29× faster |
| zeros like | 3 elements | 686.3 | 93.7 | 7.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,545.2 | 3,470.0 | 7.36× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,585.3 | 3,440.0 | 7.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 900.0 | 7.44× faster |
| cumsum | 3 elements | 1,077.5 | 143.5 | 7.51× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,775.0 | 235.0 | 7.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.5 | 900.0 | 7.56× faster |
| any | 3 elements | 1,226.0 | 162.0 | 7.57× faster |
| prod | 3 elements | 943.0 | 124.0 | 7.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,515.3 | 3,735.1 | 7.63× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,375.0 | 180.0 | 7.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,810.2 | 3,620.0 | 7.68× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,080.0 | 140.0 | 7.71× faster |
| 2D vector squared distance | pre-existing rows | 599.3 | 76.9 | 7.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,440.2 | 3,470.0 | 7.91× faster |
| amax | 3 elements | 904.1 | 113.8 | 7.94× faster |
| 3D vector squared distance | pre-existing rows | 604.3 | 75.7 | 7.98× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 225.0 | 8.04× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,950.5 | 1,600.0 | 8.09× faster |
| nansum | 1,024 elements, finite/NaN | 4,848.5 | 596.0 | 8.14× faster |
| cumprod | 3 elements | 1,001.7 | 122.4 | 8.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| indices | 2 × 2 | 1,729.0 | 209.5 | 8.25× faster |
| interp.unordered | 1,024 elements | 42,451.3 | 5,135.5 | 8.27× faster |
| sum | 3 elements | 940.3 | 112.7 | 8.34× faster |
| squared distance | 3 elements | 639.2 | 76.5 | 8.36× faster |
| isposinf | 3 elements | 1,070.0 | 128.0 | 8.36× faster |
| mean | 1,024 elements | 1,880.5 | 224.5 | 8.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.5 | 850.0 | 8.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,875.1 | 220.0 | 8.52× faster |
| any | 1,024 elements | 1,384.0 | 162.0 | 8.54× faster |
| amin | 3 elements | 909.6 | 106.4 | 8.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 850.0 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| interp.periodic | 3 elements | 5,591.5 | 647.0 | 8.64× faster |
| cross | 1,024 × 3 | 17,509.7 | 1,946.2 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 260.0 | 9.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| roll | 1,024 elements | 4,862.0 | 529.5 | 9.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 180.0 | 9.28× faster |
| clip | 3 elements | 1,358.9 | 146.1 | 9.30× faster |
| fabs | 1,024 elements | 2,243.5 | 240.0 | 9.35× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,550.0 | 700.0 | 9.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 520.0 | 9.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| 3D vector length (norm) | pre-existing rows | 756.1 | 78.9 | 9.58× faster |
| linalg.norm | 3 elements | 795.5 | 82.4 | 9.65× faster |
| 2D vector length (norm) | pre-existing rows | 764.1 | 78.9 | 9.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,825.0 | 890.0 | 9.92× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.5 | 650.0 | 10.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,510.0 | 250.0 | 10.04× faster |
| distance | 3 elements | 1,096.1 | 109.0 | 10.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,542.1 | 1,909.5 | 10.23× faster |
| nansum | 3 elements, finite/NaN | 2,598.0 | 252.5 | 10.29× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,250.0 | 700.0 | 10.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| all | 3 elements | 1,181.7 | 112.5 | 10.50× faster |
| 3D vector distance | pre-existing rows | 1,096.9 | 103.4 | 10.61× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 650.0 | 10.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D vector distance | pre-existing rows | 1,108.8 | 103.4 | 10.72× faster |
| mean | 3 elements | 1,702.5 | 155.0 | 10.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,995.0 | 180.0 | 11.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,743.6 | 1,670.5 | 11.22× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 270.0 | 11.37× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,755.0 | 240.0 | 11.48× faster |
| linalg.det | 3 × 3 | 1,501.0 | 130.3 | 11.52× faster |
| determinant | 3 × 3 | 1,603.2 | 137.8 | 11.63× faster |
| Output reuse: all | 512 × 3, float64 | 5,825.0 | 500.0 | 11.65× faster |
| Output reuse: std | 8 × 3, float64 | 5,485.1 | 465.0 | 11.80× faster |
| linspace | 3 elements | 2,548.5 | 211.9 | 12.03× faster |
| random.randint | 3 elements | 2,762.5 | 224.0 | 12.33× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 420.0 | 12.45× faster |
| unique: return counts | 8 elements | 5,335.1 | 420.0 | 12.70× faster |
| normalize | 3 elements | 1,160.6 | 90.8 | 12.78× faster |
| argwhere | 3 elements | 1,524.4 | 117.9 | 12.93× faster |
| 3D vector normalization | pre-existing rows | 1,241.1 | 95.9 | 12.94× faster |
| Arguments: unique equal nan | 8 elements | 4,960.0 | 380.0 | 13.05× faster |
| 2D vector normalization | pre-existing rows | 1,195.5 | 91.3 | 13.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,245.1 | 610.0 | 13.52× faster |
| roll | 3 elements | 4,528.5 | 331.5 | 13.66× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,005.2 | 2,120.0 | 13.68× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,595.3 | 2,160.0 | 13.70× faster |
| tile | 3 elements | 1,999.5 | 142.5 | 14.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,410.2 | 2,160.0 | 14.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,550.2 | 1,955.0 | 14.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,620.2 | 1,950.0 | 14.16× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,160.0 | 630.0 | 14.54× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 370.0 | 14.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,800.2 | 1,910.0 | 14.56× faster |
| Arguments: unique options | 8 elements | 8,590.0 | 590.0 | 14.56× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,250.2 | 2,140.0 | 14.60× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,040.3 | 1,910.0 | 14.68× faster |
| Arguments: var correction | 8 × 3, float64 | 5,300.0 | 350.0 | 15.14× faster |
| nanmax | 3 elements, finite/NaN | 1,669.0 | 109.5 | 15.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,665.1 | 370.0 | 15.31× faster |
| Array protocol: contains | 3 int64 elements | 1,012.2 | 65.1 | 15.55× faster |
| Arguments: std correction | 8 × 3, float64 | 5,580.0 | 350.0 | 15.94× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,555.1 | 340.0 | 16.34× faster |
| nanmin | 3 elements, finite/NaN | 1,738.0 | 106.0 | 16.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,295.0 | 310.0 | 17.08× faster |
| unique | 1,024 elements | 8,254.1 | 476.5 | 17.32× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,590.2 | 1,430.0 | 17.90× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,510.2 | 1,450.1 | 18.28× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,180.2 | 1,490.0 | 18.91× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,175.1 | 810.0 | 19.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 29,025.3 | 1,400.0 | 20.73× faster |
| unique | 3 elements | 4,700.0 | 225.0 | 20.89× faster |
| std | 3 elements | 5,176.5 | 222.5 | 23.27× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,565.2 | 680.0 | 28.77× faster |
| unique: axis=0, return index | 8 × 2 | 15,925.1 | 520.0 | 30.63× faster |
| unique: axis=0, return counts | 512 × 2 | 133,991.1 | 4,310.1 | 31.09× faster |
| isclose | 3 elements | 8,437.0 | 271.0 | 31.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,860.2 | 690.0 | 31.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,251.2 | 4,840.0 | 31.87× faster |
| unique: axis=0, return counts | 8 × 2 | 17,965.1 | 530.0 | 33.90× faster |
| unique: axis=0, return index | 512 × 2 | 145,111.2 | 3,890.1 | 37.30× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 195,546.2 | 5,080.0 | 38.49× faster |
| allclose | 3 elements | 9,713.1 | 150.0 | 64.75× faster |
| cross | 3 elements | 11,876.2 | 100.2 | 118.52× faster |
| 3D vector cross product | pre-existing rows | 11,525.1 | 94.6 | 121.83× faster |
| Array protocol: repr | 3 int64 elements | 13,639.1 | 111.8 | 122.00× faster |
| coplanar | 4 points | 13,588.1 | 51.0 | 266.43× faster |
| coplanar | 1,024 points | 692,343.7 | 980.0 | 706.47× faster |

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
