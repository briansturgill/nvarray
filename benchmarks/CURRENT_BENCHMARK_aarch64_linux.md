# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:08 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.13× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 68.0 | 71.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 71.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 70.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 68.5 | 69.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.6 | 53.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Array method: tolist | 1,024 elements | 16,332.0 | 16,293.0 | 1.00× faster |
| Array method: tolist | 3 elements | 128.0 | 126.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 212.2 | 204.3 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,639.0 | 81,930.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,307.5 | 64,895.5 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 265.8 | 239.3 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.1 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,517.0 | 67,635.0 | 1.12× faster |
| Array method: reshape | 1,024 elements | 167.6 | 147.7 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,482.2 | 1,305.3 | 1.14× faster |
| Array method: transpose | 3 elements | 189.0 | 165.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,240.8 | 1,082.5 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,992.0 | 50,434.5 | 1.15× faster |
| Array method: transpose | 1,024 elements | 190.0 | 165.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.0 | 128.5 | 1.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,595.0 | 3,040.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.5 | 198.5 | 1.19× faster |
| zeros | 1,024 elements | 199.9 | 168.0 | 1.19× faster |
| power | 1,024 elements | 6,809.7 | 5,597.9 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| Array method: ravel | 3 elements | 113.6 | 90.2 | 1.26× faster |
| Arguments: astype copy | 8 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 116.0 | 90.5 | 1.28× faster |
| pow | 1,024 elements | 6,796.3 | 5,235.2 | 1.30× faster |
| nvarray | 3 elements | 129.2 | 99.3 | 1.30× faster |
| Array method: reshape | 3 elements | 167.9 | 127.2 | 1.32× faster |
| maximum | 1,024 elements | 439.6 | 332.7 | 1.32× faster |
| arcsin | 1,024 elements | 4,092.5 | 3,087.5 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| empty | 1,024 elements | 155.9 | 116.2 | 1.34× faster |
| empty | 3 elements | 127.2 | 93.9 | 1.35× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 510.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,065.0 | 9,420.0 | 1.39× faster |
| minimum | 1,024 elements | 440.2 | 317.0 | 1.39× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,807.3 | 2,019.6 | 1.39× faster |
| nvarray | 1,024 elements | 210.6 | 151.2 | 1.39× faster |
| add | 1,024 elements | 452.4 | 324.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,269.9 | 9,500.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.0 | 9,325.0 | 1.40× faster |
| multiply | 1,024 elements | 432.6 | 308.0 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 270.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,600.0 | 1.41× faster |
| count nonzero | 1,024 elements | 514.5 | 362.5 | 1.42× faster |
| random.seed | seed value | 1,378.5 | 966.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| var | 1,024 elements | 5,516.5 | 3,819.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| where(condition): 1d | 8 elements | 320.0 | 220.0 | 1.45× faster |
| isinf | 1,024 elements | 365.0 | 250.5 | 1.46× faster |
| var | 3 elements | 4,750.5 | 3,251.5 | 1.46× faster |
| sqrt | 1,024 elements | 581.6 | 397.3 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| isnan | 1,024 elements | 367.0 | 250.5 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| zeros | 3 elements | 135.6 | 92.1 | 1.47× faster |
| integer less | 1,024 elements, int64 | 406.0 | 275.3 | 1.47× faster |
| array | 3 elements | 221.7 | 149.9 | 1.48× faster |
| Array method: copy | 3 elements | 170.2 | 114.0 | 1.49× faster |
| bincount | 3 elements | 242.5 | 162.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 945.0 | 630.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| integer less equal | 1,024 elements, int64 | 413.5 | 274.9 | 1.50× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| float64 | scalar 1,024 | 123.5 | 81.5 | 1.52× faster |
| Array method: copy | 1,024 elements | 321.6 | 212.2 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| integer greater | 1,024 elements, int64 | 399.5 | 263.2 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| remainder | 3 elements | 253.2 | 166.0 | 1.53× faster |
| mod | 3 elements | 252.5 | 164.9 | 1.53× faster |
| random.rand | 1,024 elements | 3,848.5 | 2,513.0 | 1.53× faster |
| greater | 1,024 elements | 405.9 | 264.7 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 406.1 | 264.3 | 1.54× faster |
| integer operator.less equal | 1,024 elements, int64 | 424.1 | 275.9 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,930.0 | 5,140.0 | 1.54× faster |
| greater equal | 1,024 elements | 404.7 | 261.8 | 1.55× faster |
| bitwise xor | 1,024 elements | 473.3 | 304.5 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 3,755.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 3,990.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 428.8 | 274.6 | 1.56× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.4 | 272.4 | 1.56× faster |
| iterable | 3 elements | 112.5 | 72.0 | 1.56× faster |
| less | 1,024 elements | 426.1 | 272.6 | 1.56× faster |
| deg2rad | 3 elements | 224.5 | 143.5 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| less equal | 1,024 elements | 407.8 | 260.3 | 1.57× faster |
| radians | 3 elements | 213.4 | 136.2 | 1.57× faster |
| fmin | 1,024 elements | 453.0 | 288.5 | 1.57× faster |
| equal | 1,024 elements | 406.1 | 258.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 350.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,160.0 | 1.57× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.6 | 316.9 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,050.0 | 1.58× faster |
| iterable | 1,024 elements | 113.0 | 71.5 | 1.58× faster |
| integer operator.multiply | 1,024 elements, int64 | 627.7 | 396.9 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 483.8 | 305.7 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.0 | 3,320.0 | 1.58× faster |
| integer multiply | 1,024 elements, int64 | 629.7 | 396.4 | 1.59× faster |
| Array method: flatten | 1,024 elements | 323.1 | 203.3 | 1.59× faster |
| Array method: all | 1,024 elements | 776.3 | 488.2 | 1.59× faster |
| Output reuse: exp | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| arctan | 1,024 elements | 3,450.0 | 2,168.5 | 1.59× faster |
| isfinite | 1,024 elements | 347.0 | 217.5 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| integer operator.greater | 1,024 elements, int64 | 421.2 | 263.3 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 580.0 | 1.60× faster |
| trunc | 3 elements | 236.0 | 147.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,850.0 | 3,630.0 | 1.61× faster |
| floor divide | 1,024 elements | 4,831.2 | 2,985.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 455.0 | 280.0 | 1.62× faster |
| bitwise and | 1,024 elements | 472.1 | 289.6 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,600.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,800.0 | 1.64× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,625.0 | 4,650.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| bitwise or | 1,024 elements | 480.4 | 292.6 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| take | 1,024 elements | 1,376.0 | 837.0 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 429.3 | 261.0 | 1.64× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 310.0 | 1.65× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 850.0 | 1.65× faster |
| fmax | 1,024 elements | 465.0 | 280.5 | 1.66× faster |
| integer operator.less | 1,024 elements, int64 | 445.4 | 268.6 | 1.66× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 235.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| signbit | 1,024 elements | 329.0 | 198.0 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 508.1 | 305.0 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 480.0 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,578.6 | 1,544.6 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,500.0 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 438.7 | 262.1 | 1.67× faster |
| Array method: flatten | 3 elements | 182.8 | 109.1 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,945.0 | 4,140.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| subtract | 1,024 elements | 433.6 | 257.2 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,861.0 | 4,052.0 | 1.69× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| floor divide | 3 elements | 265.9 | 156.6 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 499.3 | 293.9 | 1.70× faster |
| not equal | 1,024 elements | 444.1 | 261.4 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| divide | 3 elements | 236.6 | 138.5 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,935.0 | 1,130.0 | 1.71× faster |
| fmin.different | 1,024 elements | 425.0 | 248.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| operator.xor | 1,024 elements | 506.9 | 294.6 | 1.72× faster |
| fmin | 3 elements | 266.0 | 154.5 | 1.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 465.0 | 270.0 | 1.72× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,315.0 | 4,230.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.4 | 127.9 | 1.74× faster |
| integer add | 1,024 elements, int64 | 503.8 | 289.7 | 1.74× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| integer add | 3 elements, int64 | 254.6 | 146.1 | 1.74× faster |
| rint | 1,024 elements | 376.5 | 216.0 | 1.74× faster |
| fabs | 3 elements | 241.5 | 138.5 | 1.74× faster |
| rad2deg | 3 elements | 215.4 | 123.4 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| degrees | 3 elements | 216.3 | 123.2 | 1.76× faster |
| indices | 32 × 32 | 2,389.0 | 1,356.5 | 1.76× faster |
| logical and | 1,024 elements | 750.3 | 425.9 | 1.76× faster |
| true divide | 3 elements | 249.4 | 141.5 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,535.0 | 5,970.0 | 1.76× faster |
| integer multiply | 3 elements, int64 | 240.8 | 136.2 | 1.77× faster |
| divide | 1,024 elements | 455.8 | 257.8 | 1.77× faster |
| Output reuse: minimum | 512 × 3, float64 | 885.0 | 500.0 | 1.77× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 350.0 | 1.77× faster |
| true divide | 1,024 elements | 458.4 | 258.4 | 1.77× faster |
| integer maximum | 1,024 elements, int64 | 431.9 | 243.4 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,370.0 | 770.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,520.3 | 2,535.8 | 1.78× faster |
| fromiter | 3 elements | 437.0 | 245.0 | 1.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 420.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| fmax | 3 elements | 266.5 | 149.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 428.7 | 239.5 | 1.79× faster |
| ndim | 3 elements | 160.5 | 89.5 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,350.0 | 5,200.0 | 1.80× faster |
| ndim | 1,024 elements | 161.0 | 89.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| trunc | 1,024 elements | 399.5 | 221.5 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 205.0 | 1.80× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: positive | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| integer operator.add | 1,024 elements, int64 | 497.1 | 273.4 | 1.82× faster |
| logical or | 1,024 elements | 787.0 | 432.6 | 1.82× faster |
| arcsinh | 3 elements | 255.5 | 140.0 | 1.83× faster |
| Output reuse: maximum | 512 × 3, float64 | 905.0 | 495.0 | 1.83× faster |
| square | 1,024 elements | 394.0 | 215.5 | 1.83× faster |
| sinh | 3 elements | 251.5 | 137.5 | 1.83× faster |
| log10 | 3 elements | 244.5 | 133.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,025.0 | 1.83× faster |
| empty like | 3 elements | 208.5 | 113.5 | 1.84× faster |
| integer divmod | 3 elements, int64 | 574.0 | 311.9 | 1.84× faster |
| integer negative | 1,024 elements, int64 | 357.8 | 194.4 | 1.84× faster |
| operator.divmod | 3 elements | 573.8 | 311.3 | 1.84× faster |
| arctan2 | 3 elements | 259.6 | 140.8 | 1.84× faster |
| integer pow | 3 elements, int64 | 242.4 | 131.4 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| logical not | 1,024 elements | 673.7 | 364.9 | 1.85× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,330.0 | 720.0 | 1.85× faster |
| concatenate | 1,024 elements | 725.0 | 392.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| logical or | 3 elements | 255.1 | 137.8 | 1.85× faster |
| integer subtract | 3 elements, int64 | 257.9 | 139.1 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,877.5 | 2,615.5 | 1.86× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 370.0 | 1.86× faster |
| logical and | 3 elements | 245.7 | 131.6 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 1,212.7 | 649.1 | 1.87× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,110.0 | 1.87× faster |
| log1p | 3 elements | 243.5 | 130.0 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,100.0 | 1.88× faster |
| concatenate | 3 elements | 394.5 | 209.5 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 820.0 | 1.89× faster |
| Array method: astype | 3 elements | 220.6 | 116.7 | 1.89× faster |
| unique: return counts | 512 elements | 7,225.0 | 3,820.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,100.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| in-place power | 1,024 elements | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| logical xor | 3 elements | 251.8 | 132.5 | 1.90× faster |
| integer true divide | 1,024 elements, int64 | 1,232.3 | 647.8 | 1.90× faster |
| arcsin | 3 elements | 244.0 | 128.0 | 1.91× faster |
| integer power | 3 elements, int64 | 241.6 | 126.6 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| arctan | 3 elements | 241.5 | 126.5 | 1.91× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 524.5 | 273.6 | 1.92× faster |
| expm1 | 3 elements | 243.5 | 127.0 | 1.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 6,100.0 | 1.92× faster |
| signbit | 3 elements | 236.0 | 123.0 | 1.92× faster |
| square | 3 elements | 239.0 | 124.5 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,480.0 | 770.0 | 1.92× faster |
| rint | 3 elements | 238.5 | 124.0 | 1.92× faster |
| abs | 1,024 elements | 368.4 | 191.4 | 1.92× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 11,300.0 | 1.93× faster |
| integer floor divide | 3 elements, int64 | 239.7 | 124.1 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 95.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,800.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 630.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,262.8 | 651.4 | 1.94× faster |
| log2 | 3 elements | 239.5 | 123.5 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,700.0 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| copy | 1,024 elements | 470.0 | 241.0 | 1.95× faster |
| isnan | 3 elements | 242.0 | 124.0 | 1.95× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: clip | 512 × 3, float64 | 1,915.0 | 980.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| frombuffer.writable | 3 elements | 186.0 | 95.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| empty like | 1,024 elements | 231.5 | 118.0 | 1.96× faster |
| log | 3 elements | 245.5 | 125.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,814.5 | 1,940.5 | 1.97× faster |
| sign | 1,024 elements | 714.3 | 363.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,700.0 | 1.97× faster |
| isfinite | 3 elements | 239.5 | 121.5 | 1.97× faster |
| exp | 3 elements | 241.5 | 122.5 | 1.97× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,335.0 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 5,650.0 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 4,059.6 | 2,047.9 | 1.98× faster |
| absolute | 1,024 elements | 379.7 | 191.1 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 237.5 | 119.5 | 1.99× faster |
| bitwise or | 3 elements | 240.3 | 120.9 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,335.0 | 3,690.0 | 1.99× faster |
| fmin.different | 3 elements | 238.0 | 119.5 | 1.99× faster |
| where(condition): 1d | 512 elements | 1,195.0 | 600.0 | 1.99× faster |
| isinf | 3 elements | 243.0 | 122.0 | 1.99× faster |
| left shift | 3 elements | 242.9 | 121.9 | 1.99× faster |
| Array method: min | 1,024 elements | 464.7 | 233.2 | 1.99× faster |
| log1p | 1,024 elements | 4,978.0 | 2,492.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 5,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 5,900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 439.9 | 2.00× faster |
| right shift | 3 elements | 242.7 | 121.1 | 2.00× faster |
| integer operator.negative | 1,024 elements, int64 | 383.8 | 190.6 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 187.5 | 2.02× faster |
| integer remainder | 3 elements, int64 | 245.0 | 121.4 | 2.02× faster |
| positive | 3 elements | 216.5 | 107.2 | 2.02× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 315.0 | 2.03× faster |
| exp | 1,024 elements | 3,212.5 | 1,581.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,150.0 | 1,550.0 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| column stack | 1,024 elements | 1,703.0 | 837.5 | 2.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 285.0 | 140.0 | 2.04× faster |
| ceil | 1,024 elements | 369.2 | 181.2 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,300.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| copy | 3 elements | 310.0 | 152.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| less | 3 elements | 247.3 | 121.1 | 2.04× faster |
| Array method: max | 1,024 elements | 479.2 | 234.4 | 2.04× faster |
| integer operator.subtract | 3 elements, int64 | 265.9 | 130.0 | 2.05× faster |
| floor | 1,024 elements | 369.0 | 180.4 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 266.9 | 130.3 | 2.05× faster |
| tan | 3 elements | 218.2 | 106.5 | 2.05× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| bitwise xor | 3 elements | 241.0 | 117.5 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 276.5 | 134.8 | 2.05× faster |
| greater equal | 3 elements | 247.3 | 120.5 | 2.05× faster |
| logical not | 3 elements | 217.2 | 105.8 | 2.05× faster |
| size | 1,024 elements | 199.5 | 97.0 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,900.0 | 2.06× faster |
| cos | 3 elements | 219.1 | 106.4 | 2.06× faster |
| bitwise and | 3 elements | 242.3 | 117.6 | 2.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,200.0 | 2.06× faster |
| integer mod | 3 elements, int64 | 243.5 | 117.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 271.8 | 131.5 | 2.07× faster |
| size | 3 elements | 199.5 | 96.5 | 2.07× faster |
| not equal | 3 elements | 259.9 | 125.6 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 140.0 | 2.07× faster |
| integer greater equal | 3 elements, int64 | 246.9 | 119.1 | 2.07× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 540.0 | 2.07× faster |
| integer less | 3 elements, int64 | 244.4 | 117.8 | 2.07× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| integer equal | 3 elements, int64 | 256.1 | 123.4 | 2.08× faster |
| negative | 1,024 elements | 400.0 | 192.7 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 510.0 | 2.08× faster |
| less equal | 3 elements | 249.7 | 120.0 | 2.08× faster |
| integer operator.add | 3 elements, int64 | 279.3 | 134.2 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| equal | 3 elements | 247.2 | 118.6 | 2.08× faster |
| arccos | 3 elements | 219.4 | 105.1 | 2.09× faster |
| right shift | 1,024 elements | 540.7 | 258.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Array method: astype | 1,024 elements | 460.4 | 220.1 | 2.09× faster |
| left shift | 1,024 elements | 503.3 | 240.6 | 2.09× faster |
| integer greater | 3 elements, int64 | 247.4 | 118.2 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,780.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| hypot | 3 elements | 258.7 | 123.2 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| integer positive | 3 elements, int64 | 215.0 | 102.1 | 2.11× faster |
| greater | 3 elements | 248.4 | 117.5 | 2.11× faster |
| integer less equal | 3 elements, int64 | 250.7 | 118.3 | 2.12× faster |
| integer minimum | 3 elements, int64 | 243.3 | 114.8 | 2.12× faster |
| bitwise not | 3 elements | 212.9 | 100.3 | 2.12× faster |
| Output reuse: power | 512 × 3, float64 | 10,720.0 | 5,050.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| isscalar | 3 elements | 531.5 | 250.0 | 2.13× faster |
| isscalar | 1,024 elements | 528.5 | 248.5 | 2.13× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| maximum | 3 elements | 254.8 | 119.3 | 2.14× faster |
| tan | 1,024 elements | 4,476.2 | 2,095.6 | 2.14× faster |
| invert | 3 elements | 213.5 | 99.9 | 2.14× faster |
| integer absolute | 3 elements, int64 | 218.6 | 102.2 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| integer maximum | 3 elements, int64 | 241.5 | 112.6 | 2.14× faster |
| integer not equal | 3 elements, int64 | 255.1 | 118.9 | 2.15× faster |
| bitwise invert | 3 elements | 225.8 | 105.1 | 2.15× faster |
| operator.left shift | 1,024 elements | 536.6 | 249.4 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.6 | 124.2 | 2.15× faster |
| operator.xor | 3 elements | 268.3 | 124.5 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| sin | 3 elements | 230.2 | 106.6 | 2.16× faster |
| integer negative | 3 elements, int64 | 217.4 | 100.6 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| minimum | 3 elements | 257.5 | 118.8 | 2.17× faster |
| sign | 3 elements | 219.2 | 100.8 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,020.0 | 2.18× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 280.0 | 2.18× faster |
| copysign | 1,024 elements | 704.5 | 323.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| operator.floordiv | 3 elements | 265.3 | 121.4 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 4,800.0 | 2.19× faster |
| operator.right shift | 1,024 elements | 563.8 | 257.6 | 2.19× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,520.0 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 315.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,600.0 | 2.20× faster |
| integer operator.power | 3 elements, int64 | 274.0 | 124.7 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: vecdot | 8 × 3, float64 | 660.0 | 300.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,450.0 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,400.0 | 2.20× faster |
| integer abs | 3 elements, int64 | 217.4 | 98.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 5,700.0 | 2.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,310.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 24,710.0 | 11,065.5 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 5,500.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| copysign | 3 elements | 256.5 | 113.5 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 263.2 | 116.4 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 268.4 | 118.6 | 2.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| vstack | 1,024 elements | 1,597.5 | 705.5 | 2.26× faster |
| sqrt | 3 elements | 222.4 | 98.1 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 457.3 | 201.7 | 2.27× faster |
| column stack | 3 elements | 1,116.0 | 491.0 | 2.27× faster |
| operator.left shift | 3 elements | 268.5 | 118.1 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 267.5 | 117.6 | 2.27× faster |
| atleast 1d | 3 elements | 206.0 | 90.5 | 2.28× faster |
| integer absolute | 1,024 elements, int64 | 456.7 | 200.6 | 2.28× faster |
| negative | 3 elements | 217.2 | 95.0 | 2.29× faster |
| operator.right shift | 3 elements | 277.0 | 121.1 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 269.9 | 117.7 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,100.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 270.0 | 117.6 | 2.30× faster |
| integer floor divide | 1,024 elements, int64 | 1,212.3 | 527.7 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,300.0 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,590.0 | 690.0 | 2.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 208.0 | 90.0 | 2.31× faster |
| reshape | 1,024 elements | 502.5 | 217.0 | 2.32× faster |
| arange | 3 elements | 275.4 | 118.9 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 271.7 | 117.3 | 2.32× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.0 | 119.2 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: fmax | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 23,200.0 | 9,900.0 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,650.0 | 2.35× faster |
| atleast 2d | 1,024 elements | 383.0 | 163.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 227.0 | 96.6 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.negative | 3 elements, int64 | 234.6 | 99.5 | 2.36× faster |
| arccos | 1,024 elements | 4,287.1 | 1,818.2 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 464.9 | 197.1 | 2.36× faster |
| result type | 1,024 elements | 173.0 | 73.3 | 2.36× faster |
| operator.divmod | 1,024 elements | 1,905.6 | 806.9 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 234.1 | 99.1 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| result type | 3 elements | 173.1 | 73.2 | 2.36× faster |
| integer operator.positive | 1,024 elements, int64 | 460.5 | 194.5 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.positive | 3 elements, int64 | 236.5 | 99.8 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer operator.greater | 3 elements, int64 | 276.1 | 116.2 | 2.38× faster |
| Array method: max | 3 elements | 361.4 | 152.0 | 2.38× faster |
| Output reuse: power | 8 × 3, float64 | 595.0 | 250.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| ceil | 3 elements | 217.9 | 91.1 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| divmod | 1,024 elements | 5,182.8 | 2,164.9 | 2.39× faster |
| hypot | 1,024 elements | 4,236.3 | 1,769.2 | 2.39× faster |
| floor | 3 elements | 219.0 | 91.4 | 2.40× faster |
| power | 3 elements | 256.8 | 107.1 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,000.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 750.0 | 2.40× faster |
| atleast 2d | 3 elements | 389.0 | 162.0 | 2.40× faster |
| pow | 3 elements | 258.2 | 107.2 | 2.41× faster |
| 3D vector unary plus | pre-existing rows | 240.7 | 99.9 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,150.0 | 2.41× faster |
| round.decimals | 3 elements | 1,593.0 | 660.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| invert | 1,024 elements | 449.3 | 185.8 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 461.8 | 190.9 | 2.42× faster |
| unravel index | 3 elements | 512.0 | 211.5 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| operator.floordiv | 1,024 elements | 1,203.0 | 496.4 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| bitwise not | 1,024 elements | 452.1 | 186.3 | 2.43× faster |
| absolute | 3 elements | 226.5 | 93.3 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 228.0 | 93.9 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,200.0 | 2.43× faster |
| abs | 3 elements | 226.7 | 93.2 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,950.0 | 4,500.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,585.0 | 650.0 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| integer operator.invert | 1,024 elements, int64 | 454.2 | 185.8 | 2.44× faster |
| round.decimals | 1,024 elements | 2,188.0 | 895.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,300.0 | 3,800.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,150.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,900.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 4,710.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| nonzero | 3 elements | 417.0 | 169.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,700.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| integer divmod | 1,024 elements, int64 | 2,041.4 | 826.0 | 2.47× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 550.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| around.decimals | 1,024 elements | 2,145.5 | 864.5 | 2.48× faster |
| searchsorted | 1,024 elements | 9,221.0 | 3,714.0 | 2.48× faster |
| array equiv | 1,024 elements | 1,251.5 | 503.0 | 2.49× faster |
| full | 1,024 elements | 703.5 | 282.5 | 2.49× faster |
| add | 3 elements | 244.6 | 98.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,795.5 | 717.5 | 2.50× faster |
| multiply | 3 elements | 241.7 | 96.5 | 2.50× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 455.0 | 2.51× faster |
| Array method: prod | 3 elements | 446.0 | 178.0 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 248.1 | 99.0 | 2.51× faster |
| around.decimals | 3 elements | 1,580.5 | 630.0 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| bool | scalar 3 | 185.0 | 73.5 | 2.52× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| bool | scalar 1,024 | 186.0 | 73.5 | 2.53× faster |
| Array method: min | 3 elements | 371.5 | 146.7 | 2.53× faster |
| vstack | 3 elements | 1,246.5 | 492.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,080.0 | 2.54× faster |
| diag | 32 elements | 980.0 | 386.0 | 2.54× faster |
| integer operator.absolute | 3 elements, int64 | 248.6 | 97.9 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,700.0 | 2.54× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,195.0 | 470.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| bitwise invert | 1,024 elements | 475.5 | 186.1 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,850.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| frombuffer | 3 elements | 221.5 | 86.5 | 2.56× faster |
| 3D vector negation | pre-existing rows | 238.4 | 92.8 | 2.57× faster |
| frombuffer | 1,024 elements | 221.0 | 86.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,635.0 | 635.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 950.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,350.0 | 1,685.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| shape | 3 elements | 183.5 | 71.0 | 2.58× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| Array method: any | 3 elements | 715.5 | 276.0 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 4,300.0 | 2.59× faster |
| cos | 1,024 elements | 4,197.7 | 1,618.3 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,700.0 | 2.60× faster |
| shape | 1,024 elements | 183.0 | 70.5 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| diag | 3 elements | 754.0 | 290.0 | 2.60× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,030.0 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,249.9 | 480.0 | 2.60× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,400.0 | 2.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 830.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| array equal | 1,024 elements | 1,078.5 | 411.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,105.0 | 420.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| log2 | 1,024 elements | 3,658.5 | 1,389.5 | 2.63× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| log | 1,024 elements | 3,663.5 | 1,389.0 | 2.64× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,750.0 | 1,420.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Arguments: unique equal nan | 512 elements | 7,340.0 | 2,770.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,900.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| diagonal | 1 × 3 | 502.5 | 189.0 | 2.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 680.0 | 2.66× faster |
| subtract | 3 elements | 255.4 | 95.9 | 2.66× faster |
| sinh | 1,024 elements | 6,426.5 | 2,410.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| ones | 1,024 elements | 782.8 | 292.9 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 690.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.0 | 6,360.0 | 2.68× faster |
| reshape | 3 elements | 529.0 | 197.5 | 2.68× faster |
| sin | 1,024 elements | 4,086.2 | 1,522.5 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 840.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| arctan2 | 1,024 elements | 8,405.4 | 3,120.4 | 2.69× faster |
| full like | 1,024 elements | 854.0 | 316.5 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| diagonal | 32 × 32 | 513.5 | 189.5 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 800.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,000.0 | 4,050.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,080.0 | 765.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,250.0 | 2.72× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,130.0 | 415.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.0 | 4,700.0 | 2.72× faster |
| transpose | 16 × 64 | 310.0 | 113.5 | 2.73× faster |
| 2D vector negation | pre-existing rows | 249.7 | 91.3 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 950.0 | 2.74× faster |
| transpose | 1 × 3 | 312.0 | 114.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,560.0 | 2.74× faster |
| divmod | 3 elements | 548.7 | 200.2 | 2.74× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,550.0 | 930.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.5 | 107.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,130.0 | 2.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,775.0 | 1,010.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| eye | 2 × 2 | 763.0 | 277.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,300.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| stack | 1,024 elements | 1,806.3 | 650.6 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| Output reuse: greater equal | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 835.0 | 300.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,950.0 | 4,650.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,200.0 | 2.79× faster |
| eye | 32 × 32 | 1,026.0 | 366.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| logical xor | 1,024 elements | 852.7 | 301.1 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 900.0 | 2.83× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| outer | 1,024 elements | 6,490.5 | 2,289.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,250.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 400.2 | 140.6 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 3D vector addition | pre-existing rows | 270.1 | 94.8 | 2.85× faster |
| 2D vector addition | pre-existing rows | 266.0 | 93.2 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 280.0 | 2.86× faster |
| normalize | 1,024 elements | 1,871.7 | 654.6 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 500.0 | 2.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,773.5 | 615.5 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,600.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 490.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,180.0 | 1,440.0 | 2.90× faster |
| sort | 3 elements, non-monotonic | 559.0 | 192.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| array equiv | 3 elements | 1,062.0 | 364.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| int64 | scalar 1,024 | 212.0 | 72.5 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,050.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: left shift | 512 × 3, int64 | 820.0 | 280.0 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,805.0 | 615.0 | 2.93× faster |
| all | 1,024 elements | 1,327.6 | 452.2 | 2.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,050.0 | 4,100.0 | 2.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 770.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| count nonzero | 3 elements | 233.0 | 79.0 | 2.95× faster |
| intp | scalar 3 | 212.5 | 72.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| int64 | scalar 3 | 214.5 | 72.5 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 280.0 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 570.0 | 2.96× faster |
| intp | scalar 1,024 | 213.5 | 72.0 | 2.97× faster |
| Array method: sum | 1,024 elements | 508.0 | 171.2 | 2.97× faster |
| 2D vector subtraction | pre-existing rows | 264.7 | 89.0 | 2.97× faster |
| flip | 3 elements | 352.5 | 118.5 | 2.97× faster |
| arange | 1,024 elements | 630.7 | 211.9 | 2.98× faster |
| Arguments: interp period | 512 elements | 9,525.0 | 3,200.0 | 2.98× faster |
| flip | 1,024 elements | 350.0 | 117.5 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,250.0 | 4,100.0 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 5,100.0 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.0 | 5,300.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.3 | 89.0 | 3.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 610.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,200.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,050.0 | 3.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,389.1 | 456.1 | 3.05× faster |
| squeeze | 1 × 3 | 233.0 | 76.5 | 3.05× faster |
| trace | 32 × 32 | 765.5 | 251.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 340.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,350.0 | 3.06× faster |
| isneginf | 1,024 elements | 1,107.0 | 361.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.0 | 90.4 | 3.09× faster |
| 3D vector subtraction | pre-existing rows | 280.3 | 90.7 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| Array protocol: iter | 3 int64 elements | 479.0 | 154.9 | 3.09× faster |
| integer power | 1,024 elements, int64 | 1,506.5 | 486.9 | 3.09× faster |
| array equal | 3 elements | 844.5 | 272.5 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 5,000.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,950.0 | 3.10× faster |
| positive | 1,024 elements | 641.3 | 206.4 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 695.0 | 3.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,516.3 | 487.7 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 499.9 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| frombuffer.offset | 3 elements | 414.5 | 132.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 610.0 | 3.15× faster |
| stack | 3 elements | 1,304.1 | 414.2 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,350.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| integer pow | 1,024 elements, int64 | 1,606.4 | 509.3 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,150.0 | 4,800.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,000.0 | 3.16× faster |
| random.randint | 1,024 elements | 8,804.0 | 2,785.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,449.5 | 2,350.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| trace | 1 × 3 | 760.0 | 238.5 | 3.19× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| fliplr | 3 elements | 284.5 | 89.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| flatnonzero | 3 elements | 749.5 | 234.0 | 3.20× faster |
| Array method: any | 1,024 elements | 861.0 | 268.5 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| broadcast arrays | 1,024 elements | 937.0 | 291.5 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,900.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,578.5 | 5,441.1 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 665.0 | 3.23× faster |
| Output reuse: sum | 512 × 3, float64 | 5,545.0 | 1,710.0 | 3.24× faster |
| ix  | 1,024 elements | 1,668.2 | 514.1 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,950.0 | 4,600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| fliplr | 1,024 elements | 283.0 | 87.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,480.0 | 1,060.0 | 3.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 630.0 | 3.29× faster |
| frombuffer.offset | 1,024 elements | 429.0 | 130.5 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,950.0 | 1,500.0 | 3.30× faster |
| Array method: sum | 3 elements | 359.7 | 109.0 | 3.30× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 300.0 | 3.30× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,255.0 | 380.0 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 495.2 | 149.6 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,050.0 | 3.32× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,651.5 | 497.4 | 3.32× faster |
| matmul | 3 elements | 477.7 | 143.8 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 540.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,250.0 | 3.33× faster |
| integer mod | 1,024 elements, int64 | 1,638.8 | 491.5 | 3.33× faster |
| 3D vector addition | indexed row, tuple as left operand | 531.7 | 159.0 | 3.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,565.0 | 2,260.0 | 3.35× faster |
| ix  | 3 elements | 1,662.5 | 496.5 | 3.35× faster |
| Array method: prod | 1,024 elements | 1,689.0 | 504.0 | 3.35× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,835.0 | 4,720.0 | 3.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,815.0 | 4,710.0 | 3.36× faster |
| Arguments: std correction | 512 × 3, float64 | 15,815.0 | 4,710.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.0 | 152.5 | 3.36× faster |
| diff | 1,024 elements | 1,619.5 | 481.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 511.0 | 151.7 | 3.37× faster |
| argmax | 1,024 elements | 1,049.0 | 311.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 290.0 | 3.38× faster |
| 2D vector addition | indexed row, tuple as left operand | 536.1 | 158.3 | 3.39× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 512.3 | 151.0 | 3.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 610.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: std | 512 × 3, float64 | 16,545.0 | 4,860.0 | 3.40× faster |
| random.rand | 3 elements | 443.0 | 130.0 | 3.41× faster |
| broadcast arrays | 3 elements | 930.5 | 273.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.1 | 148.8 | 3.42× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| moveaxis | 1 × 3 | 2,018.0 | 586.5 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.9 | 146.7 | 3.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,100.0 | 900.0 | 3.44× faster |
| moveaxis | 16 × 64 | 2,019.0 | 586.0 | 3.45× faster |
| integer divide | 3 elements, int64 | 511.2 | 148.2 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.0 | 153.6 | 3.46× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.2 | 149.0 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.6 | 153.0 | 3.46× faster |
| log10 | 1,024 elements | 5,221.5 | 1,506.0 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 532.9 | 153.2 | 3.48× faster |
| nonzero | 1,024 elements | 2,289.0 | 658.0 | 3.48× faster |
| integer remainder | 1,024 elements, int64 | 1,714.3 | 490.9 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.3 | 153.5 | 3.49× faster |
| integer true divide | 3 elements, int64 | 514.1 | 147.1 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.3 | 149.1 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 536.0 | 153.3 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| meshgrid | two 32-element vectors | 7,819.0 | 2,231.5 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,750.0 | 3.51× faster |
| cumprod | 1,024 elements | 4,635.1 | 1,318.9 | 3.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 950.0 | 3.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,495.0 | 2,125.0 | 3.53× faster |
| ones like | 1,024 elements | 1,019.5 | 288.0 | 3.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 550.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 1,960.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| remainder | 1,024 elements | 4,903.6 | 1,377.8 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 600.0 | 3.57× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 280.0 | 3.57× faster |
| mod | 1,024 elements | 4,933.6 | 1,380.7 | 3.57× faster |
| where | 3 elements | 483.5 | 135.3 | 3.57× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,595.0 | 1,565.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| ravel multi index | 3 elements | 608.5 | 170.0 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 539.3 | 150.6 | 3.58× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,295.0 | 360.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| linspace: dtype=bool | 512 samples | 3,800.0 | 1,055.0 | 3.60× faster |
| identity | 32 × 32 | 1,414.0 | 392.0 | 3.61× faster |
| diff | 3 elements | 1,429.5 | 396.0 | 3.61× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,805.0 | 500.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,975.0 | 1,920.0 | 3.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,100.0 | 3.64× faster |
| squared distance | 1,024 elements | 1,265.3 | 346.9 | 3.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,725.0 | 470.0 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 580.0 | 3.68× faster |
| 2D vector subtraction | existing row, tuple as left operand | 439.9 | 119.5 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| linspace: retstep=True | 512 samples | 3,220.0 | 870.0 | 3.70× faster |
| identity | 2 × 2 | 1,106.0 | 298.5 | 3.71× faster |
| where | 1,024 elements | 1,108.4 | 299.1 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| linspace: dtype=int64 | 512 samples | 4,180.0 | 1,120.0 | 3.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| integer operator.true divide | 3 elements, int64 | 553.8 | 148.0 | 3.74× faster |
| flatnonzero | 1,024 elements | 2,706.0 | 722.5 | 3.75× faster |
| fromiter | 1,024 elements | 13,500.5 | 3,602.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| take | 3 elements | 690.0 | 184.0 | 3.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.1 | 112.5 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 360.0 | 3.78× faster |
| 2D vector addition | existing row, tuple as left operand | 434.9 | 115.1 | 3.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 700.0 | 3.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| linalg.norm | 1,024 elements | 1,201.3 | 316.9 | 3.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.4 | 118.3 | 3.81× faster |
| isposinf | 1,024 elements | 1,378.5 | 361.5 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| rollaxis | 1 × 3 | 499.0 | 130.5 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 436.3 | 114.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| broadcast shapes | 3 elements | 904.0 | 235.5 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 1,000.0 | 3.85× faster |
| radians | 1,024 elements | 1,187.0 | 308.1 | 3.85× faster |
| 3D vector addition | existing row, tuple as left operand | 452.1 | 117.2 | 3.86× faster |
| broadcast shapes | 1,024 elements | 910.5 | 236.0 | 3.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 440.5 | 114.1 | 3.86× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 360.0 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as right operand | 454.7 | 117.6 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 800.0 | 3.88× faster |
| hstack | 1,024 elements | 1,395.4 | 359.7 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| 2D vector addition | existing row, tuple as right operand | 438.2 | 112.8 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 438.2 | 112.7 | 3.89× faster |
| vecdot | 3 elements | 426.5 | 109.5 | 3.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,240.0 | 575.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.4 | 115.4 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| Array method: all | 3 elements | 603.9 | 153.9 | 3.92× faster |
| Output reuse: mean | 512 × 3, float64 | 6,750.0 | 1,720.0 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 455.6 | 115.9 | 3.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 320.0 | 3.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.8 | 108.6 | 3.94× faster |
| rollaxis | 16 × 64 | 517.5 | 131.0 | 3.95× faster |
| 3D vector addition | existing row, tuple as right operand | 449.8 | 113.4 | 3.97× faster |
| rad2deg | 1,024 elements | 1,188.4 | 297.3 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 850.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 850.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 370.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| degrees | 1,024 elements | 1,191.7 | 297.6 | 4.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,050.0 | 1,260.0 | 4.01× faster |
| matmul | 1,024 elements | 889.6 | 221.8 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 458.6 | 114.2 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,060.0 | 1,260.0 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.0 | 1,260.0 | 4.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,055.0 | 1,250.0 | 4.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,280.0 | 6,490.0 | 4.05× faster |
| integer operator.matmul | 3 elements, int64 | 506.1 | 124.9 | 4.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| deg2rad | 1,024 elements | 1,251.2 | 307.8 | 4.06× faster |
| repeat | 1,024 elements | 1,864.5 | 458.5 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,500.0 | 2,310.0 | 4.11× faster |
| full like | 3 elements | 609.0 | 148.0 | 4.11× faster |
| std | 1,024 elements | 5,909.5 | 1,435.5 | 4.12× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 865.0 | 210.0 | 4.12× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,210.0 | 7,090.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 800.0 | 4.12× faster |
| expand dims | 3 elements | 1,187.0 | 287.5 | 4.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| broadcast to | 1,024 elements | 1,598.5 | 385.5 | 4.15× faster |
| expand dims | 1,024 elements | 1,190.5 | 287.0 | 4.15× faster |
| around | 1,024 elements | 901.5 | 217.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| ptp | 1,024 elements | 1,562.5 | 375.0 | 4.17× faster |
| zeros like: dtype=bool | 8 elements | 835.0 | 200.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,715.0 | 410.0 | 4.18× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,290.0 | 7,215.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 950.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,850.0 | 4.21× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,990.0 | 710.0 | 4.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.0 | 850.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| full | 3 elements | 480.0 | 113.5 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,505.0 | 2,010.0 | 4.23× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 545.0 | 4.24× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 940.0 | 4.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.6 | 109.8 | 4.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| broadcast to | 3 elements | 1,657.0 | 387.5 | 4.28× faster |
| operator.matmul | 3 elements | 432.0 | 101.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| clip | 1,024 elements | 1,633.5 | 379.9 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| unique: return index | 512 elements | 8,560.0 | 1,980.0 | 4.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,817.0 | 5,027.8 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.0 | 450.0 | 4.36× faster |
| cumsum | 1,024 elements | 4,460.0 | 1,020.5 | 4.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,840.0 | 420.0 | 4.38× faster |
| meshgrid | two 3-element vectors | 7,161.5 | 1,631.5 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| array split | 1,024 elements | 4,478.0 | 1,016.5 | 4.41× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 340.0 | 4.41× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 580.0 | 4.41× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 190.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 200.0 | 4.45× faster |
| bincount | 1,024 elements | 1,291.0 | 290.0 | 4.45× faster |
| Array protocol: iter | 1,024 int64 elements | 22,446.0 | 5,029.4 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,500.0 | 2,800.0 | 4.46× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 670.0 | 4.48× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,180.0 | 6,070.0 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| array split | 3 elements | 3,823.5 | 849.5 | 4.50× faster |
| interp.unordered | 3 elements | 551.0 | 122.0 | 4.52× faster |
| round | 1,024 elements | 873.9 | 193.4 | 4.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,610.0 | 1,020.0 | 4.52× faster |
| repeat | 3 elements | 633.0 | 140.0 | 4.52× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,330.1 | 3,390.0 | 4.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 800.0 | 4.56× faster |
| Arguments: var correction | 512 × 3, float64 | 15,435.0 | 3,380.0 | 4.57× faster |
| Output reuse: var | 512 × 3, float64 | 15,995.0 | 3,500.0 | 4.57× faster |
| vecdot | 1,024 elements | 846.5 | 184.5 | 4.59× faster |
| 2D vector cross product | pre-existing rows | 360.3 | 78.4 | 4.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,025.0 | 4.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,385.0 | 3,340.0 | 4.61× faster |
| split | 1,024 elements | 5,038.5 | 1,093.0 | 4.61× faster |
| Output reuse: stack | 512 × 3, float64 | 4,980.0 | 1,080.0 | 4.61× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.0 | 1,120.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 280.0 | 4.64× faster |
| distance | 1,024 elements | 1,841.0 | 395.8 | 4.65× faster |
| split | 3 elements | 4,375.0 | 940.5 | 4.65× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 530.0 | 4.66× faster |
| interp | 3 elements | 550.5 | 118.0 | 4.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,345.0 | 500.0 | 4.69× faster |
| interp | 1,024 elements | 3,270.5 | 694.5 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| Output reuse: prod | 512 × 3, float64 | 4,545.0 | 960.0 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,300.0 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,300.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| dot | 3 elements | 360.8 | 75.5 | 4.78× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 210.0 | 4.81× faster |
| 3D vector dot product | pre-existing rows | 360.8 | 74.9 | 4.82× faster |
| argwhere | 1,024 elements | 3,604.9 | 748.0 | 4.82× faster |
| zeros like: dtype=float | 512 elements | 1,015.0 | 210.0 | 4.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| Array method: mean | 1,024 elements | 1,543.5 | 316.5 | 4.88× faster |
| array | 1,024 elements | 18,664.0 | 3,819.8 | 4.89× faster |
| Output reuse: round | 8 × 3, float64 | 760.0 | 155.0 | 4.90× faster |
| prod | 1,024 elements | 2,206.5 | 450.0 | 4.90× faster |
| operator.matmul | 1,024 elements | 865.5 | 176.5 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 360.0 | 4.92× faster |
| diagflat | 32 elements | 2,608.5 | 529.5 | 4.93× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 480.0 | 4.96× faster |
| inner | 3 elements | 456.5 | 92.0 | 4.96× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,045.0 | 210.0 | 4.98× faster |
| determinant | 32 × 32 | 6,268.6 | 1,256.6 | 4.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,775.0 | 355.0 | 5.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 350.0 | 5.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,230.0 | 640.0 | 5.05× faster |
| 2D vector dot product | pre-existing rows | 374.8 | 74.1 | 5.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,975.0 | 580.0 | 5.13× faster |
| Output reuse: take | 512 × 3, float64 | 2,155.0 | 420.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,735.0 | 920.0 | 5.15× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,960.0 | 380.0 | 5.16× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,610.0 | 500.0 | 5.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,820.0 | 540.0 | 5.22× faster |
| dot | 1,024 elements | 803.5 | 153.4 | 5.24× faster |
| inner | 1,024 elements | 930.5 | 177.5 | 5.24× faster |
| Array method: mean | 3 elements | 1,400.0 | 265.5 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| amin | 1,024 elements | 1,051.0 | 197.7 | 5.32× faster |
| squared length | 1,024 elements | 825.8 | 155.3 | 5.32× faster |
| amax | 1,024 elements | 1,050.2 | 195.8 | 5.36× faster |
| 2D vector squared length | pre-existing rows | 395.1 | 73.6 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| linalg.det | 32 × 32 | 6,353.0 | 1,178.9 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 185.0 | 5.41× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| ones | 3 elements | 544.5 | 99.3 | 5.48× faster |
| 3D vector squared length | pre-existing rows | 408.5 | 74.4 | 5.49× faster |
| hstack | 3 elements | 922.2 | 167.2 | 5.52× faster |
| squared length | 3 elements | 391.6 | 70.8 | 5.53× faster |
| argmin | 1,024 elements | 1,048.5 | 189.0 | 5.55× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 360.0 | 5.56× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,540.0 | 1,710.0 | 5.58× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,010.0 | 180.0 | 5.61× faster |
| isclose | 1,024 elements | 10,300.0 | 1,824.0 | 5.65× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,010.0 | 530.0 | 5.68× faster |
| Output reuse: isneginf | 8 × 3, float64 | 855.0 | 150.0 | 5.70× faster |
| Arguments: unique options | 512 elements | 16,455.0 | 2,860.0 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,177.2 | 204.0 | 5.77× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,675.0 | 1,330.0 | 5.77× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,360.0 | 1,270.0 | 5.80× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,400.0 | 930.0 | 5.81× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,635.0 | 280.0 | 5.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,900.0 | 2,880.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,808.0 | 647.5 | 5.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,345.0 | 1,750.0 | 5.91× faster |
| Output reuse: all | 8 × 3, float64 | 1,305.0 | 220.0 | 5.93× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,430.0 | 5.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,130.0 | 1,700.0 | 5.96× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,135.0 | 190.0 | 5.97× faster |
| zeros like | 1,024 elements | 909.3 | 151.8 | 5.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,129.9 | 1,690.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 450.0 | 6.02× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,025.0 | 170.0 | 6.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 480.0 | 6.04× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| Output reuse: amax | 8 × 3, float64 | 1,455.0 | 240.0 | 6.06× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,945.0 | 320.0 | 6.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,345.0 | 220.0 | 6.11× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 210.0 | 6.14× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 280.0 | 6.14× faster |
| around | 3 elements | 735.5 | 119.5 | 6.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| argmax | 3 elements | 779.5 | 125.5 | 6.21× faster |
| argmin | 3 elements | 773.5 | 124.5 | 6.21× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,940.0 | 470.0 | 6.26× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,900.0 | 6.26× faster |
| unique: return index | 8 elements | 2,820.0 | 450.0 | 6.27× faster |
| random.uniform | 3 elements | 1,116.5 | 177.5 | 6.29× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 175.0 | 6.34× faster |
| sum | 1,024 elements | 1,104.8 | 172.7 | 6.40× faster |
| linspace | 1,024 elements | 3,181.3 | 496.1 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,520.0 | 2,380.0 | 6.52× faster |
| linspace: dtype=float64 | 8 samples | 3,000.0 | 460.0 | 6.52× faster |
| outer | 3 elements | 1,105.5 | 169.5 | 6.52× faster |
| linspace: dtype=int64 | 8 samples | 3,460.0 | 530.0 | 6.53× faster |
| diagflat | 3 elements | 2,314.5 | 354.5 | 6.53× faster |
| searchsorted | 3 elements | 648.5 | 97.0 | 6.69× faster |
| round | 3 elements | 661.1 | 98.4 | 6.72× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,800.0 | 1,900.0 | 6.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| tile | 1,024 elements | 2,205.0 | 322.5 | 6.84× faster |
| ptp | 3 elements | 1,371.0 | 200.5 | 6.84× faster |
| isneginf | 3 elements | 832.0 | 121.5 | 6.85× faster |
| ones like | 3 elements | 811.0 | 118.0 | 6.87× faster |
| linspace: dtype=bool | 8 samples | 3,235.0 | 470.0 | 6.88× faster |
| allclose | 1,024 elements | 11,404.0 | 1,648.0 | 6.92× faster |
| Arguments: interp period | 8 elements | 5,730.0 | 820.0 | 6.99× faster |
| argsort | 3 elements, non-monotonic | 908.5 | 130.0 | 6.99× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,265.0 | 180.0 | 7.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 1,000.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,775.0 | 250.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 1,700.0 | 7.12× faster |
| zeros like | 3 elements | 673.1 | 94.2 | 7.15× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 390.0 | 7.15× faster |
| any | 3 elements | 1,199.0 | 167.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 350.0 | 7.37× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,490.0 | 470.0 | 7.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 900.0 | 7.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 140.0 | 7.64× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 180.0 | 7.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.0 | 900.0 | 7.72× faster |
| nansum | 1,024 elements, finite/NaN | 4,375.5 | 565.5 | 7.74× faster |
| prod | 3 elements | 980.0 | 126.0 | 7.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| cumsum | 3 elements | 1,074.0 | 137.5 | 7.81× faster |
| 2D vector squared distance | pre-existing rows | 610.9 | 78.2 | 7.81× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,525.0 | 3,645.0 | 7.83× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 230.0 | 7.87× faster |
| 3D vector squared distance | pre-existing rows | 615.3 | 77.7 | 7.92× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,570.0 | 3,470.0 | 7.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,070.0 | 1,770.0 | 7.95× faster |
| interp.unordered | 1,024 elements | 47,024.0 | 5,859.5 | 8.03× faster |
| isposinf | 3 elements | 1,010.0 | 124.0 | 8.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 900.0 | 8.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,150.0 | 3,430.0 | 8.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 900.0 | 8.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,105.0 | 3,410.0 | 8.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,785.0 | 3,490.0 | 8.25× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,655.0 | 3,470.0 | 8.26× faster |
| amax | 3 elements | 918.3 | 111.2 | 8.26× faster |
| any | 1,024 elements | 1,382.5 | 167.0 | 8.28× faster |
| cumprod | 3 elements | 977.2 | 117.6 | 8.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| indices | 2 × 2 | 1,752.0 | 209.0 | 8.38× faster |
| squared distance | 3 elements | 616.5 | 73.5 | 8.39× faster |
| amin | 3 elements | 920.3 | 109.1 | 8.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,805.0 | 3,645.0 | 8.45× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 220.0 | 8.55× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 31,020.0 | 3,629.9 | 8.55× faster |
| mean | 1,024 elements | 1,893.5 | 221.0 | 8.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| interp.periodic | 3 elements | 5,795.0 | 662.5 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| sum | 3 elements | 960.7 | 109.6 | 8.77× faster |
| clip | 3 elements | 1,306.8 | 147.0 | 8.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 750.0 | 8.93× faster |
| cross | 1,024 × 3 | 16,264.0 | 1,813.0 | 8.97× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,075.0 | 1,120.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,725.0 | 190.0 | 9.08× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,460.0 | 270.0 | 9.11× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,355.0 | 255.0 | 9.24× faster |
| roll | 1,024 elements | 4,516.5 | 487.5 | 9.26× faster |
| 2D vector length (norm) | pre-existing rows | 751.7 | 80.1 | 9.38× faster |
| 3D vector length (norm) | pre-existing rows | 754.9 | 80.0 | 9.44× faster |
| linalg.norm | 3 elements | 759.2 | 79.9 | 9.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| fabs | 1,024 elements | 2,246.0 | 230.5 | 9.74× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 240.0 | 9.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,865.0 | 890.0 | 9.96× faster |
| Output reuse: any | 512 × 3, float64 | 5,200.0 | 520.0 | 10.00× faster |
| distance | 3 elements | 1,052.6 | 104.6 | 10.06× faster |
| all | 3 elements | 1,145.4 | 113.6 | 10.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,935.0 | 190.0 | 10.18× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,667.0 | 1,868.5 | 10.53× faster |
| 2D vector distance | pre-existing rows | 1,123.6 | 106.3 | 10.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| nansum | 3 elements, finite/NaN | 2,344.5 | 220.5 | 10.63× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,115.0 | 195.0 | 10.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,945.0 | 1,190.0 | 10.88× faster |
| mean | 3 elements | 1,726.5 | 157.0 | 11.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 280.0 | 11.00× faster |
| Output reuse: all | 512 × 3, float64 | 5,285.0 | 480.0 | 11.01× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| 3D vector distance | pre-existing rows | 1,170.9 | 104.7 | 11.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,784.5 | 1,658.0 | 11.33× faster |
| determinant | 3 × 3 | 1,509.8 | 131.8 | 11.46× faster |
| linalg.det | 3 × 3 | 1,514.2 | 132.1 | 11.46× faster |
| normalize | 3 elements | 1,176.2 | 101.9 | 11.54× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 455.0 | 11.56× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 470.0 | 11.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 230.0 | 11.96× faster |
| 2D vector normalization | pre-existing rows | 1,193.9 | 99.8 | 11.96× faster |
| linspace | 3 elements | 2,423.8 | 198.0 | 12.24× faster |
| 3D vector normalization | pre-existing rows | 1,253.2 | 101.9 | 12.30× faster |
| random.randint | 3 elements | 2,745.0 | 221.0 | 12.42× faster |
| unique: return counts | 8 elements | 5,145.0 | 410.0 | 12.55× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,125.0 | 2,170.0 | 12.96× faster |
| argwhere | 3 elements | 1,624.3 | 122.6 | 13.25× faster |
| roll | 3 elements | 4,280.0 | 321.0 | 13.33× faster |
| Arguments: unique equal nan | 8 elements | 5,275.0 | 390.0 | 13.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,690.0 | 560.0 | 13.73× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,515.0 | 2,140.0 | 13.79× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,730.0 | 630.0 | 13.86× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 390.0 | 13.95× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,445.0 | 2,180.0 | 13.97× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,275.0 | 590.0 | 14.03× faster |
| tile | 3 elements | 1,987.0 | 141.5 | 14.04× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,625.0 | 2,100.0 | 14.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,600.0 | 2,165.0 | 14.13× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,865.0 | 2,100.0 | 14.22× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,615.0 | 2,250.0 | 14.50× faster |
| Arguments: var correction | 8 × 3, float64 | 5,385.0 | 370.0 | 14.55× faster |
| Arguments: unique options | 8 elements | 8,655.0 | 590.0 | 14.67× faster |
| mean function: out | 512 × 4 × 3, float64 | 32,005.0 | 2,180.0 | 14.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,735.0 | 380.0 | 15.09× faster |
| nanmax | 3 elements, finite/NaN | 1,662.5 | 109.5 | 15.18× faster |
| nanmin | 3 elements, finite/NaN | 1,681.0 | 109.5 | 15.35× faster |
| Array protocol: contains | 3 int64 elements | 996.1 | 64.6 | 15.42× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,625.0 | 360.0 | 15.62× faster |
| Arguments: std correction | 8 × 3, float64 | 5,640.0 | 350.0 | 16.11× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,345.0 | 320.0 | 16.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 29,570.0 | 1,690.0 | 17.50× faster |
| unique | 1,024 elements | 8,192.2 | 466.3 | 17.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,205.0 | 1,600.0 | 17.63× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 29,245.0 | 1,560.0 | 18.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 29,260.0 | 1,560.0 | 18.76× faster |
| unique | 3 elements | 4,700.0 | 222.2 | 21.15× faster |
| std | 3 elements | 5,120.5 | 233.0 | 21.98× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,280.0 | 810.0 | 22.57× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,480.0 | 680.0 | 28.65× faster |
| unique: axis=0, return counts | 512 × 2 | 134,545.0 | 4,340.0 | 31.00× faster |
| unique: axis=0, return index | 8 × 2 | 16,050.0 | 510.0 | 31.47× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,705.0 | 4,865.0 | 31.80× faster |
| isclose | 3 elements | 8,792.5 | 264.0 | 33.30× faster |
| unique: axis=0, return counts | 8 × 2 | 18,105.0 | 530.0 | 34.16× faster |
| unique: axis=0, return index | 512 × 2 | 139,174.9 | 3,900.0 | 35.69× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 195,900.1 | 5,039.9 | 38.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 28,970.0 | 700.0 | 41.39× faster |
| allclose | 3 elements | 9,476.5 | 153.0 | 61.94× faster |
| 3D vector cross product | pre-existing rows | 11,667.0 | 99.6 | 117.14× faster |
| Array protocol: repr | 3 int64 elements | 12,915.0 | 107.9 | 119.69× faster |
| cross | 3 elements | 11,570.0 | 96.0 | 120.52× faster |
| coplanar | 4 points | 13,560.0 | 50.5 | 268.51× faster |
| coplanar | 1,024 points | 702,508.6 | 977.5 | 718.68× faster |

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
