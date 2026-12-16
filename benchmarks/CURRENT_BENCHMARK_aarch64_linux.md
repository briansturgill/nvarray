# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:47 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.58× faster** · Average nvarray vs NumPy: **4.08× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 140.0 | 150.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 68.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,138.5 | 84,059.5 | 1.01× faster |
| Array method: tolist | 3 elements | 127.7 | 126.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 211.4 | 202.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 15,842.0 | 15,009.5 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 272.8 | 251.6 | 1.08× faster |
| Array method: tobytes | 3 elements | 96.6 | 87.4 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,219.0 | 63,526.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,452.5 | 67,328.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,268.3 | 1,130.2 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 217.5 | 193.0 | 1.13× faster |
| Array method: reshape | 1,024 elements | 166.9 | 147.4 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,198.5 | 50,446.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,398.3 | 1,226.9 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 180.0 | 157.5 | 1.14× faster |
| Array method: transpose | 3 elements | 195.0 | 169.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.0 | 127.5 | 1.18× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,275.0 | 1,070.0 | 1.19× faster |
| zeros | 1,024 elements | 200.8 | 166.3 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: ravel | 3 elements | 118.6 | 92.3 | 1.28× faster |
| empty | 1,024 elements | 148.1 | 114.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 117.6 | 89.9 | 1.31× faster |
| Array method: reshape | 3 elements | 166.8 | 127.2 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| nvarray | 3 elements | 128.7 | 96.3 | 1.34× faster |
| maximum | 1,024 elements | 426.2 | 318.6 | 1.34× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 280.0 | 1.36× faster |
| minimum | 1,024 elements | 429.3 | 315.5 | 1.36× faster |
| nvarray | 1,024 elements | 200.1 | 147.0 | 1.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 685.0 | 500.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,695.0 | 9,870.0 | 1.39× faster |
| count nonzero | 1,024 elements | 508.5 | 365.5 | 1.39× faster |
| zeros | 3 elements | 131.0 | 94.1 | 1.39× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,570.0 | 1.39× faster |
| add | 1,024 elements | 453.9 | 325.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,960.0 | 9,945.0 | 1.40× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,650.0 | 2,580.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,930.0 | 9,810.0 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| empty | 3 elements | 124.6 | 87.2 | 1.43× faster |
| multiply | 1,024 elements | 429.8 | 300.7 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| var | 1,024 elements | 5,608.0 | 3,875.0 | 1.45× faster |
| isinf | 1,024 elements | 364.5 | 251.5 | 1.45× faster |
| random.seed | seed value | 1,382.5 | 951.5 | 1.45× faster |
| sqrt | 1,024 elements | 608.4 | 418.2 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 610.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,749.6 | 1,877.2 | 1.46× faster |
| array | 3 elements | 227.6 | 155.3 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| isnan | 1,024 elements | 368.5 | 250.0 | 1.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,350.0 | 7,000.0 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,805.0 | 5,235.1 | 1.49× faster |
| var | 3 elements | 4,765.5 | 3,192.5 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 330.0 | 220.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| equal | 1,024 elements | 404.4 | 269.2 | 1.50× faster |
| integer greater equal | 1,024 elements, int64 | 401.3 | 266.7 | 1.50× faster |
| Array method: copy | 3 elements | 175.3 | 116.3 | 1.51× faster |
| bincount | 3 elements | 243.5 | 161.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 620.0 | 1.52× faster |
| arcsin | 1,024 elements | 4,103.5 | 2,699.0 | 1.52× faster |
| random.rand | 1,024 elements | 3,729.0 | 2,451.0 | 1.52× faster |
| float64 | scalar 1,024 | 122.5 | 80.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 625.0 | 410.0 | 1.52× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| deg2rad | 3 elements | 213.4 | 139.4 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,660.0 | 1.53× faster |
| radians | 3 elements | 214.1 | 139.7 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 473.2 | 307.7 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 398.8 | 259.3 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| mod | 3 elements | 253.0 | 164.4 | 1.54× faster |
| Array method: all | 1,024 elements | 780.4 | 506.4 | 1.54× faster |
| integer less | 1,024 elements, int64 | 400.6 | 259.8 | 1.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,800.0 | 7,000.0 | 1.54× faster |
| Array method: flatten | 1,024 elements | 324.4 | 210.1 | 1.54× faster |
| arctan | 1,024 elements | 3,441.5 | 2,223.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,150.0 | 3,960.0 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 3,990.0 | 1.55× faster |
| less | 1,024 elements | 403.8 | 259.8 | 1.55× faster |
| less equal | 1,024 elements | 405.7 | 260.9 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| remainder | 3 elements | 257.1 | 164.6 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,400.0 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| greater equal | 1,024 elements | 406.4 | 259.5 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| Array method: flatten | 3 elements | 174.4 | 110.6 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,150.0 | 1.58× faster |
| integer operator.less | 1,024 elements, int64 | 417.5 | 264.6 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 414.2 | 262.5 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 8,100.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,265.0 | 3,330.0 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 445.0 | 280.0 | 1.59× faster |
| round.decimals | 1,024 elements | 2,137.0 | 1,344.5 | 1.59× faster |
| take | 1,024 elements | 1,298.0 | 816.0 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,930.0 | 4,350.0 | 1.59× faster |
| iterable | 3 elements | 112.5 | 70.5 | 1.60× faster |
| iterable | 1,024 elements | 112.5 | 70.5 | 1.60× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 488.0 | 305.8 | 1.60× faster |
| indices | 32 × 32 | 2,379.0 | 1,490.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 770.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,000.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 419.4 | 261.4 | 1.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.4 | 273.7 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.0 | 261.5 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| power | 1,024 elements | 6,846.0 | 4,259.7 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| fmax | 1,024 elements | 451.5 | 280.5 | 1.61× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 310.0 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,620.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 326.1 | 201.9 | 1.62× faster |
| pow | 1,024 elements | 7,186.9 | 4,445.7 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 421.6 | 260.5 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 426.8 | 263.6 | 1.62× faster |
| greater | 1,024 elements | 423.6 | 261.5 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 494.4 | 303.9 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,600.0 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,280.0 | 4,455.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 621.4 | 379.2 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,506.0 | 1,520.9 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| bitwise or | 1,024 elements | 508.0 | 305.4 | 1.66× faster |
| around.decimals | 1,024 elements | 2,198.0 | 1,319.5 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| signbit | 1,024 elements | 336.0 | 201.5 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 432.7 | 259.3 | 1.67× faster |
| floor divide | 3 elements | 256.0 | 153.4 | 1.67× faster |
| trunc | 3 elements | 245.5 | 147.0 | 1.67× faster |
| bitwise and | 1,024 elements | 492.8 | 294.8 | 1.67× faster |
| operator.xor | 1,024 elements | 485.0 | 289.8 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| fmin | 1,024 elements | 468.0 | 278.0 | 1.68× faster |
| Output reuse: rint | 512 × 3, float64 | 455.0 | 270.0 | 1.69× faster |
| isfinite | 1,024 elements | 364.0 | 216.0 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| floor divide | 1,024 elements | 5,156.3 | 3,057.4 | 1.69× faster |
| logical and | 1,024 elements | 752.2 | 445.9 | 1.69× faster |
| divide | 1,024 elements | 457.2 | 270.6 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,800.0 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 646.1 | 382.3 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.2 | 129.4 | 1.69× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,977.0 | 4,117.5 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 10,000.0 | 5,900.0 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| not equal | 1,024 elements | 462.3 | 271.9 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| integer add | 3 elements, int64 | 247.0 | 144.3 | 1.71× faster |
| degrees | 3 elements | 215.1 | 125.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.7 | 297.8 | 1.71× faster |
| fabs | 3 elements | 238.5 | 139.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 498.3 | 290.3 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 3,000.0 | 1.72× faster |
| trunc | 1,024 elements | 384.0 | 223.0 | 1.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 10,000.0 | 5,800.0 | 1.72× faster |
| rad2deg | 3 elements | 217.4 | 125.9 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| fmin | 3 elements | 268.0 | 155.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,245.3 | 2,449.5 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Array method: max | 1,024 elements | 442.8 | 253.3 | 1.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,250.0 | 7,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,075.0 | 1,185.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,650.0 | 5,500.0 | 1.75× faster |
| divide | 3 elements | 239.3 | 136.2 | 1.76× faster |
| true divide | 1,024 elements | 457.1 | 260.0 | 1.76× faster |
| Output reuse: ceil | 512 × 3, float64 | 475.0 | 270.0 | 1.76× faster |
| true divide | 3 elements | 240.2 | 136.5 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| concatenate | 1,024 elements | 694.5 | 393.0 | 1.77× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,950.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 463.9 | 262.1 | 1.77× faster |
| logical or | 1,024 elements | 745.6 | 420.8 | 1.77× faster |
| subtract | 1,024 elements | 425.6 | 239.7 | 1.78× faster |
| fmax | 3 elements | 268.5 | 151.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| ndim | 1,024 elements | 159.5 | 89.5 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| sinh | 3 elements | 247.5 | 138.5 | 1.79× faster |
| ndim | 3 elements | 160.0 | 89.5 | 1.79× faster |
| operator.divmod | 3 elements | 567.6 | 317.4 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,380.0 | 770.0 | 1.79× faster |
| arcsinh | 3 elements | 254.0 | 141.5 | 1.80× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 835.0 | 465.0 | 1.80× faster |
| fromiter | 3 elements | 436.0 | 242.5 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,150.0 | 6,200.0 | 1.80× faster |
| Arguments: take clip | 512 × 3, float64 | 1,925.0 | 1,070.0 | 1.80× faster |
| fmin.different | 1,024 elements | 440.0 | 244.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 6,200.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 325.0 | 1.82× faster |
| rint | 1,024 elements | 390.5 | 215.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 429.1 | 236.0 | 1.82× faster |
| rint | 3 elements | 229.5 | 126.0 | 1.82× faster |
| logical xor | 3 elements | 248.9 | 136.6 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| integer add | 1,024 elements, int64 | 483.2 | 264.9 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,890.0 | 1,030.0 | 1.83× faster |
| integer multiply | 3 elements, int64 | 244.6 | 133.2 | 1.84× faster |
| arctan2 | 3 elements | 258.2 | 140.5 | 1.84× faster |
| integer subtract | 3 elements, int64 | 245.6 | 133.5 | 1.84× faster |
| concatenate | 3 elements | 387.5 | 210.5 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| integer negative | 1,024 elements, int64 | 371.5 | 201.0 | 1.85× faster |
| log10 | 3 elements | 245.0 | 132.5 | 1.85× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,700.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 6,200.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,120.0 | 1.86× faster |
| square | 1,024 elements | 397.0 | 213.5 | 1.86× faster |
| arcsin | 3 elements | 241.0 | 129.5 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,050.0 | 5,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 6,500.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| random.uniform | 1,024 elements | 4,714.5 | 2,517.5 | 1.87× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,230.0 | 3,850.0 | 1.88× faster |
| integer power | 3 elements, int64 | 243.7 | 129.6 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 492.4 | 261.5 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,640.0 | 870.0 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,219.5 | 646.2 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| copy | 1,024 elements | 462.0 | 244.5 | 1.89× faster |
| sign | 1,024 elements | 698.3 | 368.8 | 1.89× faster |
| integer divmod | 3 elements, int64 | 572.7 | 302.3 | 1.89× faster |
| empty like | 3 elements | 224.0 | 118.0 | 1.90× faster |
| abs | 1,024 elements | 387.1 | 203.8 | 1.90× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,195.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| integer true divide | 1,024 elements, int64 | 1,291.1 | 679.4 | 1.90× faster |
| expm1 | 3 elements | 247.5 | 130.0 | 1.90× faster |
| integer maximum | 1,024 elements, int64 | 444.8 | 233.6 | 1.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,420.0 | 1.90× faster |
| log1p | 3 elements | 247.0 | 129.5 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 435.0 | 1.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Array method: astype | 3 elements | 225.4 | 117.8 | 1.91× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 785.0 | 410.0 | 1.91× faster |
| signbit | 3 elements | 237.5 | 124.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| Array method: min | 1,024 elements | 451.3 | 234.9 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| negative | 1,024 elements | 385.8 | 200.5 | 1.92× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| arctan | 3 elements | 242.0 | 125.5 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,650.0 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,238.5 | 641.9 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| left shift | 3 elements | 243.8 | 126.2 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 150.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 800.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| square | 3 elements | 239.5 | 123.5 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| log1p | 1,024 elements | 4,966.0 | 2,552.5 | 1.95× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,700.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 94.0 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.5 | 5,700.0 | 1.96× faster |
| frombuffer.writable | 3 elements | 184.0 | 94.0 | 1.96× faster |
| 3D vector component-wise division | pre-existing rows | 259.8 | 132.7 | 1.96× faster |
| hypot | 3 elements | 243.8 | 124.5 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,950.0 | 6,100.0 | 1.96× faster |
| isinf | 3 elements | 245.0 | 125.0 | 1.96× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| Output reuse: isinf | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 605.0 | 1.97× faster |
| exp | 3 elements | 242.0 | 123.0 | 1.97× faster |
| logical not | 1,024 elements | 707.1 | 358.9 | 1.97× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,900.0 | 1.97× faster |
| logical or | 3 elements | 253.0 | 128.3 | 1.97× faster |
| Output reuse: cos | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| Output reuse: arcsin | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| logical and | 3 elements | 246.8 | 125.0 | 1.97× faster |
| log2 | 3 elements | 246.0 | 124.5 | 1.98× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 210.0 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 241.4 | 122.1 | 1.98× faster |
| Output reuse: sinh | 8 × 3, float64 | 435.0 | 220.0 | 1.98× faster |
| 2D vector component-wise division | pre-existing rows | 258.7 | 130.8 | 1.98× faster |
| right shift | 3 elements | 242.9 | 122.5 | 1.98× faster |
| fmin.different | 3 elements | 240.0 | 121.0 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 755.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 236.5 | 119.0 | 1.99× faster |
| isfinite | 3 elements | 248.5 | 125.0 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 4,110.0 | 2,064.2 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,150.0 | 6,100.0 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,680.0 | 1.99× faster |
| copy | 3 elements | 300.5 | 150.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| log | 3 elements | 249.0 | 124.5 | 2.00× faster |
| exp | 1,024 elements | 3,199.5 | 1,594.5 | 2.01× faster |
| isnan | 3 elements | 248.0 | 123.5 | 2.01× faster |
| integer operator.negative | 1,024 elements, int64 | 385.5 | 191.5 | 2.01× faster |
| column stack | 1,024 elements | 1,692.0 | 840.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 6,100.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,800.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| bitwise xor | 3 elements | 242.5 | 120.1 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 270.0 | 133.7 | 2.02× faster |
| integer pow | 3 elements, int64 | 252.5 | 125.0 | 2.02× faster |
| bitwise or | 3 elements | 241.4 | 119.4 | 2.02× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 730.0 | 2.03× faster |
| floor | 1,024 elements | 364.0 | 179.5 | 2.03× faster |
| bitwise and | 3 elements | 255.0 | 125.7 | 2.03× faster |
| absolute | 1,024 elements | 385.1 | 189.7 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,840.0 | 1,390.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 382.0 | 186.5 | 2.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 7,800.0 | 2.05× faster |
| bitwise not | 3 elements | 214.7 | 104.6 | 2.05× faster |
| ceil | 1,024 elements | 369.6 | 180.0 | 2.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 515.0 | 2.06× faster |
| logical not | 3 elements | 217.6 | 105.6 | 2.06× faster |
| integer remainder | 3 elements, int64 | 248.6 | 120.6 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| integer not equal | 3 elements, int64 | 242.1 | 116.9 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,350.0 | 2.07× faster |
| isscalar | 3 elements | 525.0 | 253.0 | 2.08× faster |
| tan | 3 elements | 230.5 | 111.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,050.0 | 5,800.0 | 2.08× faster |
| cos | 3 elements | 218.6 | 105.1 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Array method: astype | 1,024 elements | 459.7 | 220.5 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,700.0 | 2.09× faster |
| integer operator.multiply | 3 elements, int64 | 280.7 | 134.5 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: vecdot | 8 × 3, float64 | 670.0 | 320.0 | 2.09× faster |
| expm1 | 1,024 elements | 3,849.5 | 1,838.5 | 2.09× faster |
| arccos | 3 elements | 220.3 | 105.2 | 2.09× faster |
| sin | 3 elements | 220.0 | 105.0 | 2.10× faster |
| integer operator.subtract | 3 elements, int64 | 267.4 | 127.6 | 2.10× faster |
| integer less equal | 3 elements, int64 | 245.4 | 116.9 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| integer mod | 3 elements, int64 | 242.9 | 115.6 | 2.10× faster |
| isscalar | 1,024 elements | 524.5 | 249.5 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 4,800.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| integer equal | 3 elements, int64 | 244.5 | 115.8 | 2.11× faster |
| integer less | 3 elements, int64 | 244.1 | 115.6 | 2.11× faster |
| greater | 3 elements | 252.4 | 119.5 | 2.11× faster |
| operator.left shift | 3 elements | 268.7 | 127.2 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 245.8 | 116.1 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,000.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,900.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,250.0 | 2.12× faster |
| not equal | 3 elements | 247.5 | 116.5 | 2.12× faster |
| less equal | 3 elements | 248.6 | 117.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| integer greater | 3 elements, int64 | 246.4 | 115.9 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| less | 3 elements | 252.3 | 118.4 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| equal | 3 elements | 248.4 | 116.3 | 2.14× faster |
| left shift | 1,024 elements | 533.1 | 249.3 | 2.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,800.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 262.0 | 122.4 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,350.0 | 2.15× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| right shift | 1,024 elements | 553.8 | 257.7 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| bitwise invert | 3 elements | 215.2 | 99.8 | 2.16× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 500.0 | 2.16× faster |
| integer minimum | 3 elements, int64 | 245.1 | 113.4 | 2.16× faster |
| operator.floordiv | 3 elements | 263.7 | 122.0 | 2.16× faster |
| sign | 3 elements | 218.4 | 101.0 | 2.16× faster |
| invert | 3 elements | 215.2 | 99.4 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 5,900.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 244.1 | 112.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,650.0 | 2.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,680.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| copysign | 1,024 elements | 702.5 | 321.5 | 2.19× faster |
| size | 3 elements | 199.0 | 91.0 | 2.19× faster |
| positive | 3 elements | 216.3 | 98.9 | 2.19× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 470.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,100.0 | 2.20× faster |
| operator.right shift | 1,024 elements | 564.1 | 256.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| operator.right shift | 3 elements | 271.5 | 123.1 | 2.21× faster |
| interp.periodic | 1,024 elements | 24,623.0 | 11,160.5 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,800.0 | 2.21× faster |
| empty like | 1,024 elements | 255.0 | 115.5 | 2.21× faster |
| size | 1,024 elements | 201.0 | 91.0 | 2.21× faster |
| maximum | 3 elements | 245.6 | 111.1 | 2.21× faster |
| operator.xor | 3 elements | 265.6 | 120.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| operator.left shift | 1,024 elements | 554.2 | 248.5 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.4 | 119.9 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.less | 3 elements, int64 | 263.9 | 118.3 | 2.23× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| absolute | 3 elements | 219.4 | 98.3 | 2.23× faster |
| integer operator.equal | 3 elements, int64 | 272.3 | 122.0 | 2.23× faster |
| 3D vector absolute value | pre-existing rows | 219.3 | 98.2 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 281.6 | 126.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| atleast 2d | 1,024 elements | 370.0 | 165.0 | 2.24× faster |
| integer abs | 3 elements, int64 | 215.5 | 95.9 | 2.25× faster |
| greater equal | 3 elements | 263.4 | 117.2 | 2.25× faster |
| integer operator.positive | 3 elements, int64 | 231.9 | 103.1 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,600.0 | 8,700.0 | 2.25× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 355.0 | 2.25× faster |
| atleast 2d | 3 elements | 383.5 | 170.0 | 2.26× faster |
| copysign | 3 elements | 257.5 | 114.0 | 2.26× faster |
| integer positive | 3 elements, int64 | 225.1 | 99.6 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer absolute | 3 elements, int64 | 217.5 | 95.8 | 2.27× faster |
| sqrt | 3 elements | 211.3 | 93.0 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 450.0 | 2.28× faster |
| integer negative | 3 elements, int64 | 225.3 | 98.8 | 2.28× faster |
| vstack | 1,024 elements | 1,594.0 | 699.0 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 266.7 | 116.9 | 2.28× faster |
| pow | 3 elements | 260.6 | 114.2 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| atleast 1d | 1,024 elements | 204.0 | 89.0 | 2.29× faster |
| floor | 3 elements | 217.7 | 94.9 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,350.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 267.3 | 116.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,390.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 268.7 | 116.4 | 2.31× faster |
| minimum | 3 elements | 256.6 | 111.0 | 2.31× faster |
| arange | 3 elements | 268.2 | 116.0 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 265.1 | 114.6 | 2.31× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,100.0 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 452.4 | 195.2 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 438.9 | 189.2 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 227.4 | 97.7 | 2.33× faster |
| atleast 1d | 3 elements | 206.0 | 88.5 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 268.1 | 115.1 | 2.33× faster |
| integer floor divide | 1,024 elements, int64 | 1,190.0 | 510.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| negative | 3 elements | 217.3 | 93.1 | 2.33× faster |
| column stack | 3 elements | 1,144.5 | 490.0 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,055.0 | 4,720.0 | 2.34× faster |
| reshape | 1,024 elements | 506.0 | 216.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,500.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| integer abs | 1,024 elements, int64 | 447.2 | 188.5 | 2.37× faster |
| Array method: max | 3 elements | 355.4 | 149.8 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 459.7 | 193.7 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,500.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| operator.divmod | 1,024 elements | 1,906.4 | 801.8 | 2.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 4,600.0 | 2.38× faster |
| arccos | 1,024 elements | 4,327.5 | 1,817.3 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.0 | 2.38× faster |
| invert | 1,024 elements | 441.7 | 185.3 | 2.38× faster |
| integer operator.negative | 3 elements, int64 | 233.4 | 97.9 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,300.0 | 2.38× faster |
| unravel index | 3 elements | 508.0 | 213.0 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 640.0 | 2.39× faster |
| result type | 1,024 elements | 164.8 | 68.7 | 2.40× faster |
| bitwise invert | 1,024 elements | 446.6 | 186.1 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| result type | 3 elements | 165.6 | 68.9 | 2.40× faster |
| power | 3 elements | 262.1 | 108.9 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| hypot | 1,024 elements | 4,216.4 | 1,748.7 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 2,900.0 | 2.41× faster |
| divmod | 1,024 elements | 5,195.6 | 2,151.7 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| ceil | 3 elements | 218.1 | 90.2 | 2.42× faster |
| round.decimals | 3 elements | 1,604.5 | 663.0 | 2.42× faster |
| nonzero | 3 elements | 407.0 | 168.0 | 2.42× faster |
| Array method: min | 3 elements | 357.8 | 147.6 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.3 | 189.4 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 645.0 | 2.43× faster |
| diag | 32 elements | 953.0 | 391.5 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,150.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| operator.floordiv | 1,024 elements | 1,213.6 | 497.7 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,100.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 455.0 | 2.44× faster |
| Arguments: unique equal nan | 512 elements | 6,910.0 | 2,830.0 | 2.44× faster |
| integer operator.invert | 3 elements, int64 | 239.1 | 97.9 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,196.0 | 3,760.5 | 2.45× faster |
| array equiv | 1,024 elements | 1,245.0 | 508.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,550.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| around.decimals | 3 elements | 1,605.0 | 649.0 | 2.47× faster |
| add | 3 elements | 254.2 | 102.3 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.0 | 3,800.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,900.0 | 2.49× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 490.0 | 2.49× faster |
| abs | 3 elements | 232.2 | 93.1 | 2.49× faster |
| log | 1,024 elements | 3,661.0 | 1,467.5 | 2.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 465.3 | 185.2 | 2.51× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,100.0 | 2.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,100.0 | 2.51× faster |
| integer operator.absolute | 3 elements, int64 | 239.5 | 95.1 | 2.52× faster |
| frombuffer | 1,024 elements | 220.5 | 87.5 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| unravel index | 1,024 elements | 1,799.5 | 710.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,550.0 | 1,400.0 | 2.54× faster |
| 3D vector unary plus | pre-existing rows | 249.9 | 98.5 | 2.54× faster |
| repeat | 1,024 elements | 1,917.5 | 755.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: index range | 512 × 3, float64 | 17,110.0 | 6,740.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 1,980.9 | 778.2 | 2.55× faster |
| Array method: prod | 3 elements | 443.0 | 174.0 | 2.55× faster |
| 2D vector unary plus | pre-existing rows | 251.5 | 98.6 | 2.55× faster |
| frombuffer | 3 elements | 223.5 | 87.5 | 2.55× faster |
| diag | 3 elements | 748.5 | 293.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,800.0 | 2.56× faster |
| full | 1,024 elements | 721.5 | 281.5 | 2.56× faster |
| bool | scalar 1,024 | 182.0 | 71.0 | 2.56× faster |
| 2D vector negation | pre-existing rows | 236.4 | 92.1 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| vstack | 3 elements | 1,276.5 | 496.0 | 2.57× faster |
| array equal | 1,024 elements | 1,071.0 | 416.0 | 2.57× faster |
| bitwise not | 1,024 elements | 477.3 | 185.3 | 2.58× faster |
| bool | scalar 3 | 183.0 | 71.0 | 2.58× faster |
| 3D vector negation | pre-existing rows | 239.5 | 92.9 | 2.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,760.0 | 1,070.0 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,345.1 | 1,680.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 7,750.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,800.0 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 480.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,600.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| subtract | 3 elements | 242.3 | 92.5 | 2.62× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 290.0 | 2.62× faster |
| cos | 1,024 elements | 4,209.4 | 1,604.3 | 2.62× faster |
| sinh | 1,024 elements | 6,433.0 | 2,451.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 640.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 300.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.0 | 107.0 | 2.64× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Array method: any | 3 elements | 729.5 | 275.5 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 730.0 | 2.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 870.0 | 2.66× faster |
| eye | 2 × 2 | 751.0 | 282.0 | 2.66× faster |
| rad2deg | 1,024 elements | 1,180.3 | 442.8 | 2.67× faster |
| tan | 1,024 elements | 5,584.0 | 2,094.2 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| transpose | 16 × 64 | 312.0 | 117.0 | 2.67× faster |
| reshape | 3 elements | 520.0 | 195.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,600.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,600.0 | 2.67× faster |
| degrees | 1,024 elements | 1,245.6 | 464.9 | 2.68× faster |
| transpose | 1 × 3 | 313.0 | 116.5 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 850.0 | 2.69× faster |
| eye | 32 × 32 | 1,020.0 | 378.5 | 2.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 725.0 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,520.0 | 930.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 290.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,650.0 | 2.73× faster |
| sin out | 512 elements | 2,360.0 | 865.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,450.0 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.0 | 770.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,550.0 | 2.74× faster |
| ones | 1,024 elements | 786.3 | 286.2 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: sin | 512 × 3, float64 | 5,845.0 | 2,125.0 | 2.75× faster |
| full like | 1,024 elements | 851.5 | 309.5 | 2.75× faster |
| sin | 1,024 elements | 3,938.9 | 1,431.5 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 340.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| outer | 1,024 elements | 6,459.0 | 2,332.0 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,440.0 | 880.0 | 2.77× faster |
| 3D vector addition | pre-existing rows | 267.3 | 96.4 | 2.77× faster |
| array equiv | 3 elements | 1,021.5 | 368.0 | 2.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,900.0 | 2.78× faster |
| count nonzero | 3 elements | 224.0 | 80.5 | 2.78× faster |
| 2D vector addition | pre-existing rows | 265.7 | 95.4 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,050.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,418.5 | 3,015.6 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| multiply | 3 elements | 264.4 | 94.6 | 2.79× faster |
| diagonal | 1 × 3 | 528.5 | 189.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,400.0 | 500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| Arguments: interp period | 512 elements | 9,510.0 | 3,380.0 | 2.81× faster |
| diagonal | 32 × 32 | 531.5 | 188.0 | 2.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.6 | 135.1 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 650.0 | 2.85× faster |
| integer operator.power | 1,024 elements, int64 | 1,520.6 | 534.1 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 5,300.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| Array protocol: iter | 3 int64 elements | 443.6 | 155.4 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,150.0 | 2.87× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 275.0 | 2.87× faster |
| normalize | 1,024 elements | 1,849.8 | 643.8 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 280.0 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 200.0 | 2.90× faster |
| stack | 1,024 elements | 1,819.4 | 625.5 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| all | 1,024 elements | 1,302.0 | 446.7 | 2.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,783.0 | 611.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,788.0 | 611.5 | 2.92× faster |
| log2 | 1,024 elements | 4,131.0 | 1,412.0 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 810.0 | 2.93× faster |
| divmod | 3 elements | 573.5 | 196.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,150.0 | 2.93× faster |
| 3D vector subtraction | pre-existing rows | 264.4 | 90.0 | 2.94× faster |
| Output reuse: sum | 512 × 3, float64 | 5,025.0 | 1,710.0 | 2.94× faster |
| flip | 1,024 elements | 345.5 | 117.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,300.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| flip | 3 elements | 345.5 | 117.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 720.0 | 2.97× faster |
| int64 | scalar 1,024 | 210.0 | 70.5 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,000.0 | 2.98× faster |
| 2D vector subtraction | pre-existing rows | 265.0 | 88.9 | 2.98× faster |
| logical xor | 1,024 elements | 896.5 | 300.5 | 2.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.5 | 89.4 | 3.00× faster |
| arange | 1,024 elements | 624.3 | 206.3 | 3.03× faster |
| sort | 3 elements, non-monotonic | 603.5 | 199.0 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,350.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.4 | 90.4 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| intp | scalar 3 | 213.5 | 70.0 | 3.05× faster |
| Arguments: std correction | 512 × 3, float64 | 15,110.0 | 4,950.0 | 3.05× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,160.0 | 4,965.0 | 3.05× faster |
| isneginf | 1,024 elements | 1,104.0 | 361.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| intp | scalar 1,024 | 214.0 | 70.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,000.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 5,000.0 | 3.06× faster |
| integer power | 1,024 elements, int64 | 1,571.6 | 513.3 | 3.06× faster |
| Output reuse: left shift | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,240.0 | 4,975.0 | 3.06× faster |
| int64 | scalar 3 | 214.5 | 70.0 | 3.06× faster |
| fliplr | 1,024 elements | 273.0 | 89.0 | 3.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,060.0 | 345.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 470.0 | 3.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 340.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 15,120.0 | 4,890.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| Output reuse: stack | 8 × 3, float64 | 1,735.0 | 560.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,300.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,970.0 | 630.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| random.randint | 1,024 elements | 8,708.5 | 2,775.5 | 3.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,165.0 | 690.0 | 3.14× faster |
| stack | 3 elements | 1,294.3 | 412.5 | 3.14× faster |
| Array method: sum | 1,024 elements | 529.4 | 168.6 | 3.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| trace | 32 × 32 | 796.5 | 253.0 | 3.15× faster |
| fliplr | 3 elements | 282.0 | 89.5 | 3.15× faster |
| trace | 1 × 3 | 767.0 | 243.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| frombuffer.offset | 3 elements | 417.0 | 132.0 | 3.16× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 310.0 | 3.16× faster |
| positive | 1,024 elements | 610.2 | 192.9 | 3.16× faster |
| integer mod | 1,024 elements, int64 | 1,701.1 | 537.2 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,700.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 413.0 | 130.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 4,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| integer pow | 1,024 elements, int64 | 1,567.9 | 491.0 | 3.19× faster |
| array equal | 3 elements | 869.5 | 272.0 | 3.20× faster |
| squeeze | 1 × 3 | 243.0 | 76.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| ix  | 1,024 elements | 1,658.0 | 517.9 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,305.0 | 405.0 | 3.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 270.0 | 3.22× faster |
| cumprod | 1,024 elements | 4,450.7 | 1,379.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,150.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,250.0 | 3.24× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.3 | 157.9 | 3.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,406.1 | 431.3 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,290.0 | 700.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| argmax | 1,024 elements | 1,051.5 | 321.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 670.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,950.0 | 1,500.0 | 3.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,000.0 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,660.5 | 500.5 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| flatnonzero | 3 elements | 759.5 | 228.5 | 3.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.1 | 158.4 | 3.33× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,662.6 | 499.6 | 3.33× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.6 | 157.0 | 3.33× faster |
| ix  | 3 elements | 1,642.8 | 493.1 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,065.0 | 2,120.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.1 | 152.1 | 3.33× faster |
| Array method: any | 1,024 elements | 873.0 | 261.5 | 3.34× faster |
| broadcast arrays | 3 elements | 916.5 | 274.5 | 3.34× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 230.0 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.7 | 149.2 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,575.0 | 2,260.0 | 3.35× faster |
| Array protocol: repr | 1,024 int64 elements | 19,425.0 | 5,788.1 | 3.36× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,085.0 | 620.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| random.rand | 3 elements | 434.5 | 129.0 | 3.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,920.0 | 570.0 | 3.37× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,650.0 | 3.37× faster |
| Array method: sum | 3 elements | 355.4 | 105.4 | 3.37× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,060.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 290.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 640.0 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 560.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: argmin | 8 × 3, float64 | 785.0 | 230.0 | 3.41× faster |
| Output reuse: round | 512 × 3, float64 | 990.0 | 290.0 | 3.41× faster |
| moveaxis | 16 × 64 | 2,024.5 | 593.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 520.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 937.5 | 273.0 | 3.43× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 515.2 | 149.9 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| matmul | 3 elements | 482.5 | 140.0 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,697.7 | 492.4 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 550.0 | 3.45× faster |
| diff | 3 elements | 1,358.5 | 392.5 | 3.46× faster |
| meshgrid | two 32-element vectors | 7,914.0 | 2,282.0 | 3.47× faster |
| mod | 1,024 elements | 4,878.6 | 1,405.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 527.7 | 151.9 | 3.47× faster |
| log10 | 1,024 elements | 5,263.5 | 1,511.5 | 3.48× faster |
| nonzero | 1,024 elements | 2,298.0 | 658.5 | 3.49× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.2 | 143.7 | 3.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.3 | 148.8 | 3.51× faster |
| integer divide | 3 elements, int64 | 508.4 | 144.6 | 3.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| diff | 1,024 elements | 1,664.5 | 471.5 | 3.53× faster |
| moveaxis | 1 × 3 | 2,083.0 | 588.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| integer true divide | 3 elements, int64 | 514.5 | 144.7 | 3.56× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,775.0 | 1,340.0 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 600.0 | 3.57× faster |
| 2D vector addition | indexed row, tuple as left operand | 537.3 | 150.6 | 3.57× faster |
| remainder | 1,024 elements | 4,903.5 | 1,374.3 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 533.8 | 149.3 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,775.0 | 1,330.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,100.0 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 521.5 | 144.9 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| ones like | 1,024 elements | 1,031.5 | 286.0 | 3.61× faster |
| identity | 32 × 32 | 1,437.5 | 398.5 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 535.5 | 147.9 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 380.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 3D vector addition | indexed row, tuple as left operand | 554.3 | 151.8 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 610.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.0 | 370.0 | 3.68× faster |
| ravel multi index | 3 elements | 623.0 | 169.0 | 3.69× faster |
| hstack | 1,024 elements | 1,344.7 | 364.6 | 3.69× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 825.0 | 3.71× faster |
| where | 1,024 elements | 1,057.4 | 284.6 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| vecdot | 3 elements | 410.0 | 110.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,865.0 | 500.0 | 3.73× faster |
| Output reuse: mean | 512 × 3, float64 | 6,385.0 | 1,710.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 557.2 | 149.1 | 3.74× faster |
| identity | 2 × 2 | 1,095.5 | 293.0 | 3.74× faster |
| linspace: dtype=int64 | 512 samples | 3,965.0 | 1,060.0 | 3.74× faster |
| fromiter | 1,024 elements | 13,442.0 | 3,590.5 | 3.74× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 950.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.4 | 113.6 | 3.75× faster |
| flatnonzero | 1,024 elements | 2,716.5 | 723.5 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 559.5 | 149.0 | 3.76× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 340.0 | 3.76× faster |
| integer operator.true divide | 3 elements, int64 | 530.4 | 140.7 | 3.77× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,340.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,330.0 | 3.78× faster |
| isposinf | 1,024 elements | 1,380.5 | 365.0 | 3.78× faster |
| squared distance | 1,024 elements | 1,313.9 | 346.8 | 3.79× faster |
| where | 3 elements | 500.6 | 132.1 | 3.79× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 440.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| broadcast shapes | 3 elements | 886.0 | 233.0 | 3.80× faster |
| radians | 1,024 elements | 1,175.9 | 308.9 | 3.81× faster |
| take | 3 elements | 680.0 | 178.5 | 3.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 800.0 | 3.81× faster |
| broadcast shapes | 1,024 elements | 895.0 | 234.5 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 330.0 | 3.82× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 460.0 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| deg2rad | 1,024 elements | 1,184.2 | 307.3 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 430.7 | 111.7 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D vector addition | existing row, tuple as left operand | 435.8 | 112.8 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 950.0 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 570.0 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 436.3 | 111.4 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,250.0 | 3.92× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.0 | 1,010.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 850.0 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 456.1 | 115.6 | 3.95× faster |
| linalg.norm | 1,024 elements | 1,243.0 | 315.0 | 3.95× faster |
| rollaxis | 1 × 3 | 517.0 | 131.0 | 3.95× faster |
| Array method: all | 3 elements | 611.0 | 154.8 | 3.95× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 200.0 | 3.95× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.0 | 1,100.0 | 3.95× faster |
| 3D vector addition | existing row, tuple as left operand | 450.5 | 113.7 | 3.96× faster |
| rollaxis | 16 × 64 | 522.0 | 131.0 | 3.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 454.3 | 114.0 | 3.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 449.3 | 112.6 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.9 | 112.0 | 4.01× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,565.0 | 390.0 | 4.01× faster |
| matmul | 1,024 elements | 891.2 | 222.0 | 4.01× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 452.1 | 112.3 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,900.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 457.7 | 113.2 | 4.04× faster |
| integer operator.matmul | 3 elements, int64 | 506.6 | 124.5 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 3D vector subtraction | existing row, tuple as right operand | 456.7 | 111.7 | 4.09× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,485.0 | 2,310.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 459.9 | 111.8 | 4.11× faster |
| Arguments: var correction | 512 × 3, float64 | 14,575.0 | 3,540.0 | 4.12× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,695.0 | 3,555.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,795.0 | 6,965.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,000.0 | 2,900.0 | 4.14× faster |
| expand dims | 1,024 elements | 1,184.5 | 286.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 460.6 | 111.1 | 4.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,960.0 | 955.0 | 4.15× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 190.0 | 4.16× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,450.0 | 4.16× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,620.0 | 3,510.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| around | 1,024 elements | 888.0 | 212.5 | 4.18× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,900.0 | 1,890.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.1 | 113.6 | 4.18× faster |
| expand dims | 3 elements | 1,198.0 | 286.0 | 4.19× faster |
| full like | 3 elements | 603.5 | 144.0 | 4.19× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 410.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,025.0 | 720.0 | 4.20× faster |
| broadcast to | 3 elements | 1,624.5 | 386.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,120.0 | 7,360.0 | 4.23× faster |
| ptp | 1,024 elements | 1,585.0 | 374.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| unique: return index | 512 elements | 8,670.0 | 2,040.0 | 4.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.0 | 1,120.0 | 4.25× faster |
| broadcast to | 1,024 elements | 1,643.0 | 386.0 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 472.9 | 111.1 | 4.26× faster |
| linspace: dtype=bool | 512 samples | 4,175.0 | 970.0 | 4.30× faster |
| round | 1,024 elements | 830.5 | 192.7 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 530.0 | 4.34× faster |
| bincount | 1,024 elements | 1,257.0 | 289.5 | 4.34× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 465.0 | 4.34× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| Output reuse: var | 512 × 3, float64 | 15,220.0 | 3,480.0 | 4.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,795.0 | 410.0 | 4.38× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 280.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 200.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| operator.matmul | 3 elements | 436.5 | 99.0 | 4.41× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,345.0 | 5,970.0 | 4.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 335.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,705.0 | 5,124.7 | 4.43× faster |
| Output reuse: amax | 512 × 3, float64 | 8,950.0 | 2,010.0 | 4.45× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 570.0 | 4.46× faster |
| clip | 1,024 elements | 1,620.7 | 363.6 | 4.46× faster |
| full | 3 elements | 492.5 | 110.0 | 4.48× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 640.0 | 4.48× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,975.0 | 440.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| repeat | 3 elements | 641.0 | 141.0 | 4.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,030.0 | 4.55× faster |
| vecdot | 1,024 elements | 842.0 | 184.5 | 4.56× faster |
| array split | 3 elements | 3,825.5 | 837.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| split | 1,024 elements | 5,004.0 | 1,090.5 | 4.59× faster |
| Output reuse: round | 8 × 3, float64 | 735.0 | 160.0 | 4.59× faster |
| split | 3 elements | 4,317.5 | 936.5 | 4.61× faster |
| interp.unordered | 3 elements | 557.0 | 120.5 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,760.0 | 380.0 | 4.63× faster |
| zeros like: dtype=int | 8 elements | 835.0 | 180.0 | 4.64× faster |
| meshgrid | two 3-element vectors | 7,761.5 | 1,672.0 | 4.64× faster |
| Array protocol: iter | 1,024 int64 elements | 23,138.0 | 4,972.2 | 4.65× faster |
| interp | 3 elements | 551.5 | 118.5 | 4.65× faster |
| 3D vector dot product | pre-existing rows | 343.8 | 73.6 | 4.67× faster |
| dot | 3 elements | 343.4 | 73.3 | 4.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| distance | 1,024 elements | 1,715.1 | 363.5 | 4.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,350.0 | 4.72× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 215.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 520.0 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,605.0 | 1,170.0 | 4.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,435.0 | 5,930.0 | 4.80× faster |
| interp | 1,024 elements | 3,337.5 | 694.5 | 4.81× faster |
| 2D vector dot product | pre-existing rows | 350.7 | 72.6 | 4.83× faster |
| array split | 1,024 elements | 5,059.0 | 1,040.5 | 4.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| operator.matmul | 1,024 elements | 873.0 | 179.0 | 4.88× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,050.0 | 4.88× faster |
| argwhere | 1,024 elements | 3,620.0 | 740.9 | 4.89× faster |
| prod | 1,024 elements | 2,202.0 | 450.0 | 4.89× faster |
| 2D vector cross product | pre-existing rows | 355.1 | 72.2 | 4.92× faster |
| array | 1,024 elements | 19,416.5 | 3,923.2 | 4.95× faster |
| inner | 3 elements | 456.5 | 92.0 | 4.96× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,480.0 | 700.0 | 4.97× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 475.0 | 4.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 470.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 220.0 | 5.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 350.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,950.0 | 590.0 | 5.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 380.0 | 5.00× faster |
| dot | 1,024 elements | 783.7 | 156.7 | 5.00× faster |
| Array method: mean | 1,024 elements | 1,556.5 | 311.0 | 5.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,930.0 | 380.0 | 5.08× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,780.0 | 350.0 | 5.09× faster |
| inner | 1,024 elements | 898.0 | 176.5 | 5.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,030.0 | 980.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| amin | 1,024 elements | 1,011.7 | 195.0 | 5.19× faster |
| amax | 1,024 elements | 1,010.9 | 194.7 | 5.19× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| std | 1,024 elements | 5,972.0 | 1,137.0 | 5.25× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,310.0 | 1,390.0 | 5.26× faster |
| squared length | 1,024 elements | 809.4 | 153.9 | 5.26× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 490.0 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,005.0 | 190.0 | 5.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 185.0 | 5.30× faster |
| hstack | 3 elements | 890.1 | 167.0 | 5.33× faster |
| cumsum | 1,024 elements | 5,504.0 | 1,031.5 | 5.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: unique options | 512 elements | 16,660.0 | 3,090.0 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,865.0 | 530.0 | 5.41× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,520.0 | 280.0 | 5.43× faster |
| linalg.det | 32 × 32 | 6,902.0 | 1,256.9 | 5.49× faster |
| Output reuse: prod | 512 × 3, float64 | 5,315.0 | 960.0 | 5.54× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,470.0 | 1,710.0 | 5.54× faster |
| 3D vector squared length | pre-existing rows | 405.1 | 73.0 | 5.55× faster |
| argmin | 1,024 elements | 1,054.5 | 190.0 | 5.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 230.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 850.0 | 5.59× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.0 | 150.0 | 5.60× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 510.0 | 5.61× faster |
| determinant | 32 × 32 | 6,806.7 | 1,211.3 | 5.62× faster |
| diagflat | 32 elements | 2,567.5 | 456.5 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| Array method: mean | 3 elements | 1,441.0 | 255.5 | 5.64× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,700.0 | 990.0 | 5.76× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 295.0 | 5.76× faster |
| squared length | 3 elements | 400.1 | 69.4 | 5.77× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| 2D vector squared length | pre-existing rows | 398.1 | 68.7 | 5.79× faster |
| zeros like | 1,024 elements | 920.2 | 158.7 | 5.80× faster |
| isclose | 1,024 elements | 10,282.0 | 1,772.5 | 5.80× faster |
| ravel multi index | 1,024 elements | 3,741.0 | 644.5 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,115.0 | 190.0 | 5.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,990.0 | 2,895.0 | 5.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,935.0 | 1,850.0 | 5.91× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,450.0 | 1,260.0 | 5.91× faster |
| ones | 3 elements | 545.8 | 91.9 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,595.0 | 1,780.0 | 5.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 450.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 320.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,745.0 | 1,790.0 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,230.2 | 204.2 | 6.02× faster |
| around | 3 elements | 739.5 | 122.5 | 6.04× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 480.0 | 6.06× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,755.0 | 450.0 | 6.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,905.0 | 470.0 | 6.18× faster |
| unique: return index | 8 elements | 2,800.0 | 450.0 | 6.22× faster |
| sum | 1,024 elements | 1,130.5 | 181.3 | 6.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| argmax | 3 elements | 775.5 | 124.0 | 6.25× faster |
| argmin | 3 elements | 789.0 | 126.0 | 6.26× faster |
| Output reuse: amin | 512 × 3, float64 | 8,955.0 | 1,420.0 | 6.31× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,650.0 | 1,800.0 | 6.47× faster |
| outer | 3 elements | 1,105.0 | 170.5 | 6.48× faster |
| linspace | 1,024 elements | 3,242.4 | 499.4 | 6.49× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,405.0 | 2,370.0 | 6.50× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 440.0 | 6.55× faster |
| diagflat | 3 elements | 2,328.5 | 352.0 | 6.62× faster |
| ones like | 3 elements | 784.0 | 118.0 | 6.64× faster |
| argsort | 3 elements, non-monotonic | 887.0 | 132.5 | 6.69× faster |
| searchsorted | 3 elements | 639.5 | 95.5 | 6.70× faster |
| linspace: dtype=int64 | 8 samples | 3,290.0 | 490.0 | 6.71× faster |
| isneginf | 3 elements | 837.5 | 124.5 | 6.73× faster |
| random.uniform | 3 elements | 1,186.0 | 176.0 | 6.74× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,645.0 | 4,250.0 | 6.74× faster |
| tile | 1,024 elements | 2,250.0 | 331.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| round | 3 elements | 662.8 | 97.1 | 6.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 260.0 | 6.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| allclose | 1,024 elements | 11,585.5 | 1,656.5 | 6.99× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 440.0 | 7.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,335.0 | 190.0 | 7.03× faster |
| ptp | 3 elements | 1,401.5 | 199.0 | 7.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 250.0 | 7.12× faster |
| linspace: retstep=True | 8 samples | 2,635.0 | 370.0 | 7.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: interp period | 8 elements | 5,760.0 | 800.0 | 7.20× faster |
| any | 3 elements | 1,214.0 | 168.0 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 340.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| zeros like | 3 elements | 682.1 | 93.4 | 7.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 450.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,150.0 | 3,660.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,870.0 | 3,460.0 | 7.48× faster |
| cumsum | 3 elements | 1,026.0 | 137.0 | 7.49× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,375.0 | 180.0 | 7.64× faster |
| interp.unordered | 1,024 elements | 43,494.0 | 5,560.5 | 7.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,380.0 | 3,490.0 | 7.85× faster |
| prod | 3 elements | 1,006.5 | 127.5 | 7.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,485.0 | 3,470.0 | 7.92× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,915.0 | 240.0 | 7.98× faster |
| nansum | 1,024 elements, finite/NaN | 4,514.5 | 564.0 | 8.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,375.0 | 3,410.0 | 8.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,580.0 | 1,685.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| indices | 2 × 2 | 1,705.5 | 209.0 | 8.16× faster |
| amax | 3 elements | 907.3 | 110.8 | 8.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,510.0 | 1,160.0 | 8.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,815.0 | 220.0 | 8.25× faster |
| isposinf | 3 elements | 1,025.5 | 124.0 | 8.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,425.0 | 3,430.0 | 8.29× faster |
| squared distance | 3 elements | 603.8 | 72.0 | 8.39× faster |
| 3D vector squared distance | pre-existing rows | 609.4 | 72.6 | 8.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,745.0 | 3,650.0 | 8.42× faster |
| 2D vector squared distance | pre-existing rows | 617.5 | 73.1 | 8.45× faster |
| amin | 3 elements | 909.8 | 107.0 | 8.50× faster |
| any | 1,024 elements | 1,404.0 | 165.0 | 8.51× faster |
| cumprod | 3 elements | 999.8 | 116.7 | 8.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| sum | 3 elements | 943.2 | 109.2 | 8.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 750.0 | 8.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| mean | 1,024 elements | 1,920.0 | 219.5 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,250.0 | 700.0 | 8.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,720.0 | 190.0 | 9.05× faster |
| cross | 1,024 × 3 | 16,309.0 | 1,799.2 | 9.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| clip | 3 elements | 1,340.8 | 144.6 | 9.27× faster |
| roll | 1,024 elements | 4,561.0 | 491.0 | 9.29× faster |
| linalg.norm | 3 elements | 774.7 | 83.3 | 9.30× faster |
| 2D vector length (norm) | pre-existing rows | 737.3 | 78.9 | 9.34× faster |
| fabs | 1,024 elements | 2,205.5 | 235.5 | 9.37× faster |
| interp.periodic | 3 elements | 6,122.0 | 649.5 | 9.43× faster |
| Output reuse: mean | 8 × 3, float64 | 2,380.0 | 250.0 | 9.52× faster |
| all | 3 elements | 1,109.9 | 114.1 | 9.73× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,455.0 | 250.0 | 9.82× faster |
| 3D vector length (norm) | pre-existing rows | 774.2 | 78.8 | 9.82× faster |
| distance | 3 elements | 1,015.9 | 103.4 | 9.82× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,920.0 | 195.0 | 9.85× faster |
| Output reuse: any | 512 × 3, float64 | 5,160.0 | 520.0 | 9.92× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,490.0 | 250.0 | 9.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| 2D vector distance | pre-existing rows | 1,064.7 | 103.5 | 10.29× faster |
| 3D vector distance | pre-existing rows | 1,073.5 | 103.3 | 10.39× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,250.0 | 600.0 | 10.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,874.5 | 1,906.5 | 10.42× faster |
| mean | 3 elements | 1,732.5 | 164.5 | 10.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,315.0 | 880.0 | 10.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,382.0 | 220.5 | 10.80× faster |
| linalg.det | 3 × 3 | 1,497.2 | 136.2 | 10.99× faster |
| Output reuse: all | 512 × 3, float64 | 5,280.0 | 480.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 190.0 | 11.05× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 275.0 | 11.16× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 490.0 | 11.29× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,892.5 | 1,655.0 | 11.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 240.0 | 11.46× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| determinant | 3 × 3 | 1,581.7 | 136.7 | 11.57× faster |
| Output reuse: var | 8 × 3, float64 | 5,295.0 | 450.0 | 11.77× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,405.0 | 1,130.0 | 11.86× faster |
| Arguments: unique equal nan | 8 elements | 4,970.0 | 410.0 | 12.12× faster |
| random.randint | 3 elements | 2,717.0 | 223.0 | 12.18× faster |
| unique: return counts | 8 elements | 5,095.0 | 410.0 | 12.43× faster |
| 2D vector normalization | pre-existing rows | 1,178.8 | 92.9 | 12.69× faster |
| linspace | 3 elements | 2,559.8 | 201.6 | 12.70× faster |
| normalize | 3 elements | 1,196.7 | 93.1 | 12.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,110.0 | 2,180.0 | 12.89× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,630.0 | 590.0 | 12.93× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,520.0 | 2,100.0 | 13.10× faster |
| argwhere | 3 elements | 1,530.7 | 116.8 | 13.11× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,600.0 | 2,100.0 | 13.14× faster |
| 3D vector normalization | pre-existing rows | 1,235.4 | 93.9 | 13.16× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,850.0 | 2,140.0 | 13.48× faster |
| roll | 3 elements | 4,281.0 | 312.0 | 13.72× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,485.0 | 2,060.0 | 13.83× faster |
| tile | 3 elements | 1,959.5 | 141.5 | 13.85× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,700.0 | 620.0 | 14.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,460.0 | 2,160.0 | 14.10× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 380.0 | 14.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,715.0 | 2,070.0 | 14.36× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,100.0 | 2,140.0 | 14.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,410.0 | 370.0 | 14.62× faster |
| Arguments: std correction | 8 × 3, float64 | 5,665.0 | 380.0 | 14.91× faster |
| Arguments: unique options | 8 elements | 8,835.0 | 590.0 | 14.97× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,715.0 | 380.0 | 15.04× faster |
| nanmax | 3 elements, finite/NaN | 1,687.5 | 110.5 | 15.27× faster |
| Array protocol: contains | 3 int64 elements | 1,045.6 | 68.3 | 15.31× faster |
| nanmin | 3 elements, finite/NaN | 1,715.0 | 107.5 | 15.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 350.0 | 16.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 9,800.0 | 610.0 | 16.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,590.0 | 1,590.0 | 16.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,330.0 | 1,600.0 | 16.46× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,810.0 | 1,620.0 | 16.55× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,355.0 | 320.0 | 16.73× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,830.0 | 1,560.0 | 17.20× faster |
| unique | 1,024 elements | 8,148.4 | 460.2 | 17.71× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,060.0 | 810.0 | 21.06× faster |
| unique | 3 elements | 4,800.0 | 223.4 | 21.49× faster |
| std | 3 elements | 5,168.0 | 218.0 | 23.71× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,280.0 | 720.0 | 26.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,700.0 | 720.0 | 30.14× faster |
| unique: axis=0, return index | 8 × 2 | 15,970.1 | 520.0 | 30.71× faster |
| isclose | 3 elements | 8,420.5 | 267.0 | 31.54× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,480.0 | 4,590.0 | 31.91× faster |
| unique: axis=0, return counts | 512 × 2 | 140,560.0 | 4,340.0 | 32.39× faster |
| unique: axis=0, return counts | 8 × 2 | 19,080.0 | 560.0 | 34.07× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,010.1 | 5,290.0 | 35.54× faster |
| unique: axis=0, return index | 512 × 2 | 145,980.0 | 4,090.0 | 35.69× faster |
| allclose | 3 elements | 9,582.0 | 150.5 | 63.67× faster |
| 3D vector cross product | pre-existing rows | 10,865.0 | 95.0 | 114.37× faster |
| cross | 3 elements | 11,028.0 | 95.0 | 116.08× faster |
| Array protocol: repr | 3 int64 elements | 13,680.5 | 116.4 | 117.53× faster |
| coplanar | 4 points | 13,442.0 | 51.0 | 263.57× faster |
| coplanar | 1,024 points | 688,043.0 | 981.0 | 701.37× faster |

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
