# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:29 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.09× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 71.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.5 | 69.5 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 71.0 | 1.01× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 85,342.4 | 86,395.9 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.9 | 56.5 | 1.01× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| asarray | 3 elements | 69.0 | 68.5 | 1.01× faster |
| Array method: tolist | 3 elements | 127.8 | 126.0 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,058.5 | 15,688.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 96.4 | 91.3 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,490.9 | 68,670.4 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 221.3 | 206.2 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 266.5 | 242.3 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,050.4 | 63,711.9 | 1.12× faster |
| Array method: reshape | 1,024 elements | 168.1 | 149.8 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,946.9 | 51,298.4 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,288.2 | 1,127.2 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 187.5 | 164.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,405.1 | 1,227.9 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 192.0 | 1.15× faster |
| Array method: transpose | 3 elements | 191.0 | 164.0 | 1.16× faster |
| zeros | 1,024 elements | 200.7 | 168.1 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 154.0 | 128.5 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.0 | 10,720.0 | 1.22× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 650.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 113.5 | 91.6 | 1.24× faster |
| Array method: reshape | 3 elements | 169.8 | 136.4 | 1.24× faster |
| Array method: ravel | 3 elements | 113.4 | 91.0 | 1.25× faster |
| empty | 1,024 elements | 150.1 | 120.2 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,159.9 | 10,365.0 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,320.0 | 10,320.0 | 1.29× faster |
| nvarray | 3 elements | 128.6 | 98.5 | 1.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| minimum | 1,024 elements | 428.1 | 317.5 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 540.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| count nonzero | 1,024 elements | 503.5 | 361.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| add | 1,024 elements | 436.4 | 310.8 | 1.40× faster |
| maximum | 1,024 elements | 427.9 | 303.8 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,600.0 | 1.41× faster |
| zeros | 3 elements | 128.7 | 90.7 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,500.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| where(condition): 1d | 8 elements | 300.0 | 210.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| sqrt | 1,024 elements | 577.5 | 404.2 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,150.0 | 1.45× faster |
| random.seed | seed value | 1,380.0 | 951.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 550.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 6,600.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,748.3 | 1,888.4 | 1.46× faster |
| multiply | 1,024 elements | 448.6 | 307.3 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| isinf | 1,024 elements | 364.5 | 248.5 | 1.47× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 640.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 401.5 | 272.7 | 1.47× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 270.0 | 1.48× faster |
| empty | 3 elements | 130.0 | 87.7 | 1.48× faster |
| var | 1,024 elements | 5,518.0 | 3,710.5 | 1.49× faster |
| var | 3 elements | 4,769.5 | 3,202.0 | 1.49× faster |
| array | 3 elements | 218.2 | 145.5 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| arcsin | 1,024 elements | 4,145.5 | 2,746.0 | 1.51× faster |
| integer greater equal | 1,024 elements, int64 | 399.8 | 264.4 | 1.51× faster |
| isnan | 1,024 elements | 377.0 | 249.0 | 1.51× faster |
| remainder | 3 elements | 261.9 | 172.7 | 1.52× faster |
| float64 | scalar 1,024 | 124.5 | 82.0 | 1.52× faster |
| Array method: copy | 1,024 elements | 325.1 | 213.5 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,525.0 | 4,940.0 | 1.52× faster |
| bincount | 3 elements | 244.5 | 160.5 | 1.52× faster |
| integer less | 1,024 elements, int64 | 415.2 | 272.5 | 1.52× faster |
| float64 | scalar 3 | 124.0 | 81.0 | 1.53× faster |
| random.rand | 1,024 elements | 3,758.5 | 2,454.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 417.5 | 272.3 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 471.3 | 307.0 | 1.54× faster |
| mod | 3 elements | 249.2 | 162.2 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 2,050.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| floor divide | 1,024 elements | 4,865.6 | 3,152.6 | 1.54× faster |
| less equal | 1,024 elements | 399.1 | 258.5 | 1.54× faster |
| equal | 1,024 elements | 400.2 | 258.5 | 1.55× faster |
| Array method: all | 1,024 elements | 780.1 | 501.6 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,535.0 | 4,200.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| iterable | 1,024 elements | 113.0 | 72.5 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 795.0 | 510.0 | 1.56× faster |
| deg2rad | 3 elements | 224.5 | 143.6 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,865.0 | 3,750.0 | 1.56× faster |
| Array method: copy | 3 elements | 170.1 | 108.6 | 1.57× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 300.0 | 1.57× faster |
| radians | 3 elements | 216.2 | 137.8 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| less | 1,024 elements | 408.6 | 259.8 | 1.57× faster |
| greater equal | 1,024 elements | 410.4 | 259.6 | 1.58× faster |
| take | 1,024 elements | 1,330.5 | 841.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| iterable | 3 elements | 114.0 | 72.0 | 1.58× faster |
| fmin | 1,024 elements | 448.0 | 282.5 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| arctan | 1,024 elements | 3,450.0 | 2,173.5 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,000.0 | 1.59× faster |
| integer operator.subtract | 1,024 elements, int64 | 493.0 | 310.4 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 414.9 | 260.9 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,955.0 | 4,360.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| integer operator.greater | 1,024 elements, int64 | 416.6 | 260.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,000.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 416.5 | 260.1 | 1.60× faster |
| indices | 32 × 32 | 2,362.5 | 1,470.5 | 1.61× faster |
| greater | 1,024 elements | 416.1 | 258.8 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 3,610.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 606.4 | 375.6 | 1.61× faster |
| integer less equal | 1,024 elements, int64 | 418.0 | 258.0 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 640.5 | 395.2 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| fmax | 1,024 elements | 461.0 | 283.5 | 1.63× faster |
| Array method: flatten | 1,024 elements | 328.4 | 201.7 | 1.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| Array method: flatten | 3 elements | 183.9 | 112.8 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 375.0 | 230.0 | 1.63× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.7 | 134.7 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 750.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 440.4 | 268.1 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 520.0 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,500.0 | 1.65× faster |
| fabs | 3 elements | 233.5 | 141.0 | 1.66× faster |
| operator.xor | 1,024 elements | 494.7 | 298.5 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,150.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,950.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| logical and | 1,024 elements | 748.5 | 448.6 | 1.67× faster |
| signbit | 1,024 elements | 336.0 | 201.0 | 1.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 488.5 | 291.9 | 1.67× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,400.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 437.6 | 261.1 | 1.68× faster |
| isfinite | 1,024 elements | 359.5 | 214.5 | 1.68× faster |
| trunc | 3 elements | 247.5 | 147.5 | 1.68× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| floor divide | 3 elements | 250.1 | 148.9 | 1.68× faster |
| arcsinh | 1,024 elements | 6,951.0 | 4,138.0 | 1.68× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,535.9 | 1,505.4 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| bitwise xor | 1,024 elements | 494.2 | 292.2 | 1.69× faster |
| fmin.different | 1,024 elements | 417.0 | 246.5 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 520.0 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,550.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 436.9 | 257.8 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 430.0 | 1.70× faster |
| bitwise and | 1,024 elements | 499.0 | 293.8 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| trunc | 1,024 elements | 384.0 | 225.5 | 1.70× faster |
| not equal | 1,024 elements | 443.1 | 260.1 | 1.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 498.8 | 292.3 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 240.0 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,500.0 | 1.71× faster |
| bitwise or | 1,024 elements | 502.1 | 293.4 | 1.71× faster |
| divide | 3 elements | 237.9 | 138.9 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| fmax | 3 elements | 266.0 | 155.0 | 1.72× faster |
| integer add | 3 elements, int64 | 249.7 | 145.5 | 1.72× faster |
| true divide | 3 elements | 237.8 | 138.4 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Arguments: take clip | 512 × 3, float64 | 1,850.0 | 1,070.0 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| fmin | 3 elements | 265.5 | 153.0 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,246.6 | 2,443.2 | 1.74× faster |
| empty like | 3 elements | 210.0 | 120.5 | 1.74× faster |
| ndim | 1,024 elements | 161.5 | 92.5 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 454.4 | 260.2 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 1,120.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| rad2deg | 3 elements | 226.1 | 129.1 | 1.75× faster |
| concatenate | 1,024 elements | 692.5 | 395.0 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 605.0 | 345.0 | 1.75× faster |
| degrees | 3 elements | 215.7 | 123.0 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 740.0 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 500.0 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 445.4 | 252.9 | 1.76× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 275.0 | 1.76× faster |
| ndim | 3 elements | 162.5 | 92.0 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 419.9 | 237.6 | 1.77× faster |
| rint | 1,024 elements | 376.5 | 213.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,280.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| divide | 1,024 elements | 461.4 | 260.6 | 1.77× faster |
| logical or | 1,024 elements | 747.6 | 421.6 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,920.0 | 4,460.0 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| fromiter | 3 elements | 438.5 | 246.0 | 1.78× faster |
| nvarray | 1,024 elements | 263.2 | 147.6 | 1.78× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| subtract | 1,024 elements | 452.7 | 251.4 | 1.80× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| sinh | 3 elements | 252.0 | 139.5 | 1.81× faster |
| arctan2 | 3 elements | 261.4 | 144.6 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,099.5 | 1.81× faster |
| integer subtract | 3 elements, int64 | 240.2 | 132.7 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| arcsin | 3 elements | 246.0 | 135.5 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| arcsinh | 3 elements | 256.0 | 140.5 | 1.82× faster |
| frombuffer.writable | 3 elements | 188.0 | 103.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| integer floor divide | 3 elements, int64 | 239.2 | 130.8 | 1.83× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 101.5 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: log2 | 8 × 3, float64 | 385.0 | 210.0 | 1.83× faster |
| true divide | 1,024 elements | 497.4 | 270.6 | 1.84× faster |
| concatenate | 3 elements | 388.0 | 211.0 | 1.84× faster |
| square | 1,024 elements | 391.0 | 212.5 | 1.84× faster |
| integer divide | 1,024 elements, int64 | 1,190.3 | 646.9 | 1.84× faster |
| logical not | 1,024 elements | 676.4 | 366.4 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| operator.divmod | 3 elements | 571.6 | 309.2 | 1.85× faster |
| logical xor | 3 elements | 243.1 | 131.4 | 1.85× faster |
| integer negative | 1,024 elements, int64 | 373.3 | 201.5 | 1.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 815.0 | 1.85× faster |
| Output reuse: logical not | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 538.0 | 290.1 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| rint | 3 elements | 234.0 | 126.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,080.0 | 5,965.0 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 1,805.0 | 970.0 | 1.86× faster |
| copy | 1,024 elements | 456.0 | 245.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,150.0 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 1,257.6 | 673.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| expm1 | 1,024 elements | 3,855.0 | 2,060.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,100.0 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| log10 | 3 elements | 252.5 | 134.5 | 1.88× faster |
| Array method: astype | 3 elements | 220.7 | 117.5 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,240.0 | 3,845.0 | 1.88× faster |
| signbit | 3 elements | 236.5 | 125.5 | 1.88× faster |
| abs | 1,024 elements | 382.3 | 202.7 | 1.89× faster |
| logical or | 3 elements | 257.5 | 136.4 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: exp | 512 × 3, float64 | 4,885.0 | 2,575.0 | 1.90× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,305.0 | 1,215.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| log1p | 3 elements | 247.0 | 130.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,761.5 | 2,504.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| integer multiply | 3 elements, int64 | 253.0 | 133.0 | 1.90× faster |
| arctan | 3 elements | 239.0 | 125.5 | 1.90× faster |
| integer power | 3 elements, int64 | 241.9 | 127.0 | 1.90× faster |
| exp | 1,024 elements | 3,195.5 | 1,675.0 | 1.91× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,234.5 | 642.9 | 1.92× faster |
| integer add | 1,024 elements, int64 | 502.5 | 261.4 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| log | 3 elements | 239.5 | 124.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| Array method: min | 1,024 elements | 454.1 | 235.7 | 1.93× faster |
| log2 | 3 elements | 239.0 | 124.0 | 1.93× faster |
| integer operator.add | 1,024 elements, int64 | 495.5 | 257.0 | 1.93× faster |
| right shift | 3 elements | 243.4 | 126.2 | 1.93× faster |
| expm1 | 3 elements | 244.0 | 126.5 | 1.93× faster |
| absolute | 1,024 elements | 370.3 | 191.9 | 1.93× faster |
| 2D vector component-wise division | pre-existing rows | 258.2 | 133.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Array method: max | 1,024 elements | 486.4 | 249.8 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 235.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,549.5 | 1,300.0 | 1.96× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 810.0 | 1.96× faster |
| bitwise xor | 3 elements | 246.8 | 125.7 | 1.96× faster |
| 3D vector component-wise division | pre-existing rows | 262.0 | 133.4 | 1.96× faster |
| negative | 1,024 elements | 381.7 | 194.2 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| square | 3 elements | 242.0 | 123.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| left shift | 3 elements | 241.8 | 122.7 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,750.0 | 3,924.9 | 1.97× faster |
| tan | 3 elements | 219.1 | 110.7 | 1.98× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 510.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| isinf | 3 elements | 243.0 | 122.5 | 1.98× faster |
| exp | 3 elements | 243.0 | 122.5 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,600.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 238.5 | 120.0 | 1.99× faster |
| integer operator.negative | 1,024 elements, int64 | 378.2 | 190.1 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,350.0 | 5,700.0 | 1.99× faster |
| isnan | 3 elements | 244.5 | 122.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 195.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 549.5 | 2.00× faster |
| right shift | 1,024 elements | 541.8 | 270.5 | 2.00× faster |
| isfinite | 3 elements | 247.5 | 123.5 | 2.00× faster |
| empty like | 1,024 elements | 233.5 | 116.5 | 2.00× faster |
| sign | 1,024 elements | 705.9 | 352.1 | 2.00× faster |
| integer minimum | 3 elements, int64 | 248.6 | 123.9 | 2.01× faster |
| bitwise and | 3 elements | 247.8 | 123.4 | 2.01× faster |
| bitwise or | 3 elements | 243.8 | 121.3 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 5,800.0 | 2.02× faster |
| hypot | 3 elements | 247.9 | 122.7 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 379.0 | 187.5 | 2.02× faster |
| logical and | 3 elements | 245.4 | 121.4 | 2.02× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 720.0 | 2.03× faster |
| log1p | 1,024 elements | 5,154.0 | 2,540.5 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| copy | 3 elements | 309.5 | 152.5 | 2.03× faster |
| column stack | 1,024 elements | 1,703.0 | 838.5 | 2.03× faster |
| integer operator.subtract | 3 elements, int64 | 264.6 | 130.1 | 2.03× faster |
| fmin.different | 3 elements | 240.0 | 118.0 | 2.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,090.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| integer pow | 3 elements, int64 | 253.0 | 124.1 | 2.04× faster |
| bitwise not | 3 elements | 213.7 | 104.8 | 2.04× faster |
| ceil | 1,024 elements | 372.0 | 182.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,450.0 | 5,600.0 | 2.04× faster |
| integer less | 3 elements, int64 | 241.5 | 118.1 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,850.0 | 1,390.0 | 2.05× faster |
| array equiv | 1,024 elements | 1,286.0 | 627.0 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 273.3 | 133.2 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 5,700.0 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 272.5 | 132.6 | 2.06× faster |
| sin | 3 elements | 219.3 | 106.5 | 2.06× faster |
| integer maximum | 3 elements, int64 | 239.1 | 116.0 | 2.06× faster |
| integer remainder | 3 elements, int64 | 252.5 | 122.5 | 2.06× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Arguments: transpose axes | 512 × 3, float64 | 455.0 | 220.0 | 2.07× faster |
| cos | 3 elements | 222.2 | 107.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 280.0 | 2.07× faster |
| integer mod | 3 elements, int64 | 239.3 | 115.4 | 2.07× faster |
| integer greater | 3 elements, int64 | 241.8 | 116.5 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 4,082.3 | 1,964.5 | 2.08× faster |
| arccos | 3 elements | 219.5 | 105.6 | 2.08× faster |
| integer less equal | 3 elements, int64 | 254.7 | 122.4 | 2.08× faster |
| integer equal | 3 elements, int64 | 243.2 | 116.8 | 2.08× faster |
| isscalar | 1,024 elements | 532.0 | 255.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 5,115.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 244.1 | 117.0 | 2.09× faster |
| operator.right shift | 3 elements | 269.4 | 129.1 | 2.09× faster |
| greater equal | 3 elements | 247.2 | 118.4 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 2,940.0 | 2.09× faster |
| size | 1,024 elements | 199.0 | 95.0 | 2.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| size | 3 elements | 198.0 | 94.5 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,100.0 | 2.10× faster |
| Array method: astype | 1,024 elements | 461.9 | 220.0 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: abs | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.0 | 6,450.0 | 2.10× faster |
| tan | 1,024 elements | 4,444.2 | 2,112.7 | 2.10× faster |
| floor | 1,024 elements | 387.1 | 184.0 | 2.10× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer positive | 3 elements, int64 | 228.0 | 107.6 | 2.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 500.0 | 2.12× faster |
| minimum | 3 elements | 244.3 | 115.2 | 2.12× faster |
| equal | 3 elements | 246.3 | 116.0 | 2.12× faster |
| logical not | 3 elements | 227.8 | 107.2 | 2.12× faster |
| vstack | 1,024 elements | 1,616.0 | 758.0 | 2.13× faster |
| isscalar | 3 elements | 539.5 | 253.0 | 2.13× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 500.0 | 2.14× faster |
| left shift | 1,024 elements | 518.1 | 242.1 | 2.14× faster |
| integer operator.remainder | 3 elements, int64 | 261.1 | 122.0 | 2.14× faster |
| invert | 3 elements | 213.0 | 99.4 | 2.14× faster |
| bitwise invert | 3 elements | 213.7 | 99.6 | 2.15× faster |
| integer not equal | 3 elements, int64 | 252.2 | 117.5 | 2.15× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 470.0 | 2.15× faster |
| less equal | 3 elements | 247.4 | 115.1 | 2.15× faster |
| integer operator.greater equal | 3 elements, int64 | 262.4 | 122.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 264.2 | 122.8 | 2.15× faster |
| greater | 3 elements | 260.1 | 120.8 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| not equal | 3 elements | 252.3 | 117.0 | 2.16× faster |
| operator.floordiv | 3 elements | 265.8 | 122.9 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| sign | 3 elements | 220.2 | 101.5 | 2.17× faster |
| less | 3 elements | 255.1 | 117.5 | 2.17× faster |
| positive | 3 elements | 221.4 | 101.8 | 2.17× faster |
| copysign | 1,024 elements | 709.5 | 325.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 228.4 | 104.4 | 2.19× faster |
| integer operator.less equal | 3 elements, int64 | 263.5 | 120.3 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| operator.left shift | 1,024 elements | 549.0 | 249.1 | 2.20× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 580.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 24,773.5 | 11,189.0 | 2.21× faster |
| operator.xor | 3 elements | 269.2 | 121.4 | 2.22× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.0 | 4,965.0 | 2.22× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: tobytes order | 512 × 3, float64 | 780.0 | 350.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,400.0 | 2.23× faster |
| integer absolute | 3 elements, int64 | 227.2 | 101.6 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| Output reuse: arccos | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| copysign | 3 elements | 259.5 | 116.0 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.7 | 120.5 | 2.24× faster |
| maximum | 3 elements | 258.0 | 114.8 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 262.7 | 116.5 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 467.7 | 207.3 | 2.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 995.0 | 440.0 | 2.26× faster |
| sqrt | 3 elements | 212.0 | 93.6 | 2.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 4,800.0 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 265.5 | 116.8 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 204.0 | 89.5 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,950.0 | 4,800.0 | 2.28× faster |
| integer abs | 3 elements, int64 | 231.4 | 101.3 | 2.28× faster |
| atleast 2d | 1,024 elements | 377.0 | 165.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,750.0 | 4,700.0 | 2.29× faster |
| frombuffer | 3 elements | 221.0 | 96.5 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 266.4 | 116.3 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,200.0 | 2.29× faster |
| divmod | 1,024 elements | 5,218.9 | 2,271.6 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 460.2 | 200.3 | 2.30× faster |
| atleast 2d | 3 elements | 377.0 | 164.0 | 2.30× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,650.0 | 5,500.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 5,300.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.equal | 3 elements, int64 | 266.8 | 115.5 | 2.31× faster |
| operator.right shift | 1,024 elements | 591.5 | 256.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| negative | 3 elements | 221.4 | 95.7 | 2.31× faster |
| pow | 1,024 elements | 6,818.8 | 2,946.9 | 2.31× faster |
| invert | 1,024 elements | 450.6 | 194.7 | 2.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| operator.left shift | 3 elements | 287.4 | 124.0 | 2.32× faster |
| arange | 3 elements | 272.2 | 117.2 | 2.32× faster |
| atleast 1d | 3 elements | 209.5 | 90.0 | 2.33× faster |
| reshape | 1,024 elements | 502.0 | 215.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 5,400.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,199.5 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 219.0 | 93.8 | 2.33× faster |
| absolute | 3 elements | 217.2 | 93.0 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 464.6 | 198.9 | 2.34× faster |
| abs | 3 elements | 217.3 | 93.0 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 454.2 | 194.3 | 2.34× faster |
| 2D vector unary plus | pre-existing rows | 245.0 | 104.7 | 2.34× faster |
| frombuffer | 1,024 elements | 221.5 | 94.5 | 2.34× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 260.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.6 | 121.1 | 2.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,200.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,650.0 | 700.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| power | 1,024 elements | 7,242.2 | 3,062.6 | 2.36× faster |
| 3D vector unary plus | pre-existing rows | 236.1 | 99.8 | 2.37× faster |
| floor | 3 elements | 217.7 | 92.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 234.1 | 98.7 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 222.0 | 93.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 444.6 | 186.9 | 2.38× faster |
| Array method: max | 3 elements | 359.6 | 151.1 | 2.38× faster |
| bitwise not | 1,024 elements | 468.4 | 196.8 | 2.38× faster |
| result type | 3 elements | 164.6 | 69.1 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 2,840.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| operator.divmod | 1,024 elements | 2,001.5 | 839.2 | 2.39× faster |
| arccos | 1,024 elements | 4,372.9 | 1,832.6 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 234.9 | 98.3 | 2.39× faster |
| power | 3 elements | 258.9 | 108.2 | 2.39× faster |
| result type | 1,024 elements | 165.4 | 69.1 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| operator.floordiv | 1,024 elements | 1,207.0 | 501.7 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 480.8 | 199.6 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 220.0 | 2.41× faster |
| column stack | 3 elements | 1,169.0 | 485.0 | 2.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Array method: min | 3 elements | 364.6 | 150.8 | 2.42× faster |
| hypot | 1,024 elements | 4,270.8 | 1,764.4 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| searchsorted | 1,024 elements | 9,106.0 | 3,760.0 | 2.42× faster |
| diag | 32 elements | 953.5 | 393.5 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,625.0 | 670.0 | 2.43× faster |
| unravel index | 3 elements | 512.0 | 211.0 | 2.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,045.0 | 430.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| integer divmod | 1,024 elements, int64 | 1,905.8 | 782.7 | 2.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,100.0 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 244.9 | 100.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,800.0 | 3,200.0 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 450.0 | 2.44× faster |
| ceil | 3 elements | 232.2 | 94.9 | 2.45× faster |
| Arguments: unique equal nan | 512 elements | 7,000.0 | 2,860.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| pow | 3 elements | 264.5 | 107.9 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,199.5 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D vector negation | pre-existing rows | 241.8 | 98.1 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 236.4 | 95.8 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,150.0 | 4,100.0 | 2.48× faster |
| add | 3 elements | 244.0 | 98.3 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 457.0 | 183.7 | 2.49× faster |
| vstack | 3 elements | 1,272.0 | 509.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,100.0 | 2.51× faster |
| around.decimals | 3 elements | 1,600.5 | 637.0 | 2.51× faster |
| nonzero | 3 elements | 418.5 | 166.5 | 2.51× faster |
| bool | scalar 3 | 186.0 | 74.0 | 2.51× faster |
| bool | scalar 1,024 | 184.5 | 73.0 | 2.53× faster |
| integer floor divide | 1,024 elements, int64 | 1,243.2 | 491.3 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,500.0 | 2.53× faster |
| full | 1,024 elements | 715.0 | 282.0 | 2.54× faster |
| unravel index | 1,024 elements | 1,794.5 | 707.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,450.0 | 4,500.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| Array method: prod | 3 elements | 446.0 | 175.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,080.0 | 6,700.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| log2 | 1,024 elements | 3,660.0 | 1,432.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 251.6 | 98.4 | 2.56× faster |
| shape | 1,024 elements | 183.0 | 71.5 | 2.56× faster |
| array equal | 1,024 elements | 1,175.0 | 459.0 | 2.56× faster |
| around.decimals | 1,024 elements | 2,209.0 | 862.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,105.0 | 1,600.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,000.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| shape | 3 elements | 183.5 | 71.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 850.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 490.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 320.0 | 2.59× faster |
| diag | 3 elements | 753.5 | 290.5 | 2.59× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,750.0 | 1,060.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,250.0 | 3,950.0 | 2.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 2,140.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: log | 512 × 3, float64 | 5,565.0 | 2,140.0 | 2.60× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 440.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,199.5 | 3,900.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 3,900.0 | 2.62× faster |
| multiply | 3 elements | 244.1 | 93.1 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 690.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,230.0 | 2.62× faster |
| round.decimals | 3 elements | 1,648.5 | 628.0 | 2.62× faster |
| divmod | 3 elements | 544.9 | 207.3 | 2.63× faster |
| cos | 1,024 elements | 4,254.4 | 1,616.7 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 470.0 | 2.64× faster |
| diagonal | 1 × 3 | 501.5 | 190.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,250.0 | 2.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.5 | 107.0 | 2.64× faster |
| round.decimals | 1,024 elements | 2,267.0 | 857.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 375.7 | 141.6 | 2.65× faster |
| diagonal | 32 × 32 | 504.5 | 190.0 | 2.66× faster |
| eye | 32 × 32 | 1,009.0 | 379.5 | 2.66× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 860.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| in-place bitwise and | 3 elements | 800.0 | 300.0 | 2.67× faster |
| transpose | 1 × 3 | 307.0 | 115.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 685.0 | 2.67× faster |
| subtract | 3 elements | 247.1 | 92.3 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,800.0 | 4,400.0 | 2.68× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 440.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,800.0 | 2.68× faster |
| reshape | 3 elements | 523.5 | 195.0 | 2.68× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| sinh | 1,024 elements | 6,536.0 | 2,429.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| logical xor | 1,024 elements | 853.9 | 316.9 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,100.0 | 3,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| transpose | 16 × 64 | 310.5 | 115.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,960.0 | 725.0 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 880.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| ones | 1,024 elements | 778.4 | 287.5 | 2.71× faster |
| arctan2 | 1,024 elements | 8,449.6 | 3,114.5 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 810.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,600.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,600.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,350.0 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| sin | 1,024 elements | 4,131.8 | 1,499.7 | 2.76× faster |
| eye | 2 × 2 | 750.5 | 271.5 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 285.0 | 2.77× faster |
| Output reuse: clip | 8 × 3, float64 | 1,400.0 | 505.0 | 2.77× faster |
| full like | 1,024 elements | 857.0 | 309.0 | 2.77× faster |
| Output reuse: stack | 8 × 3, float64 | 1,665.0 | 600.0 | 2.77× faster |
| Arguments: interp period | 512 elements | 9,360.0 | 3,370.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Array method: any | 3 elements | 726.5 | 261.5 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,700.0 | 2.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 165.0 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,990.0 | 1,430.0 | 2.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.3 | 95.4 | 2.80× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 280.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,100.0 | 2.80× faster |
| flip | 3 elements | 344.0 | 122.5 | 2.81× faster |
| outer | 1,024 elements | 6,549.5 | 2,330.5 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 290.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,950.0 | 4,250.0 | 2.81× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 810.0 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,550.0 | 4,100.0 | 2.82× faster |
| log | 1,024 elements | 3,928.0 | 1,388.0 | 2.83× faster |
| normalize | 1,024 elements | 1,920.2 | 678.4 | 2.83× faster |
| nanmax | 1,024 elements, finite/NaN | 1,746.5 | 616.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 900.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,049.5 | 4,600.0 | 2.84× faster |
| stack | 1,024 elements | 1,773.0 | 624.2 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| count nonzero | 3 elements | 225.0 | 79.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,400.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,400.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| flip | 1,024 elements | 348.0 | 121.5 | 2.86× faster |
| Array method: sum | 1,024 elements | 510.9 | 178.2 | 2.87× faster |
| nanmin | 1,024 elements, finite/NaN | 1,771.0 | 616.5 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 490.0 | 170.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,550.0 | 2.89× faster |
| sort | 3 elements, non-monotonic | 568.5 | 196.5 | 2.89× faster |
| 2D vector addition | pre-existing rows | 271.7 | 93.9 | 2.89× faster |
| 3D vector subtraction | pre-existing rows | 267.7 | 92.5 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| all | 1,024 elements | 1,314.4 | 452.1 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,400.0 | 2.91× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 490.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 4,450.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D vector subtraction | pre-existing rows | 267.2 | 91.3 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 350.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| trace | 32 × 32 | 757.0 | 257.0 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,250.0 | 2,800.0 | 2.95× faster |
| int64 | scalar 1,024 | 214.0 | 72.5 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 3D vector addition | pre-existing rows | 280.6 | 94.8 | 2.96× faster |
| intp | scalar 3 | 212.0 | 71.5 | 2.97× faster |
| array equiv | 3 elements | 1,100.0 | 370.5 | 2.97× faster |
| Output reuse: left shift | 8 × 3, int64 | 505.0 | 170.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| int64 | scalar 3 | 214.5 | 72.0 | 2.98× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,160.0 | 725.0 | 2.98× faster |
| arange | 1,024 elements | 629.1 | 210.5 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| intp | scalar 1,024 | 216.0 | 72.0 | 3.00× faster |
| squeeze | 1 × 3 | 228.5 | 76.0 | 3.01× faster |
| ix  | 1,024 elements | 1,654.2 | 549.3 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,150.0 | 3.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 165.0 | 3.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 600.0 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| Array protocol: iter | 3 int64 elements | 441.6 | 145.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 950.0 | 3.05× faster |
| fliplr | 1,024 elements | 276.0 | 90.0 | 3.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,500.1 | 488.9 | 3.07× faster |
| positive | 1,024 elements | 612.4 | 199.2 | 3.07× faster |
| integer pow | 1,024 elements, int64 | 1,493.5 | 485.8 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.4 | 434.3 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| integer power | 1,024 elements, int64 | 1,493.6 | 484.3 | 3.08× faster |
| trace | 1 × 3 | 761.0 | 246.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,055.0 | 340.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| fliplr | 3 elements | 280.0 | 90.0 | 3.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.5 | 89.8 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,260.0 | 725.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,000.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 5,000.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| argmax | 1,024 elements | 1,037.5 | 329.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 310.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| stack | 3 elements | 1,297.6 | 409.4 | 3.17× faster |
| frombuffer.offset | 3 elements | 414.0 | 130.5 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| array equal | 3 elements | 930.0 | 292.0 | 3.18× faster |
| matmul | 3 elements | 450.5 | 141.4 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 416.5 | 130.5 | 3.19× faster |
| Array protocol: repr | 1,024 int64 elements | 18,404.0 | 5,758.5 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,250.0 | 3.20× faster |
| random.randint | 1,024 elements | 8,764.0 | 2,733.5 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,800.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,800.0 | 3.21× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 511.0 | 158.6 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.9 | 157.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,800.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,000.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 850.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,020.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,950.0 | 4,900.0 | 3.26× faster |
| flatnonzero | 3 elements | 753.0 | 231.0 | 3.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 640.0 | 3.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 590.0 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 660.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,245.0 | 380.0 | 3.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 545.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| broadcast arrays | 1,024 elements | 904.5 | 274.5 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,671.5 | 507.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| diff | 1,024 elements | 1,618.0 | 490.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 4,800.0 | 3.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| Array method: sum | 3 elements | 356.7 | 107.4 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,399.4 | 1,317.2 | 3.34× faster |
| Array method: any | 1,024 elements | 869.5 | 260.0 | 3.34× faster |
| integer remainder | 1,024 elements, int64 | 1,690.1 | 505.3 | 3.34× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,205.0 | 360.0 | 3.35× faster |
| ix  | 3 elements | 1,650.5 | 492.7 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,445.0 | 2,220.0 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.4 | 152.4 | 3.36× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 2,375.0 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 610.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,060.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.8 | 158.7 | 3.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 305.0 | 3.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,637.5 | 484.0 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,631.3 | 482.0 | 3.38× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.2 | 151.9 | 3.39× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 280.0 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 518.4 | 152.5 | 3.40× faster |
| isneginf | 1,024 elements | 1,293.5 | 380.5 | 3.40× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.6 | 153.7 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.4 | 150.7 | 3.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,985.0 | 4,970.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Output reuse: cos | 512 × 3, float64 | 8,635.0 | 2,520.0 | 3.43× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,630.0 | 3.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,085.0 | 4,980.0 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.5 | 149.0 | 3.43× faster |
| log10 | 1,024 elements | 5,285.0 | 1,539.0 | 3.43× faster |
| diff | 3 elements | 1,369.0 | 398.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| random.rand | 3 elements | 441.0 | 128.0 | 3.45× faster |
| integer operator.matmul | 3 elements, int64 | 462.1 | 133.9 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 515.3 | 149.2 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: std correction | 512 × 3, float64 | 17,105.0 | 4,950.0 | 3.46× faster |
| Output reuse: sum | 512 × 3, float64 | 6,230.0 | 1,800.0 | 3.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.8 | 148.7 | 3.47× faster |
| moveaxis | 16 × 64 | 2,048.0 | 589.0 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 520.0 | 3.48× faster |
| integer divide | 3 elements, int64 | 505.9 | 145.1 | 3.49× faster |
| moveaxis | 1 × 3 | 2,048.5 | 587.0 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 530.0 | 151.8 | 3.49× faster |
| Output reuse: std | 512 × 3, float64 | 17,065.0 | 4,880.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| broadcast arrays | 3 elements | 957.0 | 272.5 | 3.51× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.7 | 152.2 | 3.52× faster |
| integer true divide | 3 elements, int64 | 511.8 | 145.2 | 3.52× faster |
| mod | 1,024 elements | 5,124.2 | 1,452.5 | 3.53× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.0 | 260.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,851.5 | 2,208.5 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.9 | 149.0 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,205.0 | 620.0 | 3.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.6 | 149.5 | 3.57× faster |
| squared distance | 1,024 elements | 1,249.7 | 349.7 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 563.6 | 157.6 | 3.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 480.0 | 3.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 380.0 | 3.61× faster |
| where | 3 elements | 484.2 | 134.3 | 3.61× faster |
| identity | 32 × 32 | 1,427.5 | 395.5 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 4,500.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| where | 1,024 elements | 1,059.1 | 291.8 | 3.63× faster |
| rollaxis | 1 × 3 | 497.5 | 137.0 | 3.63× faster |
| ones like | 1,024 elements | 1,040.5 | 286.5 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| nonzero | 1,024 elements | 2,437.5 | 669.0 | 3.64× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,965.0 | 1,910.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| flatnonzero | 1,024 elements | 2,668.0 | 727.5 | 3.67× faster |
| rollaxis | 16 × 64 | 504.0 | 137.0 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,100.0 | 3.68× faster |
| hstack | 1,024 elements | 1,357.9 | 368.0 | 3.69× faster |
| ravel multi index | 3 elements | 625.5 | 169.5 | 3.69× faster |
| remainder | 1,024 elements | 5,112.6 | 1,382.9 | 3.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,000.0 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,100.0 | 3.73× faster |
| linspace: dtype=int64 | 512 samples | 3,995.0 | 1,070.0 | 3.73× faster |
| vecdot | 3 elements | 424.0 | 113.5 | 3.74× faster |
| take | 3 elements | 678.5 | 181.5 | 3.74× faster |
| fromiter | 1,024 elements | 13,446.0 | 3,595.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 960.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.5 | 115.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 878.5 | 234.0 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 820.0 | 3.76× faster |
| Arguments: searchsorted right | 8 elements | 770.0 | 205.0 | 3.76× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 370.0 | 3.76× faster |
| integer operator.true divide | 3 elements, int64 | 553.4 | 147.1 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,260.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| identity | 2 × 2 | 1,113.5 | 294.5 | 3.78× faster |
| 2D vector addition | existing row, tuple as left operand | 435.4 | 114.6 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.4 | 116.0 | 3.81× faster |
| degrees | 1,024 elements | 1,194.3 | 313.7 | 3.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,310.0 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,315.0 | 3.84× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 580.0 | 3.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,050.0 | 3.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 850.0 | 220.0 | 3.86× faster |
| radians | 1,024 elements | 1,190.2 | 307.8 | 3.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.8 | 110.2 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.6 | 115.7 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 436.6 | 112.6 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 450.0 | 3.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 445.5 | 114.4 | 3.89× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.1 | 113.2 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| deg2rad | 1,024 elements | 1,205.7 | 309.1 | 3.90× faster |
| isposinf | 1,024 elements | 1,411.5 | 361.0 | 3.91× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,950.0 | 1,010.0 | 3.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,335.0 | 340.0 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| broadcast shapes | 3 elements | 924.0 | 234.0 | 3.95× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,100.0 | 3.95× faster |
| Array protocol: iter | 1,024 int64 elements | 22,731.5 | 5,744.3 | 3.96× faster |
| linalg.norm | 1,024 elements | 1,247.2 | 314.8 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 461.9 | 116.3 | 3.97× faster |
| matmul | 1,024 elements | 879.5 | 221.1 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 450.6 | 113.2 | 3.98× faster |
| 3D vector addition | existing row, tuple as left operand | 459.7 | 115.2 | 3.99× faster |
| 2D vector subtraction | existing row, tuple as left operand | 460.2 | 115.2 | 3.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 750.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 458.0 | 114.2 | 4.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 890.0 | 4.01× faster |
| Array method: all | 3 elements | 624.9 | 155.6 | 4.02× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.0 | 1,080.0 | 4.03× faster |
| repeat | 1,024 elements | 1,955.0 | 484.5 | 4.04× faster |
| 3D vector addition | existing row, tuple as right operand | 461.5 | 114.3 | 4.04× faster |
| rad2deg | 1,024 elements | 1,205.7 | 298.5 | 4.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| 2D vector addition | existing row, tuple as right operand | 459.8 | 113.5 | 4.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,160.0 | 1,020.0 | 4.08× faster |
| zeros like: dtype=float | 8 elements | 775.0 | 190.0 | 4.08× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 370.0 | 4.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 470.3 | 114.9 | 4.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,000.0 | 4.10× faster |
| expand dims | 1,024 elements | 1,181.5 | 288.0 | 4.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,480.0 | 2,310.0 | 4.10× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 190.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: mean | 512 × 3, float64 | 7,405.0 | 1,800.0 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,840.0 | 7,010.0 | 4.11× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| expand dims | 3 elements | 1,187.0 | 288.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| broadcast to | 1,024 elements | 1,596.5 | 384.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| ptp | 1,024 elements | 1,585.0 | 379.0 | 4.18× faster |
| full like | 3 elements | 605.5 | 144.5 | 4.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,240.0 | 1,250.0 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 350.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,344.9 | 6,970.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,775.0 | 420.0 | 4.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 670.0 | 4.25× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,368.5 | 5,012.1 | 4.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| broadcast to | 3 elements | 1,646.5 | 384.0 | 4.29× faster |
| bincount | 1,024 elements | 1,253.0 | 292.0 | 4.29× faster |
| in-place mod | 1,024 elements | 2,150.0 | 500.0 | 4.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,325.0 | 6,115.0 | 4.30× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 450.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 1,100.0 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| full | 3 elements | 491.5 | 113.5 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 180.0 | 4.33× faster |
| array split | 1,024 elements | 4,397.5 | 1,013.5 | 4.34× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 170.0 | 4.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,655.0 | 3,820.0 | 4.36× faster |
| cumsum | 1,024 elements | 4,439.5 | 1,015.5 | 4.37× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,545.0 | 580.0 | 4.39× faster |
| distance | 1,024 elements | 1,701.4 | 387.7 | 4.39× faster |
| round | 1,024 elements | 847.0 | 193.0 | 4.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 530.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| unique: return index | 512 elements | 9,110.0 | 2,070.0 | 4.40× faster |
| clip | 1,024 elements | 1,617.3 | 366.7 | 4.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.0 | 1,170.0 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 2,845.0 | 640.0 | 4.45× faster |
| Output reuse: amax | 512 × 3, float64 | 8,945.0 | 2,010.0 | 4.45× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,000.0 | 6,060.0 | 4.46× faster |
| Arguments: var correction | 512 × 3, float64 | 16,630.0 | 3,730.0 | 4.46× faster |
| meshgrid | two 3-element vectors | 7,155.0 | 1,604.5 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,530.0 | 1,010.0 | 4.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| operator.matmul | 3 elements | 447.5 | 99.0 | 4.52× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.0 | 1,050.0 | 4.53× faster |
| vecdot | 1,024 elements | 850.5 | 187.5 | 4.54× faster |
| dot | 3 elements | 348.1 | 76.7 | 4.54× faster |
| split | 1,024 elements | 5,216.0 | 1,149.0 | 4.54× faster |
| array split | 3 elements | 3,897.5 | 857.0 | 4.55× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 400.0 | 4.55× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,590.0 | 3,640.0 | 4.56× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,030.0 | 4.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 275.0 | 4.58× faster |
| array | 1,024 elements | 18,733.0 | 4,059.1 | 4.62× faster |
| 2D vector cross product | pre-existing rows | 335.2 | 72.5 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,150.0 | 2,400.0 | 4.65× faster |
| split | 3 elements | 4,618.0 | 990.0 | 4.66× faster |
| around | 1,024 elements | 973.5 | 208.5 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| interp.unordered | 3 elements | 560.5 | 118.5 | 4.73× faster |
| interp | 3 elements | 557.0 | 117.5 | 4.74× faster |
| argwhere | 1,024 elements | 3,510.5 | 739.6 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,000.0 | 4.75× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 200.0 | 4.75× faster |
| Output reuse: var | 512 × 3, float64 | 17,040.0 | 3,580.0 | 4.76× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,480.0 | 520.0 | 4.77× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 480.0 | 4.77× faster |
| interp | 1,024 elements | 3,330.0 | 697.5 | 4.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,705.0 | 985.0 | 4.78× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 200.0 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 420.0 | 4.81× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,740.0 | 360.0 | 4.83× faster |
| Array method: mean | 1,024 elements | 1,521.5 | 314.0 | 4.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 480.0 | 4.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| operator.matmul | 1,024 elements | 881.5 | 180.5 | 4.88× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,980.0 | 609.9 | 4.89× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,449.5 | 500.0 | 4.90× faster |
| 3D vector dot product | pre-existing rows | 361.9 | 73.7 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| prod | 1,024 elements | 2,225.5 | 451.5 | 4.93× faster |
| inner | 3 elements | 449.0 | 91.0 | 4.93× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 520.0 | 4.96× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,840.0 | 370.0 | 4.97× faster |
| 2D vector dot product | pre-existing rows | 365.3 | 72.7 | 5.02× faster |
| inner | 1,024 elements | 889.5 | 177.0 | 5.03× faster |
| dot | 1,024 elements | 829.0 | 164.9 | 5.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 705.0 | 5.09× faster |
| repeat | 3 elements | 752.0 | 147.0 | 5.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 205.0 | 5.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 640.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: logical and | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| std | 1,024 elements | 5,916.5 | 1,141.0 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Array method: mean | 3 elements | 1,382.0 | 265.5 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,880.0 | 360.0 | 5.22× faster |
| 2D vector squared length | pre-existing rows | 383.8 | 73.2 | 5.24× faster |
| 3D vector squared length | pre-existing rows | 382.0 | 72.5 | 5.27× faster |
| squared length | 1,024 elements | 815.6 | 154.5 | 5.28× faster |
| amax | 1,024 elements | 1,029.8 | 194.9 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,905.0 | 360.0 | 5.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,730.0 | 510.0 | 5.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| determinant | 32 × 32 | 6,309.1 | 1,173.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| hstack | 3 elements | 904.3 | 166.4 | 5.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 280.0 | 5.46× faster |
| Arguments: unique options | 512 elements | 16,660.0 | 3,045.0 | 5.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| amin | 1,024 elements | 1,079.4 | 195.3 | 5.53× faster |
| argmin | 1,024 elements | 1,050.5 | 189.5 | 5.54× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,480.0 | 1,710.0 | 5.54× faster |
| squared length | 3 elements | 407.3 | 73.4 | 5.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 450.0 | 5.56× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,678.5 | 654.5 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| diagflat | 32 elements | 2,553.0 | 452.0 | 5.65× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| Array protocol: contains | 1,024 int64 elements | 1,181.7 | 207.1 | 5.71× faster |
| isclose | 1,024 elements | 10,204.5 | 1,780.5 | 5.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,725.0 | 300.0 | 5.75× faster |
| linalg.det | 32 × 32 | 6,743.6 | 1,171.8 | 5.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 865.0 | 150.0 | 5.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,335.0 | 230.0 | 5.80× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,845.0 | 490.0 | 5.81× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,960.0 | 2,890.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,439.9 | 1,750.0 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,175.0 | 1,705.0 | 5.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 450.0 | 5.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,130.0 | 1,690.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 185.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,040.0 | 340.0 | 6.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,895.0 | 480.0 | 6.03× faster |
| argmax | 3 elements | 770.5 | 127.5 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| ones | 3 elements | 567.5 | 93.4 | 6.08× faster |
| argmin | 3 elements | 768.5 | 125.0 | 6.15× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,294.9 | 1,180.0 | 6.18× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 440.0 | 6.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,490.0 | 240.0 | 6.21× faster |
| around | 3 elements | 748.5 | 120.5 | 6.21× faster |
| random.uniform | 3 elements | 1,121.5 | 179.5 | 6.25× faster |
| Output reuse: amin | 512 × 3, float64 | 8,925.0 | 1,420.0 | 6.29× faster |
| outer | 3 elements | 1,149.0 | 181.5 | 6.33× faster |
| zeros like | 1,024 elements | 964.4 | 151.4 | 6.37× faster |
| unique: return index | 8 elements | 2,995.0 | 470.0 | 6.37× faster |
| tile | 1,024 elements | 2,221.0 | 347.5 | 6.39× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,515.0 | 1,325.0 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,239.9 | 4,059.9 | 6.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,310.0 | 4,050.0 | 6.50× faster |
| diagflat | 3 elements | 2,306.0 | 353.0 | 6.53× faster |
| searchsorted | 3 elements | 631.0 | 96.5 | 6.54× faster |
| ones like | 3 elements | 781.5 | 119.0 | 6.57× faster |
| linspace: dtype=float64 | 8 samples | 2,890.0 | 440.0 | 6.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 1,900.0 | 6.58× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,450.0 | 2,500.0 | 6.58× faster |
| linspace | 1,024 elements | 3,140.3 | 476.1 | 6.60× faster |
| argsort | 3 elements, non-monotonic | 897.5 | 135.0 | 6.65× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 490.0 | 6.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,975.0 | 4,030.0 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,200.0 | 925.0 | 6.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,289.9 | 4,310.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| sum | 1,024 elements | 1,174.6 | 172.6 | 6.81× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 260.0 | 6.81× faster |
| round | 3 elements | 663.7 | 97.1 | 6.84× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 450.0 | 6.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| allclose | 1,024 elements | 11,464.0 | 1,655.5 | 6.92× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 380.0 | 6.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,335.0 | 190.0 | 7.03× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 250.0 | 7.08× faster |
| zeros like | 3 elements | 710.2 | 100.1 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 150.0 | 7.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 1,000.0 | 7.15× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 340.0 | 7.18× faster |
| ptp | 3 elements | 1,421.0 | 198.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: interp period | 8 elements | 6,140.0 | 850.0 | 7.22× faster |
| any | 3 elements | 1,192.0 | 165.0 | 7.22× faster |
| cumsum | 3 elements | 1,012.5 | 139.5 | 7.26× faster |
| interp.unordered | 1,024 elements | 43,836.9 | 5,975.0 | 7.34× faster |
| isneginf | 3 elements | 970.5 | 131.0 | 7.41× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,320.0 | 445.0 | 7.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,600.0 | 7.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,440.0 | 190.0 | 7.58× faster |
| prod | 3 elements | 967.0 | 127.5 | 7.58× faster |
| nansum | 1,024 elements, finite/NaN | 4,398.0 | 565.5 | 7.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,035.0 | 3,410.0 | 7.93× faster |
| squared distance | 3 elements | 611.7 | 76.5 | 8.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,844.9 | 3,480.0 | 8.00× faster |
| indices | 2 × 2 | 1,690.5 | 210.5 | 8.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,124.9 | 3,480.0 | 8.08× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,900.0 | 235.0 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 850.0 | 8.12× faster |
| sum | 3 elements | 948.7 | 115.8 | 8.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,269.9 | 3,450.0 | 8.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 900.0 | 8.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 900.0 | 8.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,900.0 | 230.0 | 8.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.0 | 1,620.0 | 8.28× faster |
| 2D vector squared distance | pre-existing rows | 608.4 | 73.4 | 8.29× faster |
| amax | 3 elements | 906.0 | 109.1 | 8.30× faster |
| isposinf | 3 elements | 1,028.5 | 123.5 | 8.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 900.0 | 8.33× faster |
| any | 1,024 elements | 1,383.0 | 165.0 | 8.38× faster |
| cumprod | 3 elements | 968.0 | 115.4 | 8.39× faster |
| 3D vector squared distance | pre-existing rows | 613.3 | 72.9 | 8.41× faster |
| amin | 3 elements | 956.0 | 113.1 | 8.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 850.0 | 8.59× faster |
| fabs | 1,024 elements | 2,197.5 | 255.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| mean | 1,024 elements | 1,894.5 | 218.0 | 8.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 209.9 | 8.72× faster |
| interp.periodic | 3 elements | 5,698.0 | 653.0 | 8.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| cross | 1,024 × 3 | 16,212.5 | 1,803.4 | 8.99× faster |
| 2D vector length (norm) | pre-existing rows | 760.7 | 84.4 | 9.01× faster |
| clip | 3 elements | 1,319.7 | 146.2 | 9.03× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 180.0 | 9.11× faster |
| 3D vector length (norm) | pre-existing rows | 733.1 | 80.4 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| linalg.norm | 3 elements | 767.6 | 83.0 | 9.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,329.9 | 250.0 | 9.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| distance | 3 elements | 1,036.9 | 109.6 | 9.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 650.0 | 9.69× faster |
| roll | 1,024 elements | 4,845.0 | 499.0 | 9.71× faster |
| 2D vector distance | pre-existing rows | 1,018.5 | 103.7 | 9.82× faster |
| Output reuse: any | 512 × 3, float64 | 5,175.0 | 520.0 | 9.95× faster |
| Output reuse: mean | 8 × 3, float64 | 2,510.0 | 250.0 | 10.04× faster |
| all | 3 elements | 1,179.0 | 116.7 | 10.10× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,460.0 | 830.0 | 10.19× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,150.0 | 600.0 | 10.25× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,625.0 | 1,879.0 | 10.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,350.0 | 700.0 | 10.50× faster |
| 3D vector distance | pre-existing rows | 1,095.5 | 104.3 | 10.50× faster |
| mean | 3 elements | 1,634.0 | 155.5 | 10.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| nansum | 3 elements, finite/NaN | 2,340.5 | 221.0 | 10.59× faster |
| linalg.det | 3 × 3 | 1,481.0 | 136.1 | 10.88× faster |
| Output reuse: all | 512 × 3, float64 | 5,295.0 | 479.9 | 11.03× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 475.0 | 11.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| Output reuse: std | 8 × 3, float64 | 5,545.0 | 500.0 | 11.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,235.0 | 290.0 | 11.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,654.0 | 1,644.0 | 11.35× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,310.0 | 1,080.0 | 11.40× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| determinant | 3 × 3 | 1,482.7 | 129.3 | 11.47× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,955.0 | 250.0 | 11.82× faster |
| random.randint | 3 elements | 2,776.5 | 226.5 | 12.26× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,899.9 | 2,110.0 | 12.27× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,904.9 | 2,100.0 | 12.34× faster |
| normalize | 3 elements | 1,196.9 | 96.4 | 12.42× faster |
| linspace | 3 elements | 2,461.7 | 198.0 | 12.43× faster |
| unique: return counts | 8 elements | 5,130.0 | 410.0 | 12.51× faster |
| 2D vector normalization | pre-existing rows | 1,171.9 | 92.2 | 12.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,285.0 | 2,060.0 | 12.76× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,310.0 | 2,060.0 | 12.77× faster |
| Arguments: unique equal nan | 8 elements | 5,250.0 | 410.0 | 12.80× faster |
| 3D vector normalization | pre-existing rows | 1,190.0 | 92.7 | 12.84× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,240.0 | 2,170.0 | 13.01× faster |
| argwhere | 3 elements | 1,536.1 | 116.5 | 13.19× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,650.0 | 580.0 | 13.19× faster |
| roll | 3 elements | 4,245.0 | 317.5 | 13.37× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,749.9 | 2,130.0 | 13.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,865.0 | 570.0 | 13.80× faster |
| tile | 3 elements | 1,990.0 | 144.0 | 13.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,395.0 | 2,180.0 | 13.94× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,794.9 | 630.0 | 13.96× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 380.0 | 14.16× faster |
| nanmax | 3 elements, finite/NaN | 1,653.5 | 113.0 | 14.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,720.0 | 390.0 | 14.67× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,665.0 | 2,130.0 | 14.87× faster |
| nanmin | 3 elements, finite/NaN | 1,677.5 | 111.5 | 15.04× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,055.0 | 1,590.0 | 15.13× faster |
| Arguments: unique options | 8 elements | 9,340.0 | 615.0 | 15.19× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,224.9 | 1,590.0 | 15.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,020.0 | 390.0 | 15.44× faster |
| Array protocol: contains | 3 int64 elements | 1,012.5 | 65.1 | 15.55× faster |
| Arguments: std correction | 8 × 3, float64 | 5,655.0 | 360.0 | 15.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,969.9 | 1,560.0 | 16.01× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,830.0 | 1,550.0 | 16.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,905.0 | 360.0 | 16.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,660.0 | 340.0 | 16.65× faster |
| unique | 1,024 elements | 8,574.8 | 466.4 | 18.39× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,070.0 | 810.0 | 21.07× faster |
| unique | 3 elements | 4,700.0 | 221.0 | 21.27× faster |
| std | 3 elements | 5,143.0 | 232.0 | 22.17× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,554.9 | 730.0 | 28.16× faster |
| isclose | 3 elements | 8,355.5 | 271.5 | 30.78× faster |
| unique: axis=0, return index | 8 × 2 | 15,919.9 | 515.0 | 30.91× faster |
| unique: axis=0, return counts | 512 × 2 | 133,564.8 | 4,290.0 | 31.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,035.0 | 700.0 | 31.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,849.8 | 4,585.0 | 32.25× faster |
| unique: axis=0, return counts | 8 × 2 | 18,025.0 | 530.0 | 34.01× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,984.8 | 5,320.0 | 35.15× faster |
| unique: axis=0, return index | 512 × 2 | 138,614.8 | 3,880.0 | 35.73× faster |
| allclose | 3 elements | 9,467.0 | 153.0 | 61.88× faster |
| 3D vector cross product | pre-existing rows | 10,934.0 | 96.9 | 112.84× faster |
| cross | 3 elements | 11,033.0 | 96.6 | 114.21× faster |
| Array protocol: repr | 3 int64 elements | 13,557.0 | 113.2 | 119.76× faster |
| coplanar | 4 points | 13,418.5 | 51.5 | 260.55× faster |
| coplanar | 1,024 points | 691,183.7 | 978.0 | 706.73× faster |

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
