# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.03× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.5 | 71.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.5 | 70.5 | 1.03× slower |
| nvarray **NumPy wins** | 1,024 elements | 201.8 | 206.8 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 69.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 68.5 | 69.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 59.2 | 59.5 | 1.01× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 1,024 elements | 16,509.1 | 16,387.6 | 1.01× faster |
| Array method: tolist | 3 elements | 128.8 | 126.9 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,491.6 | 83,228.6 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 58.7 | 56.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 210.5 | 203.1 | 1.04× faster |
| Array method: tobytes | 3 elements | 96.9 | 91.4 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,728.5 | 67,487.0 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,228.5 | 63,596.4 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,405.8 | 1,246.1 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 286.1 | 253.4 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,365.9 | 50,384.9 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.5 | 194.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,222.1 | 1,071.7 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 181.5 | 158.5 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 175.4 | 150.7 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.0 | 123.5 | 1.19× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 410.0 | 1.20× faster |
| Array method: ravel | 1,024 elements | 111.5 | 92.8 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 650.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| zeros | 1,024 elements | 217.5 | 176.2 | 1.23× faster |
| Array method: transpose | 3 elements | 201.0 | 158.5 | 1.27× faster |
| minimum | 1,024 elements | 441.8 | 348.1 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: reshape | 3 elements | 166.2 | 129.0 | 1.29× faster |
| nvarray | 3 elements | 129.2 | 99.3 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| divide | 1,024 elements | 478.9 | 364.0 | 1.32× faster |
| empty | 1,024 elements | 148.5 | 112.8 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: ravel | 3 elements | 117.6 | 87.3 | 1.35× faster |
| maximum | 1,024 elements | 438.7 | 325.3 | 1.35× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,350.0 | 1,000.0 | 1.35× faster |
| true divide | 1,024 elements | 463.0 | 341.8 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,550.0 | 1.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| square | 1,024 elements | 396.0 | 290.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 500.1 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,085.1 | 9,440.1 | 1.39× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 565.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,120.1 | 9,375.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| atleast 1d | 3 elements | 207.5 | 147.5 | 1.41× faster |
| flip | 1,024 elements | 348.0 | 246.5 | 1.41× faster |
| atleast 1d | 1,024 elements | 207.0 | 146.5 | 1.41× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,432.2 | 1,013.1 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,335.1 | 9,420.1 | 1.42× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 550.0 | 1.42× faster |
| zeros | 3 elements | 130.1 | 91.5 | 1.42× faster |
| add | 1,024 elements | 436.2 | 306.6 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.1 | 5,240.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,600.5 | 1.42× faster |
| logical xor | 1,024 elements | 852.3 | 597.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| flip | 3 elements | 352.0 | 246.0 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 620.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 6,650.5 | 1.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.1 | 550.0 | 1.44× faster |
| count nonzero | 1,024 elements | 519.5 | 361.5 | 1.44× faster |
| empty | 3 elements | 125.2 | 87.1 | 1.44× faster |
| multiply | 1,024 elements | 434.8 | 301.9 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,994.1 | 2,076.7 | 1.44× faster |
| bincount | 3 elements | 244.0 | 169.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 270.0 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| isinf | 1,024 elements | 361.5 | 249.5 | 1.45× faster |
| sqrt | 1,024 elements | 575.6 | 396.7 | 1.45× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,520.0 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 470.0 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,225.2 | 831.9 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| equal | 1,024 elements | 399.9 | 270.8 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,650.0 | 2,470.0 | 1.48× faster |
| isnan | 1,024 elements | 369.0 | 249.5 | 1.48× faster |
| deg2rad | 3 elements | 211.8 | 142.9 | 1.48× faster |
| remainder | 3 elements | 249.8 | 167.9 | 1.49× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 645.0 | 1.49× faster |
| var | 3 elements | 4,861.0 | 3,263.5 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,984.3 | 1,330.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| var | 1,024 elements | 5,571.0 | 3,701.0 | 1.51× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,320.0 | 1.51× faster |
| operator.divmod | 1,024 elements | 1,947.3 | 1,288.1 | 1.51× faster |
| where(condition): 1d | 8 elements | 310.0 | 205.0 | 1.51× faster |
| float64 | scalar 3 | 123.5 | 81.5 | 1.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,700.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| float64 | scalar 1,024 | 124.0 | 81.5 | 1.52× faster |
| integer less | 1,024 elements, int64 | 396.0 | 260.0 | 1.52× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.5 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.5 | 2,100.0 | 1.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 415.3 | 271.3 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 394.3 | 257.4 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 4,660.0 | 1.53× faster |
| random.rand | 1,024 elements | 3,888.0 | 2,532.0 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Array method: flatten | 1,024 elements | 325.1 | 211.6 | 1.54× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| power | 3 elements | 258.5 | 168.2 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 397.7 | 258.1 | 1.54× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 610.0 | 1.54× faster |
| multiply | 3 elements | 244.2 | 158.4 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 397.5 | 257.7 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,800.0 | 3,755.1 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| add | 3 elements | 243.6 | 156.5 | 1.56× faster |
| indices | 32 × 32 | 2,355.0 | 1,512.5 | 1.56× faster |
| integer floor divide | 1,024 elements, int64 | 1,281.3 | 822.4 | 1.56× faster |
| iterable | 3 elements | 113.0 | 72.5 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 475.8 | 304.8 | 1.56× faster |
| less | 1,024 elements | 423.9 | 271.3 | 1.56× faster |
| iterable | 1,024 elements | 111.0 | 71.0 | 1.56× faster |
| fmax | 1,024 elements | 458.5 | 292.5 | 1.57× faster |
| integer operator.less | 1,024 elements, int64 | 419.5 | 267.4 | 1.57× faster |
| array | 3 elements | 228.4 | 145.5 | 1.57× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 860.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| mod | 3 elements | 262.8 | 167.2 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,160.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 315.0 | 200.0 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 830.0 | 1.58× faster |
| Array method: copy | 1,024 elements | 322.0 | 204.0 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| Array method: copy | 3 elements | 170.1 | 107.6 | 1.58× faster |
| pow | 3 elements | 273.1 | 172.6 | 1.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Array method: astype | 1,024 elements | 465.9 | 294.2 | 1.58× faster |
| less equal | 1,024 elements | 407.8 | 257.5 | 1.58× faster |
| rad2deg | 3 elements | 214.6 | 135.4 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,000.0 | 1.59× faster |
| arctan | 1,024 elements | 3,433.0 | 2,160.5 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| greater | 1,024 elements | 410.3 | 257.5 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 191.5 | 120.0 | 1.60× faster |
| integer not equal | 1,024 elements, int64 | 432.7 | 270.9 | 1.60× faster |
| radians | 3 elements | 229.2 | 143.4 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| frombuffer.writable | 3 elements | 190.5 | 119.0 | 1.60× faster |
| pow | 1,024 elements | 6,862.4 | 4,280.4 | 1.60× faster |
| degrees | 3 elements | 216.7 | 135.1 | 1.60× faster |
| random.seed | seed value | 1,613.5 | 1,004.0 | 1.61× faster |
| power | 1,024 elements | 7,156.1 | 4,450.3 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 419.9 | 260.6 | 1.61× faster |
| Array method: flatten | 3 elements | 173.8 | 107.8 | 1.61× faster |
| take | 1,024 elements | 1,358.5 | 842.5 | 1.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 310.0 | 1.61× faster |
| floor divide | 3 elements | 249.4 | 154.6 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.5 | 2,200.0 | 1.61× faster |
| Array method: all | 1,024 elements | 819.3 | 507.4 | 1.61× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 650.0 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 418.9 | 259.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| fmin | 1,024 elements | 453.5 | 279.5 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 488.6 | 300.7 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 422.7 | 259.4 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 421.3 | 258.4 | 1.63× faster |
| isfinite | 1,024 elements | 347.5 | 212.5 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,140.0 | 3,750.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| around.decimals | 1,024 elements | 2,170.5 | 1,323.0 | 1.64× faster |
| trunc | 3 elements | 236.5 | 144.0 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| round.decimals | 1,024 elements | 2,166.0 | 1,316.5 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 488.4 | 296.3 | 1.65× faster |
| greater equal | 1,024 elements | 423.5 | 256.6 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 290.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| fabs | 3 elements | 230.5 | 138.5 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 7,000.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,930.0 | 4,140.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 2,000.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,737.3 | 1,632.7 | 1.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,460.1 | 9,220.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 619.7 | 368.5 | 1.68× faster |
| Output reuse: vecdot | 8 × 3, float64 | 555.0 | 330.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| bitwise and | 1,024 elements | 511.3 | 303.5 | 1.68× faster |
| arcsinh | 1,024 elements | 7,269.6 | 4,306.5 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.5 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| subtract | 3 elements | 253.9 | 150.0 | 1.69× faster |
| arcsin | 1,024 elements | 4,315.0 | 2,549.0 | 1.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.0 | 156.5 | 1.69× faster |
| fmin.different | 1,024 elements | 418.5 | 247.0 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,900.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 330.0 | 1.70× faster |
| signbit | 1,024 elements | 342.0 | 201.5 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.0 | 5,800.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| floor divide | 1,024 elements | 5,079.4 | 2,986.9 | 1.70× faster |
| not equal | 1,024 elements | 465.5 | 273.5 | 1.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.9 | 156.8 | 1.70× faster |
| operator.xor | 1,024 elements | 505.7 | 296.7 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 225.3 | 131.9 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,711.7 | 2,756.5 | 1.71× faster |
| bitwise or | 1,024 elements | 495.3 | 289.3 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 3D vector addition | pre-existing rows | 268.8 | 156.4 | 1.72× faster |
| arctan2 | 1,024 elements | 8,401.7 | 4,887.8 | 1.72× faster |
| 3D vector subtraction | pre-existing rows | 265.8 | 154.6 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 635.8 | 369.2 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 427.2 | 247.7 | 1.72× faster |
| copysign | 3 elements | 273.5 | 158.5 | 1.73× faster |
| trunc | 1,024 elements | 386.0 | 223.5 | 1.73× faster |
| fmax | 3 elements | 270.0 | 156.0 | 1.73× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| logical and | 1,024 elements | 747.1 | 428.1 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.1 | 3,550.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.1 | 259.5 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,120.0 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 427.8 | 243.1 | 1.76× faster |
| logical or | 1,024 elements | 744.5 | 421.4 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.1 | 5,950.1 | 1.77× faster |
| fmin | 3 elements | 270.0 | 152.5 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,280.1 | 1.77× faster |
| rint | 1,024 elements | 376.5 | 212.5 | 1.77× faster |
| concatenate | 1,024 elements | 696.5 | 393.0 | 1.77× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| divide | 3 elements | 236.7 | 133.4 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 900.0 | 1.78× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 264.9 | 148.8 | 1.78× faster |
| bitwise xor | 1,024 elements | 518.3 | 290.7 | 1.78× faster |
| ndim | 1,024 elements | 161.0 | 90.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 335.0 | 1.79× faster |
| ndim | 3 elements | 160.5 | 89.5 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 2D vector addition | pre-existing rows | 271.1 | 150.6 | 1.80× faster |
| integer add | 1,024 elements, int64 | 490.9 | 272.6 | 1.80× faster |
| atleast 2d | 3 elements | 380.0 | 211.0 | 1.80× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| integer add | 3 elements, int64 | 242.4 | 133.8 | 1.81× faster |
| Array method: astype | 3 elements | 221.6 | 122.3 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| atleast 2d | 1,024 elements | 378.0 | 208.5 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 527.2 | 289.4 | 1.82× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,020.0 | 1.82× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,250.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| arcsinh | 3 elements | 268.5 | 146.0 | 1.84× faster |
| log10 | 3 elements | 252.0 | 137.0 | 1.84× faster |
| sinh | 3 elements | 249.5 | 135.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| rint | 3 elements | 234.0 | 127.0 | 1.84× faster |
| integer power | 1,024 elements, int64 | 1,485.1 | 805.7 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| true divide | 3 elements | 248.6 | 134.7 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.5 | 1,300.0 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 980.0 | 1.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,600.0 | 865.0 | 1.85× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| subtract | 1,024 elements | 430.0 | 232.4 | 1.85× faster |
| arctan2 | 3 elements | 257.5 | 139.1 | 1.85× faster |
| logical not | 1,024 elements | 670.8 | 362.3 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| log1p | 1,024 elements | 4,964.5 | 2,680.5 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| operator.divmod | 3 elements | 572.3 | 308.6 | 1.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.5 | 6,200.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 534.8 | 288.3 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,150.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Array method: max | 1,024 elements | 444.2 | 238.1 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,910.1 | 4,230.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| empty like | 3 elements | 211.5 | 113.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,195.0 | 3,840.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 5,200.0 | 1.88× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 400.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.5 | 2,000.0 | 1.88× faster |
| frombuffer | 1,024 elements | 221.5 | 118.0 | 1.88× faster |
| integer subtract | 3 elements, int64 | 241.4 | 128.5 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,196.8 | 636.9 | 1.88× faster |
| diagonal | 1 × 3 | 528.5 | 281.0 | 1.88× faster |
| frombuffer | 3 elements | 221.0 | 117.5 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| diagonal | 32 × 32 | 531.5 | 282.0 | 1.88× faster |
| copy | 1,024 elements | 459.5 | 243.5 | 1.89× faster |
| integer multiply | 3 elements, int64 | 243.1 | 128.8 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| logical xor | 3 elements | 244.9 | 129.5 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,880.0 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,274.8 | 672.7 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 835.0 | 440.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 361.8 | 190.4 | 1.90× faster |
| concatenate | 3 elements | 394.5 | 207.5 | 1.90× faster |
| log1p | 3 elements | 243.5 | 128.0 | 1.90× faster |
| Output reuse: exp | 512 × 3, float64 | 4,615.1 | 2,425.0 | 1.90× faster |
| Array method: min | 1,024 elements | 471.1 | 247.4 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| absolute | 1,024 elements | 418.4 | 219.4 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,700.0 | 1.91× faster |
| log | 3 elements | 251.0 | 131.0 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| arctan | 3 elements | 239.0 | 124.5 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.1 | 500.0 | 1.92× faster |
| arcsin | 3 elements | 261.5 | 136.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,232.1 | 640.2 | 1.92× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.5 | 197.5 | 1.93× faster |
| signbit | 3 elements | 237.5 | 123.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 310.1 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,550.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| square | 3 elements | 232.5 | 120.0 | 1.94× faster |
| isnan | 3 elements | 240.0 | 123.5 | 1.94× faster |
| integer power | 3 elements, int64 | 240.1 | 123.4 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.1 | 1.95× faster |
| expm1 | 3 elements | 255.0 | 131.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 5,700.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 210.0 | 1.95× faster |
| exp | 3 elements | 249.0 | 127.5 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 435.0 | 1.95× faster |
| bitwise xor | 3 elements | 244.1 | 124.8 | 1.96× faster |
| random.uniform | 1,024 elements | 4,866.5 | 2,486.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,200.0 | 1.96× faster |
| log2 | 3 elements | 238.0 | 121.5 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 238.9 | 121.9 | 1.96× faster |
| column stack | 1,024 elements | 1,654.0 | 843.5 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 5,500.0 | 1.96× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,600.5 | 5,900.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| isfinite | 3 elements | 241.5 | 122.5 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 505.2 | 256.2 | 1.97× faster |
| minimum | 3 elements | 245.2 | 124.3 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 118.0 | 1.98× faster |
| isinf | 3 elements | 244.5 | 123.5 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,700.5 | 5,400.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.5 | 5,600.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,750.5 | 5,400.0 | 1.99× faster |
| exp | 1,024 elements | 3,330.5 | 1,667.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 570.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 290.0 | 2.00× faster |
| fmin.different | 3 elements | 240.0 | 120.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.5 | 1,400.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.1 | 150.0 | 2.00× faster |
| right shift | 3 elements | 245.4 | 122.3 | 2.01× faster |
| hypot | 3 elements | 244.5 | 121.2 | 2.02× faster |
| negative | 1,024 elements | 383.1 | 189.7 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,515.0 | 750.0 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,566.4 | 775.4 | 2.02× faster |
| integer pow | 3 elements, int64 | 252.8 | 125.1 | 2.02× faster |
| logical or | 3 elements | 258.0 | 127.4 | 2.03× faster |
| empty like | 1,024 elements | 236.0 | 116.5 | 2.03× faster |
| maximum | 3 elements | 244.9 | 120.6 | 2.03× faster |
| left shift | 3 elements | 244.1 | 119.9 | 2.04× faster |
| integer mod | 3 elements, int64 | 246.9 | 121.0 | 2.04× faster |
| 2D vector component-wise division | pre-existing rows | 258.6 | 126.7 | 2.04× faster |
| sign | 1,024 elements | 697.2 | 341.5 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 4,764.9 | 2,328.2 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,584.7 | 772.9 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,390.0 | 1,160.0 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| bitwise and | 3 elements | 243.5 | 118.0 | 2.06× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| copy | 3 elements | 310.0 | 150.0 | 2.07× faster |
| floor | 1,024 elements | 368.7 | 178.3 | 2.07× faster |
| bitwise or | 3 elements | 254.2 | 122.6 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 260.1 | 125.4 | 2.07× faster |
| sin | 3 elements | 219.1 | 105.5 | 2.08× faster |
| integer operator.add | 3 elements, int64 | 278.5 | 134.1 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,750.0 | 3,250.0 | 2.08× faster |
| tan | 3 elements | 218.3 | 105.1 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,950.0 | 1,900.0 | 2.08× faster |
| ceil | 1,024 elements | 370.1 | 177.8 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 431.2 | 206.7 | 2.09× faster |
| cos | 3 elements | 219.0 | 104.9 | 2.09× faster |
| tan | 1,024 elements | 4,376.2 | 2,094.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| abs | 1,024 elements | 414.3 | 198.1 | 2.09× faster |
| logical not | 3 elements | 218.0 | 104.1 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| integer operator.multiply | 3 elements, int64 | 266.1 | 126.5 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.1 | 4,810.0 | 2.10× faster |
| integer equal | 3 elements, int64 | 244.2 | 116.0 | 2.11× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer operator.subtract | 3 elements, int64 | 264.8 | 125.7 | 2.11× faster |
| arccos | 3 elements | 240.0 | 113.9 | 2.11× faster |
| expm1 | 1,024 elements | 4,059.0 | 1,922.0 | 2.11× faster |
| logical and | 3 elements | 258.3 | 122.3 | 2.11× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,900.0 | 6,100.0 | 2.11× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| size | 3 elements | 198.5 | 93.5 | 2.12× faster |
| size | 1,024 elements | 198.5 | 93.5 | 2.12× faster |
| integer not equal | 3 elements, int64 | 244.4 | 115.1 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,900.0 | 10,300.0 | 2.13× faster |
| integer less equal | 3 elements, int64 | 245.0 | 115.0 | 2.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,800.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,600.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 350.0 | 2.14× faster |
| operator.floordiv | 3 elements | 264.3 | 123.3 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,850.5 | 2.14× faster |
| integer greater equal | 3 elements, int64 | 245.3 | 114.1 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| invert | 3 elements | 212.7 | 98.9 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| equal | 3 elements | 246.9 | 114.6 | 2.15× faster |
| right shift | 1,024 elements | 566.4 | 262.6 | 2.16× faster |
| left shift | 1,024 elements | 510.7 | 236.5 | 2.16× faster |
| not equal | 3 elements | 260.2 | 120.4 | 2.16× faster |
| less | 3 elements | 248.1 | 114.8 | 2.16× faster |
| isscalar | 1,024 elements | 529.5 | 245.0 | 2.16× faster |
| bitwise invert | 3 elements | 222.8 | 102.9 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 213.8 | 98.6 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 272.3 | 125.5 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,050.0 | 5,550.5 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,690.0 | 2.17× faster |
| isscalar | 3 elements | 531.5 | 244.5 | 2.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,850.1 | 1,310.0 | 2.18× faster |
| integer absolute | 3 elements, int64 | 216.3 | 99.3 | 2.18× faster |
| integer remainder | 3 elements, int64 | 252.6 | 115.9 | 2.18× faster |
| sign | 3 elements | 219.7 | 100.8 | 2.18× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,900.5 | 5,000.0 | 2.18× faster |
| greater equal | 3 elements | 250.4 | 114.8 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.1 | 2,520.1 | 2.19× faster |
| positive | 3 elements | 216.3 | 98.9 | 2.19× faster |
| bitwise not | 3 elements | 222.9 | 101.8 | 2.19× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,075.1 | 490.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| greater | 3 elements | 248.0 | 112.7 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,450.0 | 2.20× faster |
| interp.periodic | 1,024 elements | 24,574.7 | 11,149.6 | 2.20× faster |
| integer operator.less | 3 elements, int64 | 263.9 | 119.7 | 2.20× faster |
| integer negative | 3 elements, int64 | 214.2 | 97.1 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,300.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,300.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| operator.right shift | 1,024 elements | 573.2 | 259.3 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| integer less | 3 elements, int64 | 255.2 | 115.2 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 695.0 | 2.22× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,500.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| vstack | 1,024 elements | 1,597.0 | 718.0 | 2.22× faster |
| less equal | 3 elements | 262.7 | 118.0 | 2.23× faster |
| operator.right shift | 3 elements | 284.3 | 127.7 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,050.5 | 6,300.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 438.6 | 196.4 | 2.23× faster |
| integer minimum | 3 elements, int64 | 253.7 | 113.5 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| operator.left shift | 1,024 elements | 530.5 | 236.1 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| integer maximum | 3 elements, int64 | 243.6 | 108.2 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,950.0 | 5,300.5 | 2.25× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,840.1 | 2.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.3 | 117.7 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,100.0 | 2.27× faster |
| integer greater | 3 elements, int64 | 256.0 | 112.3 | 2.28× faster |
| operator.xor | 3 elements | 281.6 | 123.5 | 2.28× faster |
| integer abs | 3 elements, int64 | 215.8 | 94.3 | 2.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| column stack | 3 elements | 1,124.5 | 490.0 | 2.29× faster |
| operator.left shift | 3 elements | 274.1 | 119.4 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 265.3 | 115.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 660.0 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 264.4 | 114.8 | 2.30× faster |
| Array method: max | 3 elements | 360.7 | 156.6 | 2.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 445.0 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 265.3 | 115.1 | 2.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,675.0 | 1,160.0 | 2.31× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.1 | 4,780.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,200.0 | 2.31× faster |
| integer operator.less equal | 3 elements, int64 | 280.1 | 121.2 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 436.3 | 188.7 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| arange | 3 elements | 271.0 | 116.9 | 2.32× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,535.0 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 438.1 | 188.8 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 267.0 | 115.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,100.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,550.0 | 5,400.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| arccos | 1,024 elements | 4,779.8 | 2,049.7 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.4 | 123.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 1,200.0 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 265.4 | 113.7 | 2.33× faster |
| copysign | 1,024 elements | 742.5 | 318.0 | 2.33× faster |
| reshape | 1,024 elements | 504.0 | 215.5 | 2.34× faster |
| result type | 1,024 elements | 165.8 | 70.8 | 2.34× faster |
| abs | 3 elements | 230.8 | 98.2 | 2.35× faster |
| hypot | 1,024 elements | 4,295.0 | 1,823.6 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,250.0 | 2.36× faster |
| Output reuse: add | 8 × 3, float64 | 425.0 | 180.0 | 2.36× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 180.0 | 2.36× faster |
| array equiv | 1,024 elements | 1,332.0 | 564.0 | 2.36× faster |
| diag | 32 elements | 949.5 | 402.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| negative | 3 elements | 231.9 | 97.8 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.5 | 1,200.0 | 2.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,675.1 | 3,230.1 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 218.1 | 91.6 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| integer operator.invert | 3 elements, int64 | 231.1 | 96.6 | 2.39× faster |
| absolute | 3 elements | 228.4 | 95.4 | 2.39× faster |
| floor | 3 elements | 217.0 | 90.6 | 2.40× faster |
| ceil | 3 elements | 217.1 | 90.6 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 234.1 | 97.6 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 500.0 | 2.40× faster |
| bitwise not | 1,024 elements | 441.9 | 184.1 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 235.4 | 97.7 | 2.41× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,085.0 | 450.0 | 2.41× faster |
| divmod | 1,024 elements | 5,197.4 | 2,155.4 | 2.41× faster |
| bitwise invert | 1,024 elements | 466.7 | 193.3 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| invert | 1,024 elements | 445.4 | 184.2 | 2.42× faster |
| searchsorted | 1,024 elements | 9,106.1 | 3,764.5 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 463.6 | 191.6 | 2.42× faster |
| Array method: min | 3 elements | 358.4 | 148.1 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 236.6 | 97.5 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 650.0 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 454.6 | 186.9 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Array method: prod | 3 elements | 435.5 | 178.5 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| sqrt | 3 elements | 225.3 | 92.2 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,900.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D vector absolute value | pre-existing rows | 223.0 | 90.9 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| result type | 3 elements | 174.1 | 70.8 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 300.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.5 | 1,600.0 | 2.47× faster |
| repeat | 1,024 elements | 1,863.0 | 754.5 | 2.47× faster |
| log2 | 1,024 elements | 3,591.5 | 1,454.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,140.0 | 2.47× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.1 | 2,135.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 210.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.5 | 4,400.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,450.0 | 3,800.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 445.0 | 2.49× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,250.0 | 1,300.0 | 2.50× faster |
| nonzero | 3 elements | 413.0 | 165.0 | 2.50× faster |
| full | 1,024 elements | 706.0 | 282.0 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 452.3 | 180.5 | 2.51× faster |
| bool | scalar 1,024 | 183.0 | 73.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,550.0 | 3,800.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,550.0 | 2.52× faster |
| unravel index | 1,024 elements | 1,797.5 | 714.0 | 2.52× faster |
| integer operator.absolute | 3 elements, int64 | 236.2 | 93.6 | 2.52× faster |
| shape | 3 elements | 182.0 | 72.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.5 | 3,700.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| diag | 3 elements | 748.0 | 293.0 | 2.55× faster |
| round.decimals | 3 elements | 1,612.5 | 631.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| around.decimals | 3 elements | 1,591.5 | 622.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,750.0 | 4,200.0 | 2.56× faster |
| 2D vector negation | pre-existing rows | 236.1 | 92.2 | 2.56× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,100.0 | 2.56× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 4,100.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| shape | 1,024 elements | 182.0 | 71.0 | 2.56× faster |
| bool | scalar 3 | 190.0 | 74.0 | 2.57× faster |
| vstack | 3 elements | 1,256.5 | 489.0 | 2.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| unravel index | 3 elements | 551.5 | 214.0 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 1,410.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| log | 1,024 elements | 3,789.0 | 1,460.5 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 840.0 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,220.0 | 470.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 3D vector negation | pre-existing rows | 237.9 | 91.5 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 4,190.0 | 1,610.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,150.5 | 3,900.0 | 2.60× faster |
| cos | 1,024 elements | 4,191.1 | 1,607.8 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Array method: any | 3 elements | 721.0 | 276.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 300.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,235.0 | 2.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| array equal | 1,024 elements | 1,098.0 | 417.5 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,900.5 | 1,100.0 | 2.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 820.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 695.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,600.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,805.1 | 680.0 | 2.65× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,500.0 | 940.0 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.1 | 860.0 | 2.66× faster |
| sinh | 1,024 elements | 6,412.5 | 2,406.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,080.2 | 6,380.0 | 2.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,900.0 | 2.68× faster |
| reshape | 3 elements | 525.5 | 195.5 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| full like | 1,024 elements | 844.5 | 313.5 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 7,315.0 | 2,715.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.5 | 1,200.0 | 2.71× faster |
| ones | 1,024 elements | 769.1 | 283.9 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,090.1 | 770.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.5 | 700.0 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 295.0 | 108.5 | 2.72× faster |
| divmod | 3 elements | 549.2 | 201.8 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,250.5 | 4,500.0 | 2.72× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 290.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 165.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,455.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,100.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| eye | 32 × 32 | 1,001.5 | 366.5 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.1 | 610.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.1 | 3,560.0 | 2.74× faster |
| sin | 1,024 elements | 3,914.8 | 1,423.6 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,010.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| transpose | 16 × 64 | 311.0 | 112.5 | 2.76× faster |
| all | 1,024 elements | 1,293.8 | 468.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,755.0 | 1,720.0 | 2.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 650.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.5 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| Output reuse: clip | 8 × 3, float64 | 1,415.0 | 510.0 | 2.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| transpose | 1 × 3 | 313.0 | 112.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 375.3 | 134.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,801.0 | 4,200.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| eye | 2 × 2 | 768.0 | 272.5 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,150.5 | 4,300.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.5 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.5 | 600.0 | 2.83× faster |
| stack | 1,024 elements | 1,777.3 | 625.6 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| Arguments: take clip | 8 × 3, float64 | 770.0 | 270.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 210.0 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| count nonzero | 3 elements | 225.0 | 78.5 | 2.87× faster |
| array equiv | 3 elements | 1,104.5 | 385.0 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,750.5 | 2.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 780.0 | 2.88× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 330.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,781.0 | 613.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,798.5 | 616.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 490.0 | 2.94× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| sort | 3 elements, non-monotonic | 574.0 | 195.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.5 | 2,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.5 | 2,300.0 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 720.0 | 2.96× faster |
| squeeze | 1 × 3 | 228.0 | 77.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.5 | 2,000.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.5 | 2,300.0 | 2.98× faster |
| isneginf | 1,024 elements | 1,081.5 | 362.5 | 2.98× faster |
| intp | scalar 1,024 | 216.5 | 72.5 | 2.99× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,825.0 | 610.0 | 2.99× faster |
| Arguments: interp period | 512 elements | 9,515.1 | 3,180.1 | 2.99× faster |
| int64 | scalar 3 | 215.5 | 72.0 | 2.99× faster |
| int64 | scalar 1,024 | 217.0 | 72.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| trace | 32 × 32 | 756.0 | 252.0 | 3.00× faster |
| intp | scalar 3 | 216.0 | 72.0 | 3.00× faster |
| positive | 1,024 elements | 611.9 | 203.6 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 14,685.1 | 4,885.1 | 3.01× faster |
| arange | 1,024 elements | 620.4 | 206.1 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 5,000.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| Arguments: take wrap | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| normalize | 1,024 elements | 1,942.0 | 638.8 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.5 | 5,000.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 700.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,900.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| array equal | 3 elements | 852.0 | 276.0 | 3.09× faster |
| Array protocol: iter | 3 int64 elements | 473.9 | 153.4 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| outer | 1,024 elements | 7,506.6 | 2,425.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,800.0 | 3.10× faster |
| integer operator.positive | 3 elements, int64 | 319.4 | 102.8 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| integer mod | 1,024 elements, int64 | 1,652.9 | 530.3 | 3.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,250.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,730.1 | 4,710.0 | 3.13× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,795.1 | 4,730.1 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| trace | 1 × 3 | 761.5 | 243.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| fliplr | 3 elements | 275.0 | 87.5 | 3.14× faster |
| Array method: sum | 1,024 elements | 531.2 | 168.8 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 4,700.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.5 | 1,000.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.5 | 2,300.0 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 650.0 | 3.15× faster |
| Array method: any | 1,024 elements | 865.0 | 273.5 | 3.16× faster |
| Arguments: std correction | 512 × 3, float64 | 14,865.1 | 4,700.1 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.5 | 600.0 | 3.17× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.1 | 2,380.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 415.0 | 130.0 | 3.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 526.0 | 164.6 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,025.1 | 320.0 | 3.20× faster |
| ix  | 1,024 elements | 1,671.8 | 521.8 | 3.20× faster |
| fliplr | 1,024 elements | 282.0 | 88.0 | 3.20× faster |
| stack | 3 elements | 1,381.5 | 431.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,600.0 | 3.22× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| matmul | 3 elements | 456.6 | 141.7 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.5 | 1,900.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,600.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 590.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,010.0 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 660.0 | 3.27× faster |
| flatnonzero | 3 elements | 747.5 | 228.5 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 529.9 | 161.9 | 3.27× faster |
| random.randint | 1,024 elements | 9,471.1 | 2,893.0 | 3.27× faster |
| frombuffer.offset | 3 elements | 425.0 | 129.5 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,265.0 | 385.0 | 3.29× faster |
| argmax | 1,024 elements | 1,064.0 | 323.5 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,663.5 | 501.0 | 3.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 610.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 494.1 | 148.4 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 2,120.0 | 3.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 530.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Array method: sum | 3 elements | 354.6 | 104.9 | 3.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,646.3 | 487.0 | 3.38× faster |
| broadcast arrays | 1,024 elements | 925.0 | 273.5 | 3.38× faster |
| diff | 1,024 elements | 1,612.0 | 476.0 | 3.39× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 360.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 985.0 | 290.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| ix  | 3 elements | 1,745.4 | 512.1 | 3.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| cumprod | 1,024 elements | 4,508.6 | 1,318.4 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.6 | 147.7 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,000.5 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.8 | 149.1 | 3.43× faster |
| random.rand | 3 elements | 463.0 | 135.0 | 3.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 502.9 | 146.5 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.1 | 148.2 | 3.44× faster |
| integer remainder | 1,024 elements, int64 | 1,695.9 | 492.7 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| moveaxis | 16 × 64 | 2,025.5 | 585.5 | 3.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.0 | 146.7 | 3.46× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 510.0 | 146.9 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,970.1 | 1,715.0 | 3.48× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.2 | 144.1 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 519.8 | 148.9 | 3.49× faster |
| diff | 3 elements | 1,362.0 | 390.0 | 3.49× faster |
| meshgrid | two 32-element vectors | 7,802.6 | 2,231.0 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 518.6 | 148.2 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,105.0 | 600.0 | 3.51× faster |
| identity | 32 × 32 | 1,370.0 | 389.5 | 3.52× faster |
| integer operator.matmul | 3 elements, int64 | 457.2 | 129.9 | 3.52× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,600.0 | 3.52× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.1 | 1,970.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| moveaxis | 1 × 3 | 2,078.0 | 588.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| nonzero | 1,024 elements | 2,303.0 | 649.0 | 3.55× faster |
| mod | 1,024 elements | 5,136.7 | 1,446.3 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 524.1 | 147.3 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 525.3 | 147.6 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 530.1 | 148.8 | 3.56× faster |
| linspace: dtype=int64 | 512 samples | 3,955.1 | 1,110.0 | 3.56× faster |
| Arguments: searchsorted right | 512 elements | 785.0 | 220.0 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 515.9 | 144.1 | 3.58× faster |
| ones like | 1,024 elements | 1,039.0 | 290.0 | 3.58× faster |
| remainder | 1,024 elements | 5,119.7 | 1,427.6 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.1 | 500.0 | 3.60× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 380.0 | 3.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Array protocol: repr | 1,024 int64 elements | 20,472.1 | 5,646.1 | 3.63× faster |
| broadcast arrays | 3 elements | 989.0 | 272.5 | 3.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 550.0 | 3.64× faster |
| broadcast shapes | 3 elements | 919.0 | 252.5 | 3.64× faster |
| log10 | 1,024 elements | 5,470.0 | 1,502.5 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,615.1 | 1,540.0 | 3.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 375.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.5 | 900.0 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 580.0 | 3.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 580.0 | 3.67× faster |
| ravel multi index | 3 elements | 619.0 | 168.5 | 3.67× faster |
| linspace: retstep=True | 512 samples | 3,050.1 | 830.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,045.1 | 1,370.0 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 970.0 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,090.0 | 1,370.0 | 3.72× faster |
| flatnonzero | 1,024 elements | 2,661.5 | 716.0 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.1 | 111.3 | 3.73× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.1 | 2,275.0 | 3.73× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.1 | 1,270.0 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,172.4 | 313.8 | 3.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.1 | 1,270.0 | 3.75× faster |
| identity | 2 × 2 | 1,106.0 | 295.0 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.5 | 800.0 | 3.75× faster |
| vecdot | 3 elements | 416.5 | 111.0 | 3.75× faster |
| where | 3 elements | 498.3 | 132.8 | 3.75× faster |
| rollaxis | 16 × 64 | 505.0 | 134.5 | 3.75× faster |
| where | 1,024 elements | 1,060.7 | 282.3 | 3.76× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.0 | 340.0 | 3.76× faster |
| fromiter | 1,024 elements | 13,546.6 | 3,595.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| rollaxis | 1 × 3 | 505.5 | 133.5 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| isposinf | 1,024 elements | 1,367.0 | 360.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| integer divide | 3 elements, int64 | 514.6 | 135.4 | 3.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 460.0 | 3.80× faster |
| 2D vector addition | existing row, tuple as right operand | 425.1 | 111.7 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| broadcast shapes | 1,024 elements | 896.0 | 235.0 | 3.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 426.6 | 111.1 | 3.84× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 730.1 | 190.0 | 3.84× faster |
| take | 3 elements | 681.5 | 177.0 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| radians | 1,024 elements | 1,250.3 | 323.4 | 3.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,650.0 | 1,200.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| squared distance | 1,024 elements | 1,266.4 | 326.3 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.8 | 108.4 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| hstack | 1,024 elements | 1,424.2 | 365.9 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 436.1 | 112.0 | 3.89× faster |
| deg2rad | 1,024 elements | 1,180.7 | 303.2 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,310.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.4 | 111.8 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as left operand | 444.0 | 112.9 | 3.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 442.8 | 112.2 | 3.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 205.0 | 3.95× faster |
| matmul | 1,024 elements | 881.0 | 222.6 | 3.96× faster |
| 3D vector addition | existing row, tuple as right operand | 445.6 | 112.4 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.0 | 111.8 | 3.97× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 610.0 | 3.98× faster |
| integer true divide | 3 elements, int64 | 545.1 | 136.5 | 3.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 550.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 436.5 | 108.8 | 4.01× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,850.2 | 7,175.1 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.0 | 112.9 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,900.0 | 4.03× faster |
| Array method: all | 3 elements | 613.7 | 151.8 | 4.04× faster |
| integer operator.true divide | 3 elements, int64 | 533.2 | 131.8 | 4.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 420.0 | 4.05× faster |
| 2D vector addition | existing row, tuple as left operand | 456.7 | 112.7 | 4.05× faster |
| Output reuse: var | 512 × 3, float64 | 14,145.1 | 3,480.0 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,115.2 | 7,115.1 | 4.09× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,945.2 | 6,570.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 370.0 | 4.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.1 | 965.0 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 469.0 | 113.3 | 4.14× faster |
| ptp | 1,024 elements | 1,563.0 | 377.5 | 4.14× faster |
| linalg.det | 32 × 32 | 6,616.9 | 1,597.8 | 4.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| expand dims | 3 elements | 1,182.5 | 285.0 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| determinant | 32 × 32 | 6,466.1 | 1,554.2 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: stack | 512 × 3, float64 | 4,710.1 | 1,130.0 | 4.17× faster |
| expand dims | 1,024 elements | 1,194.0 | 286.0 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 473.9 | 113.2 | 4.19× faster |
| full like | 3 elements | 618.0 | 147.5 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 2,900.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 476.4 | 113.2 | 4.21× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 950.0 | 4.21× faster |
| full | 3 elements | 486.5 | 115.5 | 4.21× faster |
| broadcast to | 1,024 elements | 1,624.5 | 385.5 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| broadcast to | 3 elements | 1,612.0 | 382.0 | 4.22× faster |
| unique: return index | 512 elements | 8,575.0 | 2,030.0 | 4.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 670.0 | 4.24× faster |
| Arguments: var correction | 512 × 3, float64 | 14,200.1 | 3,350.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,800.0 | 2,300.0 | 4.26× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,320.1 | 3,360.1 | 4.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,045.1 | 1,650.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,245.1 | 3,330.1 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 530.0 | 4.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,300.0 | 4.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 420.0 | 4.31× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 450.0 | 4.31× faster |
| array split | 1,024 elements | 4,408.0 | 1,018.5 | 4.33× faster |
| around | 1,024 elements | 895.5 | 206.5 | 4.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 24,532.2 | 5,651.9 | 4.34× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 290.0 | 4.34× faster |
| cumsum | 1,024 elements | 4,430.5 | 1,017.0 | 4.36× faster |
| operator.matmul | 3 elements | 436.5 | 100.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| meshgrid | two 3-element vectors | 7,153.5 | 1,625.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,150.0 | 4.43× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 640.0 | 4.44× faster |
| clip | 1,024 elements | 1,627.0 | 366.2 | 4.44× faster |
| Output reuse: take | 512 × 3, float64 | 2,045.0 | 460.0 | 4.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 550.0 | 4.45× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 330.0 | 4.45× faster |
| zeros like: dtype=int | 8 elements | 805.0 | 180.0 | 4.47× faster |
| split | 1,024 elements | 4,910.5 | 1,093.5 | 4.49× faster |
| array split | 3 elements | 3,823.5 | 851.0 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,320.2 | 5,810.1 | 4.53× faster |
| 2D vector cross product | pre-existing rows | 328.2 | 72.4 | 4.53× faster |
| vecdot | 1,024 elements | 845.5 | 186.0 | 4.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,640.1 | 1,020.0 | 4.55× faster |
| interp.unordered | 3 elements | 550.5 | 121.0 | 4.55× faster |
| fromiter | 3 elements | 1,121.5 | 246.0 | 4.56× faster |
| round | 1,024 elements | 853.9 | 187.2 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 370.0 | 4.57× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 175.0 | 4.57× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 5,950.0 | 1,300.0 | 4.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,030.0 | 4.58× faster |
| repeat | 3 elements | 642.0 | 140.0 | 4.59× faster |
| bincount | 1,024 elements | 1,318.0 | 287.0 | 4.59× faster |
| Array protocol: iter | 1,024 int64 elements | 24,859.2 | 5,398.7 | 4.60× faster |
| interp | 3 elements | 550.5 | 119.5 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| split | 3 elements | 4,323.5 | 928.0 | 4.66× faster |
| argwhere | 1,024 elements | 3,644.6 | 780.2 | 4.67× faster |
| 3D vector dot product | pre-existing rows | 343.6 | 73.5 | 4.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,245.0 | 1,120.0 | 4.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 360.0 | 4.69× faster |
| inner | 3 elements | 460.5 | 97.5 | 4.72× faster |
| 2D vector dot product | pre-existing rows | 344.1 | 72.8 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,300.0 | 4.74× faster |
| interp | 1,024 elements | 3,322.0 | 700.5 | 4.74× faster |
| rad2deg | 1,024 elements | 1,181.0 | 248.9 | 4.74× faster |
| dot | 3 elements | 347.0 | 72.8 | 4.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| degrees | 1,024 elements | 1,183.6 | 247.6 | 4.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 510.0 | 4.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 380.0 | 4.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,285.1 | 475.0 | 4.81× faster |
| Output reuse: prod | 512 × 3, float64 | 4,650.0 | 965.0 | 4.82× faster |
| distance | 1,024 elements | 1,750.9 | 361.5 | 4.84× faster |
| operator.matmul | 1,024 elements | 872.0 | 180.0 | 4.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.1 | 390.0 | 4.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,150.0 | 2,300.0 | 4.85× faster |
| Array method: mean | 1,024 elements | 1,550.0 | 319.5 | 4.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| prod | 1,024 elements | 2,193.0 | 446.5 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,820.0 | 980.0 | 4.92× faster |
| array | 1,024 elements | 18,601.1 | 3,773.0 | 4.93× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,730.0 | 350.0 | 4.94× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 210.0 | 4.95× faster |
| zeros like | 1,024 elements | 918.5 | 185.1 | 4.96× faster |
| inner | 1,024 elements | 904.0 | 182.0 | 4.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 350.0 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 195.0 | 4.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| dot | 1,024 elements | 783.6 | 156.3 | 5.01× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 595.0 | 5.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,370.1 | 470.0 | 5.04× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 645.0 | 5.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| squared length | 1,024 elements | 826.3 | 162.5 | 5.08× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 300.0 | 5.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,950.1 | 1,335.0 | 5.21× faster |
| hstack | 3 elements | 908.0 | 174.0 | 5.22× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,565.0 | 490.0 | 5.23× faster |
| amax | 1,024 elements | 1,019.9 | 194.6 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.1 | 1,710.0 | 5.27× faster |
| amin | 1,024 elements | 1,032.0 | 195.3 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| std | 1,024 elements | 5,920.5 | 1,119.5 | 5.29× faster |
| Array method: mean | 3 elements | 1,408.5 | 263.5 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,685.1 | 500.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: isneginf | 8 × 3, float64 | 865.0 | 160.0 | 5.41× faster |
| argmin | 1,024 elements | 1,050.5 | 193.0 | 5.44× faster |
| Output reuse: prod | 8 × 3, float64 | 1,255.0 | 230.0 | 5.46× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,635.1 | 1,020.0 | 5.52× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 240.0 | 5.54× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 200.0 | 5.55× faster |
| diagflat | 32 elements | 2,549.0 | 458.5 | 5.56× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 170.0 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.5 | 800.0 | 5.63× faster |
| squared length | 3 elements | 392.6 | 69.5 | 5.65× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.1 | 1,500.0 | 5.66× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 340.0 | 5.68× faster |
| 3D vector squared length | pre-existing rows | 394.8 | 69.5 | 5.68× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,695.1 | 1,350.0 | 5.70× faster |
| 2D vector squared length | pre-existing rows | 392.9 | 68.8 | 5.71× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 170.0 | 5.76× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 225.0 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,925.1 | 2,920.1 | 5.80× faster |
| ravel multi index | 1,024 elements | 3,732.0 | 643.5 | 5.80× faster |
| Arguments: unique options | 512 elements | 16,480.1 | 2,835.0 | 5.81× faster |
| isclose | 1,024 elements | 10,280.1 | 1,765.0 | 5.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| ones | 3 elements | 538.1 | 92.1 | 5.84× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.1 | 480.1 | 5.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,330.0 | 1,750.0 | 5.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,155.0 | 1,700.0 | 5.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,125.1 | 1,690.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,895.0 | 480.0 | 6.03× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 280.0 | 6.04× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 210.0 | 6.05× faster |
| argmin | 3 elements | 781.0 | 128.5 | 6.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 450.0 | 6.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 445.0 | 6.09× faster |
| Array protocol: contains | 1,024 int64 elements | 1,382.0 | 226.9 | 6.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,335.1 | 2,170.1 | 6.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| around | 3 elements | 733.5 | 118.5 | 6.19× faster |
| sum | 1,024 elements | 1,145.2 | 180.8 | 6.33× faster |
| argmax | 3 elements | 796.0 | 125.5 | 6.34× faster |
| unique: return index | 8 elements | 2,795.0 | 440.0 | 6.35× faster |
| outer | 3 elements | 1,116.0 | 172.5 | 6.47× faster |
| linspace: dtype=int64 | 8 samples | 3,240.1 | 500.1 | 6.48× faster |
| random.uniform | 3 elements | 1,121.0 | 173.0 | 6.48× faster |
| ones like | 3 elements | 780.5 | 119.5 | 6.53× faster |
| searchsorted | 3 elements | 635.5 | 97.0 | 6.55× faster |
| diagflat | 3 elements | 2,289.0 | 348.0 | 6.58× faster |
| linspace | 1,024 elements | 3,313.8 | 503.6 | 6.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,290.0 | 195.0 | 6.62× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| linspace: dtype=float64 | 8 samples | 2,855.0 | 430.0 | 6.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 260.0 | 6.73× faster |
| isneginf | 3 elements | 839.5 | 124.5 | 6.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,330.0 | 195.0 | 6.82× faster |
| tile | 1,024 elements | 2,237.5 | 327.5 | 6.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,050.0 | 6.86× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,065.1 | 155.0 | 6.87× faster |
| ptp | 3 elements | 1,368.0 | 199.0 | 6.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| argsort | 3 elements, non-monotonic | 908.0 | 131.5 | 6.90× faster |
| allclose | 1,024 elements | 11,507.1 | 1,654.0 | 6.96× faster |
| linspace: retstep=True | 8 samples | 2,625.0 | 375.0 | 7.00× faster |
| round | 3 elements | 680.5 | 95.9 | 7.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,230.0 | 1,720.0 | 7.11× faster |
| linspace: dtype=bool | 8 samples | 3,070.0 | 430.0 | 7.14× faster |
| linspace: endpoint=False | 8 samples | 2,430.1 | 340.0 | 7.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,790.0 | 250.0 | 7.16× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| zeros like | 3 elements | 713.1 | 97.7 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: interp period | 8 elements | 5,790.0 | 790.0 | 7.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,665.2 | 3,460.0 | 7.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,685.2 | 3,455.1 | 7.43× faster |
| any | 3 elements | 1,232.0 | 165.5 | 7.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 185.0 | 7.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 440.0 | 7.50× faster |
| prod | 3 elements | 965.5 | 127.0 | 7.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,190.2 | 3,490.0 | 7.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,675.2 | 3,420.1 | 7.80× faster |
| cumsum | 3 elements | 1,041.5 | 133.5 | 7.80× faster |
| nansum | 1,024 elements, finite/NaN | 4,389.0 | 562.0 | 7.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,480.2 | 3,480.0 | 7.90× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,320.2 | 3,440.0 | 7.94× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 230.0 | 7.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,580.2 | 3,440.0 | 8.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,885.2 | 3,460.0 | 8.06× faster |
| indices | 2 × 2 | 1,679.5 | 208.0 | 8.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 230.0 | 8.09× faster |
| any | 1,024 elements | 1,368.0 | 167.0 | 8.19× faster |
| interp.unordered | 1,024 elements | 42,490.8 | 5,142.5 | 8.26× faster |
| mean | 1,024 elements | 1,847.5 | 223.0 | 8.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| isposinf | 3 elements | 1,043.0 | 124.5 | 8.38× faster |
| amax | 3 elements | 916.3 | 109.1 | 8.40× faster |
| amin | 3 elements | 910.7 | 108.3 | 8.41× faster |
| 2D vector squared distance | pre-existing rows | 616.7 | 73.0 | 8.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| cumprod | 3 elements | 984.0 | 115.6 | 8.51× faster |
| 3D vector squared distance | pre-existing rows | 619.1 | 72.5 | 8.54× faster |
| interp.periodic | 3 elements | 5,650.5 | 658.5 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.5 | 800.0 | 8.63× faster |
| squared distance | 3 elements | 625.4 | 72.1 | 8.67× faster |
| sum | 3 elements | 968.6 | 110.0 | 8.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,050.0 | 800.0 | 8.81× faster |
| 2D vector length (norm) | pre-existing rows | 731.3 | 82.7 | 8.84× faster |
| 3D vector length (norm) | pre-existing rows | 733.8 | 82.9 | 8.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 700.0 | 8.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,250.0 | 700.0 | 8.93× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 260.0 | 9.02× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,725.0 | 190.0 | 9.08× faster |
| cross | 1,024 × 3 | 16,294.1 | 1,794.5 | 9.08× faster |
| clip | 3 elements | 1,320.3 | 145.0 | 9.11× faster |
| Output reuse: any | 512 × 3, float64 | 4,930.0 | 540.0 | 9.13× faster |
| fabs | 1,024 elements | 2,130.0 | 233.0 | 9.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,470.0 | 270.0 | 9.15× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| linalg.norm | 3 elements | 728.6 | 79.1 | 9.21× faster |
| roll | 1,024 elements | 4,588.5 | 485.0 | 9.46× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 240.0 | 9.71× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 700.0 | 9.71× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 700.0 | 9.86× faster |
| Output reuse: all | 512 × 3, float64 | 5,045.0 | 510.0 | 9.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,390.0 | 845.0 | 9.93× faster |
| 3D vector distance | pre-existing rows | 1,029.2 | 103.5 | 9.94× faster |
| all | 3 elements | 1,121.8 | 112.8 | 9.95× faster |
| distance | 3 elements | 1,031.2 | 103.3 | 9.98× faster |
| 2D vector distance | pre-existing rows | 1,033.8 | 103.4 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| nansum | 3 elements, finite/NaN | 2,320.0 | 217.5 | 10.67× faster |
| Output reuse: std | 8 × 3, float64 | 5,505.0 | 510.0 | 10.79× faster |
| mean | 3 elements | 1,708.5 | 158.0 | 10.81× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 195.0 | 10.82× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,857.6 | 1,826.5 | 10.87× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 280.0 | 10.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,775.0 | 250.0 | 11.10× faster |
| Output reuse: var | 8 × 3, float64 | 5,235.1 | 465.0 | 11.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,741.6 | 1,636.5 | 11.45× faster |
| linspace | 3 elements | 2,457.5 | 212.0 | 11.59× faster |
| linalg.det | 3 × 3 | 1,625.0 | 139.2 | 11.67× faster |
| determinant | 3 × 3 | 1,613.7 | 137.9 | 11.70× faster |
| random.randint | 3 elements | 2,748.5 | 224.0 | 12.27× faster |
| unique: return counts | 8 elements | 5,045.0 | 410.0 | 12.30× faster |
| roll | 3 elements | 4,194.5 | 336.5 | 12.47× faster |
| normalize | 3 elements | 1,202.1 | 96.0 | 12.52× faster |
| Arguments: unique equal nan | 8 elements | 4,960.0 | 390.0 | 12.72× faster |
| 3D vector normalization | pre-existing rows | 1,170.5 | 91.0 | 12.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,370.2 | 2,180.0 | 13.01× faster |
| 2D vector normalization | pre-existing rows | 1,176.2 | 90.2 | 13.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,775.1 | 590.0 | 13.18× faster |
| argwhere | 3 elements | 1,555.8 | 116.0 | 13.41× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,820.2 | 2,140.0 | 13.47× faster |
| tile | 3 elements | 1,943.5 | 141.0 | 13.78× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,650.2 | 2,180.0 | 14.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,675.2 | 1,960.0 | 14.12× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,760.1 | 620.0 | 14.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,630.2 | 1,950.0 | 14.17× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,880.2 | 1,920.0 | 14.52× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,940.2 | 2,130.0 | 14.53× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,945.2 | 1,920.0 | 14.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.1 | 380.0 | 15.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,420.0 | 360.0 | 15.06× faster |
| nanmax | 3 elements, finite/NaN | 1,666.5 | 110.0 | 15.15× faster |
| nanmin | 3 elements, finite/NaN | 1,654.5 | 109.0 | 15.18× faster |
| Arguments: unique options | 8 elements | 8,820.1 | 580.0 | 15.21× faster |
| Arguments: var correction | 8 × 3, float64 | 5,320.0 | 340.0 | 15.65× faster |
| Arguments: std correction | 8 × 3, float64 | 5,605.0 | 355.0 | 15.79× faster |
| Array protocol: contains | 3 int64 elements | 1,091.8 | 68.8 | 15.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,295.1 | 330.0 | 16.05× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 340.0 | 16.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,845.1 | 1,460.0 | 17.70× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,945.1 | 1,450.0 | 17.89× faster |
| unique | 1,024 elements | 8,583.8 | 463.5 | 18.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,620.2 | 1,420.0 | 18.75× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,640.2 | 1,420.0 | 18.76× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,185.2 | 810.0 | 19.98× faster |
| unique | 3 elements | 5,200.0 | 235.0 | 22.13× faster |
| std | 3 elements | 5,110.5 | 227.0 | 22.51× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,430.2 | 675.0 | 28.79× faster |
| unique: axis=0, return index | 8 × 2 | 16,040.1 | 520.0 | 30.85× faster |
| unique: axis=0, return counts | 512 × 2 | 134,030.9 | 4,300.0 | 31.17× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,095.2 | 700.0 | 31.56× faster |
| isclose | 3 elements | 8,432.1 | 265.5 | 31.76× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,791.0 | 4,610.0 | 32.06× faster |
| unique: axis=0, return counts | 8 × 2 | 18,085.1 | 530.0 | 34.12× faster |
| unique: axis=0, return index | 512 × 2 | 138,425.9 | 3,890.0 | 35.59× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,556.4 | 5,210.0 | 37.73× faster |
| allclose | 3 elements | 9,524.1 | 153.5 | 62.05× faster |
| 3D vector cross product | pre-existing rows | 10,914.1 | 93.7 | 116.48× faster |
| cross | 3 elements | 11,425.6 | 94.4 | 121.03× faster |
| Array protocol: repr | 3 int64 elements | 14,517.6 | 113.3 | 128.13× faster |
| coplanar | 4 points | 13,742.1 | 50.5 | 272.12× faster |
| coplanar | 1,024 points | 690,068.8 | 980.0 | 704.15× faster |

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
