# nvarray full benchmark (aarch64, linux)

**2026-12-16 12:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.80× faster** · Average nvarray vs NumPy: **4.34× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 70.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.0 | 71.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 69.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 68.5 | 69.5 | 1.01× slower |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.7 | 53.5 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,793.0 | 85,391.0 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 53.4 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 225.1 | 213.1 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,123.0 | 16,119.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,691.5 | 73,110.5 | 1.06× faster |
| Array method: tolist | 3 elements | 134.2 | 126.1 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 98.0 | 91.3 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,252.0 | 68,840.5 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.5 | 210.5 | 1.11× faster |
| Array method: transpose | 3 elements | 180.5 | 161.5 | 1.12× faster |
| nvarray | 1,024 elements | 229.7 | 203.7 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,236.5 | 51,316.0 | 1.13× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 184.5 | 160.5 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 295.2 | 252.1 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.2 | 1,065.1 | 1.18× faster |
| Array method: reshape | 1,024 elements | 181.0 | 151.5 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 125.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 3 elements | 120.1 | 95.5 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,425.7 | 1,116.3 | 1.28× faster |
| zeros | 1,024 elements | 215.8 | 167.2 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 119.8 | 90.9 | 1.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,425.0 | 10,140.0 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,280.1 | 9,845.0 | 1.35× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| Array method: reshape | 3 elements | 180.8 | 131.0 | 1.38× faster |
| nvarray | 3 elements | 142.1 | 101.9 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,210.0 | 9,400.0 | 1.41× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| empty | 1,024 elements | 166.5 | 113.5 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,941.6 | 1,975.4 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| sqrt | 1,024 elements | 596.8 | 396.4 | 1.51× faster |
| multiply | 1,024 elements | 454.6 | 299.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 81.0 | 1.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,700.0 | 1.53× faster |
| float64 | scalar 1,024 | 125.0 | 81.5 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| indices | 32 × 32 | 2,376.5 | 1,533.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| zeros | 3 elements | 142.5 | 91.6 | 1.56× faster |
| empty | 3 elements | 144.1 | 92.6 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 420.6 | 269.6 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| random.rand | 1,024 elements | 3,824.5 | 2,447.0 | 1.56× faster |
| arctan | 1,024 elements | 3,408.5 | 2,171.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| array | 3 elements | 239.5 | 152.4 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,975.0 | 3,160.0 | 1.57× faster |
| iterable | 3 elements | 113.0 | 71.5 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 2,543.9 | 1,606.1 | 1.58× faster |
| iterable | 1,024 elements | 115.0 | 72.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| integer multiply | 1,024 elements, int64 | 626.7 | 390.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer less | 1,024 elements, int64 | 417.1 | 258.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,850.0 | 3,000.0 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 580.0 | 1.62× faster |
| random.seed | seed value | 1,546.0 | 951.5 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,000.0 | 3,690.0 | 1.63× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,310.0 | 3,880.0 | 1.63× faster |
| floor divide | 1,024 elements | 4,854.9 | 2,980.2 | 1.63× faster |
| isinf | 1,024 elements | 363.0 | 222.5 | 1.63× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 487.4 | 298.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 445.9 | 271.6 | 1.64× faster |
| integer less equal | 1,024 elements, int64 | 422.2 | 257.1 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 422.2 | 257.1 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| trunc | 3 elements | 240.5 | 146.0 | 1.65× faster |
| equal | 1,024 elements | 421.8 | 255.4 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| less equal | 1,024 elements | 423.3 | 256.2 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| greater equal | 1,024 elements | 425.3 | 256.9 | 1.66× faster |
| less | 1,024 elements | 428.0 | 258.4 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Array method: copy | 3 elements | 179.5 | 107.7 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,200.0 | 720.0 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 451.7 | 269.7 | 1.67× faster |
| greater | 1,024 elements | 431.0 | 257.1 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| isnan | 1,024 elements | 377.5 | 224.5 | 1.68× faster |
| operator.xor | 1,024 elements | 507.0 | 301.2 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 285.0 | 1.68× faster |
| radians | 3 elements | 244.3 | 144.9 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| deg2rad | 3 elements | 234.6 | 138.5 | 1.69× faster |
| mod | 3 elements | 274.4 | 161.9 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 457.6 | 269.9 | 1.70× faster |
| remainder | 3 elements | 277.7 | 163.4 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| fabs | 3 elements | 236.0 | 138.5 | 1.70× faster |
| integer equal | 1,024 elements, int64 | 439.1 | 257.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 350.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 350.0 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 490.0 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| not equal | 1,024 elements | 462.7 | 269.9 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 360.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| bitwise and | 1,024 elements | 530.3 | 307.2 | 1.73× faster |
| Array method: copy | 1,024 elements | 352.2 | 203.9 | 1.73× faster |
| fromiter | 3 elements | 428.0 | 247.5 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,200.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 473.0 | 272.3 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 524.8 | 301.4 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 5,500.0 | 1.75× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.4 | 260.1 | 1.75× faster |
| Array method: flatten | 1,024 elements | 336.9 | 192.8 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| concatenate | 1,024 elements | 687.5 | 392.0 | 1.75× faster |
| arcsinh | 1,024 elements | 7,070.5 | 4,026.5 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 444.6 | 251.6 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 5,960.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: maximum | 512 × 3, float64 | 870.0 | 490.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 410.0 | 1.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 692.1 | 388.0 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: rint | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| bitwise or | 1,024 elements | 519.0 | 290.6 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 1,130.0 | 1.79× faster |
| sin out | 8 elements | 340.0 | 190.0 | 1.79× faster |
| expm1 | 3 elements | 241.0 | 134.5 | 1.79× faster |
| trunc | 1,024 elements | 398.0 | 222.0 | 1.79× faster |
| ndim | 3 elements | 161.5 | 90.0 | 1.79× faster |
| Array method: flatten | 3 elements | 185.8 | 103.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| bitwise xor | 1,024 elements | 518.4 | 287.4 | 1.80× faster |
| arcsinh | 3 elements | 252.0 | 139.5 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,220.0 | 1.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: take clip | 512 × 3, float64 | 1,900.0 | 1,050.0 | 1.81× faster |
| Array method: all | 1,024 elements | 864.7 | 477.7 | 1.81× faster |
| unique: return counts | 512 elements | 7,410.0 | 4,090.0 | 1.81× faster |
| divide | 1,024 elements | 483.4 | 266.4 | 1.81× faster |
| integer operator.equal | 1,024 elements, int64 | 470.0 | 258.8 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.6 | 127.4 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| ndim | 1,024 elements | 162.5 | 89.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 320.0 | 175.0 | 1.83× faster |
| floor divide | 3 elements | 282.7 | 154.4 | 1.83× faster |
| logical or | 1,024 elements | 772.1 | 421.2 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| sinh | 3 elements | 254.0 | 138.5 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 530.8 | 288.1 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| degrees | 3 elements | 234.3 | 126.8 | 1.85× faster |
| logical and | 1,024 elements | 776.8 | 420.1 | 1.85× faster |
| exp | 1,024 elements | 3,209.0 | 1,734.0 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 535.6 | 288.6 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: fromiter count | 8 Python integers | 650.0 | 350.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| empty like | 3 elements | 208.5 | 112.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 430.0 | 230.0 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 193.5 | 103.5 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| log10 | 3 elements | 242.5 | 129.5 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,370.0 | 730.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 446.2 | 237.6 | 1.88× faster |
| frombuffer.writable | 3 elements | 192.5 | 102.5 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| integer add | 3 elements, int64 | 258.7 | 137.6 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 490.1 | 260.2 | 1.88× faster |
| fmin | 1,024 elements | 451.0 | 239.0 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,850.0 | 980.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,555.3 | 2,411.4 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,600.0 | 5,600.0 | 1.89× faster |
| concatenate | 3 elements | 396.0 | 209.0 | 1.89× faster |
| true divide | 1,024 elements | 483.9 | 255.2 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 500.0 | 1.90× faster |
| arctan | 3 elements | 240.5 | 126.5 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| log1p | 3 elements | 244.5 | 128.5 | 1.90× faster |
| operator.divmod | 3 elements | 608.0 | 318.9 | 1.91× faster |
| fmax | 1,024 elements | 457.0 | 239.5 | 1.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| log | 3 elements | 236.0 | 123.5 | 1.91× faster |
| arcsin | 3 elements | 248.5 | 130.0 | 1.91× faster |
| true divide | 3 elements | 255.4 | 133.6 | 1.91× faster |
| Arguments: bincount weights | 8 elements | 440.0 | 230.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 394.7 | 205.6 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| random.uniform | 1,024 elements | 4,858.5 | 2,525.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| copy | 1,024 elements | 457.5 | 237.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| exp | 3 elements | 240.5 | 124.5 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 425.0 | 220.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| integer multiply | 3 elements, int64 | 260.3 | 133.8 | 1.95× faster |
| rad2deg | 3 elements | 237.6 | 122.1 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.5 | 206.0 | 1.95× faster |
| column stack | 1,024 elements | 1,662.0 | 847.5 | 1.96× faster |
| log2 | 3 elements | 240.5 | 122.5 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| square | 1,024 elements | 394.0 | 200.5 | 1.97× faster |
| Output reuse: fmin | 512 × 3, float64 | 865.0 | 440.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 590.0 | 1.97× faster |
| log1p | 1,024 elements | 5,004.5 | 2,544.0 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| sqrt out | 8 elements | 315.0 | 160.0 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,255.0 | 1,145.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 1,700.0 | 1.97× faster |
| logical not | 1,024 elements | 693.9 | 351.7 | 1.97× faster |
| Output reuse: cos | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 820.0 | 1.98× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 435.0 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| arctan2 | 3 elements | 280.4 | 141.6 | 1.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 630.0 | 1.98× faster |
| subtract | 1,024 elements | 473.8 | 238.6 | 1.99× faster |
| logical or | 3 elements | 267.7 | 134.8 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,350.0 | 3,700.0 | 1.99× faster |
| divide | 3 elements | 266.2 | 133.9 | 1.99× faster |
| Array method: min | 1,024 elements | 505.2 | 253.7 | 1.99× faster |
| square | 3 elements | 236.0 | 118.5 | 1.99× faster |
| fmin.different | 1,024 elements | 421.0 | 211.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 760.0 | 380.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 315.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Array method: astype | 3 elements | 234.4 | 117.0 | 2.00× faster |
| Output reuse: exp | 512 × 3, float64 | 4,870.0 | 2,430.0 | 2.00× faster |
| expm1 | 1,024 elements | 3,861.0 | 1,919.0 | 2.01× faster |
| integer divmod | 3 elements, int64 | 590.1 | 292.8 | 2.02× faster |
| logical xor | 3 elements | 260.9 | 129.4 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| empty like | 1,024 elements | 233.0 | 114.5 | 2.03× faster |
| add | 1,024 elements | 457.1 | 224.3 | 2.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 500.0 | 2.04× faster |
| rint | 1,024 elements | 379.5 | 186.0 | 2.04× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,750.0 | 850.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 700.0 | 340.0 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 283.0 | 137.1 | 2.06× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 4,164.1 | 2,014.5 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 245.0 | 118.5 | 2.07× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| minimum | 1,024 elements | 458.8 | 221.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: astype dtype | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| integer pow | 3 elements, int64 | 270.2 | 130.4 | 2.07× faster |
| integer power | 3 elements, int64 | 255.8 | 123.2 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| maximum | 1,024 elements | 457.3 | 220.1 | 2.08× faster |
| Output reuse: log | 8 × 3, float64 | 375.0 | 180.0 | 2.08× faster |
| signbit | 1,024 elements | 329.5 | 158.0 | 2.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,150.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.0 | 4,860.0 | 2.09× faster |
| integer minimum | 3 elements, int64 | 256.3 | 122.6 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| sign | 1,024 elements | 726.9 | 347.1 | 2.09× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 985.0 | 470.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| left shift | 3 elements | 272.2 | 129.4 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 256.6 | 121.9 | 2.11× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer operator.multiply | 3 elements, int64 | 287.6 | 136.5 | 2.11× faster |
| ceil | 1,024 elements | 393.3 | 186.5 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| isnan | 3 elements | 240.5 | 114.0 | 2.11× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| Array method: max | 1,024 elements | 519.9 | 246.2 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| rint | 3 elements | 234.0 | 110.5 | 2.12× faster |
| integer add | 1,024 elements, int64 | 480.5 | 226.9 | 2.12× faster |
| right shift | 3 elements | 260.5 | 123.0 | 2.12× faster |
| isscalar | 3 elements | 530.5 | 250.0 | 2.12× faster |
| copy | 3 elements | 308.0 | 145.0 | 2.12× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| isscalar | 1,024 elements | 529.0 | 248.5 | 2.13× faster |
| signbit | 3 elements | 236.5 | 111.0 | 2.13× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| isfinite | 3 elements | 247.0 | 115.5 | 2.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 500.0 | 2.14× faster |
| integer subtract | 3 elements, int64 | 280.2 | 130.9 | 2.14× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 140.0 | 2.14× faster |
| size | 3 elements | 199.5 | 93.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 261.1 | 121.7 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,675.0 | 780.0 | 2.15× faster |
| negative | 1,024 elements | 406.2 | 189.1 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 293.7 | 136.5 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| hypot | 3 elements | 268.0 | 124.1 | 2.16× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,000.0 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| size | 1,024 elements | 200.0 | 92.5 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: invert | 512 × 3, int64 | 585.0 | 270.0 | 2.17× faster |
| integer operator.add | 3 elements, int64 | 289.8 | 133.7 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,150.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 690.0 | 2.17× faster |
| Output reuse: not equal | 512 × 3, float64 | 675.0 | 310.0 | 2.18× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| Output reuse: floor | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| floor | 1,024 elements | 405.5 | 185.0 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.0 | 2,510.0 | 2.20× faster |
| less | 3 elements | 273.5 | 124.1 | 2.20× faster |
| isinf | 3 elements | 245.0 | 111.0 | 2.21× faster |
| searchsorted | 1,024 elements | 9,127.0 | 4,134.5 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| integer operator.negative | 1,024 elements, int64 | 418.9 | 189.4 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| integer mod | 3 elements, int64 | 259.9 | 117.3 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,160.0 | 2,780.0 | 2.22× faster |
| integer equal | 3 elements, int64 | 271.9 | 122.6 | 2.22× faster |
| sin | 3 elements | 242.5 | 109.2 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,500.0 | 2.22× faster |
| cos | 3 elements | 239.5 | 107.8 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| logical and | 3 elements | 268.5 | 120.8 | 2.22× faster |
| copysign | 1,024 elements | 703.0 | 316.0 | 2.22× faster |
| arcsin | 1,024 elements | 4,091.0 | 1,838.5 | 2.23× faster |
| abs | 1,024 elements | 396.5 | 178.1 | 2.23× faster |
| integer not equal | 3 elements, int64 | 258.6 | 116.1 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,095.0 | 490.0 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 485.1 | 216.6 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| bitwise and | 3 elements | 272.8 | 121.6 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 260.0 | 115.8 | 2.25× faster |
| arccos | 3 elements | 239.0 | 106.4 | 2.25× faster |
| vstack | 1,024 elements | 1,617.5 | 720.0 | 2.25× faster |
| integer maximum | 3 elements, int64 | 270.3 | 120.3 | 2.25× faster |
| minimum | 3 elements | 264.0 | 117.4 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place mod | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 231.1 | 102.7 | 2.25× faster |
| integer greater | 3 elements, int64 | 260.8 | 115.5 | 2.26× faster |
| bitwise xor | 3 elements | 272.1 | 119.9 | 2.27× faster |
| tan | 3 elements | 241.1 | 106.2 | 2.27× faster |
| integer less equal | 3 elements, int64 | 264.5 | 116.5 | 2.27× faster |
| atleast 1d | 1,024 elements | 205.5 | 90.5 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,350.0 | 4,550.0 | 2.27× faster |
| integer negative | 3 elements, int64 | 230.9 | 101.4 | 2.28× faster |
| integer absolute | 3 elements, int64 | 230.9 | 101.4 | 2.28× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,300.0 | 1,010.0 | 2.28× faster |
| power | 1,024 elements | 6,844.9 | 3,005.1 | 2.28× faster |
| greater equal | 3 elements | 266.6 | 117.0 | 2.28× faster |
| right shift | 1,024 elements | 584.0 | 256.0 | 2.28× faster |
| bitwise or | 3 elements | 278.6 | 122.1 | 2.28× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,905.0 | 1,270.0 | 2.29× faster |
| copysign | 3 elements | 258.5 | 113.0 | 2.29× faster |
| atleast 1d | 3 elements | 206.0 | 90.0 | 2.29× faster |
| integer operator.power | 3 elements, int64 | 280.1 | 122.3 | 2.29× faster |
| left shift | 1,024 elements | 539.0 | 235.3 | 2.29× faster |
| less equal | 3 elements | 265.9 | 116.0 | 2.29× faster |
| atleast 2d | 3 elements | 374.0 | 163.0 | 2.29× faster |
| bincount | 3 elements | 240.0 | 104.5 | 2.30× faster |
| isfinite | 1,024 elements | 390.5 | 170.0 | 2.30× faster |
| greater | 3 elements | 265.8 | 115.7 | 2.30× faster |
| absolute | 1,024 elements | 402.5 | 175.2 | 2.30× faster |
| bitwise invert | 3 elements | 242.3 | 105.4 | 2.30× faster |
| integer operator.add | 1,024 elements, int64 | 520.2 | 226.2 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| invert | 3 elements | 231.2 | 100.3 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| not equal | 3 elements | 266.9 | 115.5 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,500.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| maximum | 3 elements | 280.5 | 121.3 | 2.31× faster |
| equal | 3 elements | 266.7 | 115.3 | 2.31× faster |
| reshape | 1,024 elements | 502.0 | 217.0 | 2.31× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,580.0 | 680.0 | 2.32× faster |
| atleast 2d | 1,024 elements | 379.0 | 162.5 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,000.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,200.0 | 2.33× faster |
| integer less | 3 elements, int64 | 274.5 | 117.5 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,300.0 | 2.34× faster |
| bitwise not | 3 elements | 234.8 | 100.4 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,050.0 | 4,710.0 | 2.35× faster |
| log2 | 1,024 elements | 3,659.0 | 1,559.0 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 2,650.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 825.0 | 350.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| fmin | 3 elements | 266.0 | 112.5 | 2.36× faster |
| column stack | 3 elements | 1,147.5 | 485.0 | 2.37× faster |
| pow | 1,024 elements | 7,142.6 | 3,013.7 | 2.37× faster |
| operator.floordiv | 3 elements | 288.3 | 121.6 | 2.37× faster |
| arccos | 1,024 elements | 4,534.7 | 1,911.8 | 2.37× faster |
| operator.right shift | 1,024 elements | 602.1 | 253.8 | 2.37× faster |
| fmax | 3 elements | 269.5 | 113.5 | 2.37× faster |
| sign | 3 elements | 241.3 | 101.6 | 2.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,210.2 | 507.5 | 2.38× faster |
| unravel index | 3 elements | 507.0 | 212.5 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.0 | 2,700.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| operator.left shift | 1,024 elements | 559.0 | 233.8 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,200.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| result type | 1,024 elements | 173.5 | 71.9 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 282.2 | 116.9 | 2.41× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,715.0 | 710.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| operator.right shift | 3 elements | 291.0 | 120.3 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 605.0 | 250.0 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| divmod | 1,024 elements | 5,229.6 | 2,158.7 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| interp.periodic | 1,024 elements | 27,301.0 | 11,249.5 | 2.43× faster |
| logical not | 3 elements | 235.7 | 97.1 | 2.43× faster |
| integer operator.subtract | 3 elements, int64 | 311.7 | 128.2 | 2.43× faster |
| array equiv | 1,024 elements | 1,260.5 | 518.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,950.0 | 800.0 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 297.3 | 121.9 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,100.0 | 2.44× faster |
| round.decimals | 1,024 elements | 2,242.5 | 919.0 | 2.44× faster |
| integer positive | 3 elements, int64 | 233.3 | 95.6 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,320.0 | 540.0 | 2.44× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 4,600.0 | 2.45× faster |
| sqrt | 3 elements | 230.3 | 94.1 | 2.45× faster |
| Array method: prod | 3 elements | 443.5 | 181.0 | 2.45× faster |
| integer operator.negative | 3 elements, int64 | 254.7 | 103.8 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,150.0 | 2.46× faster |
| nonzero | 3 elements | 415.5 | 169.0 | 2.46× faster |
| integer divmod | 1,024 elements, int64 | 1,943.1 | 789.6 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 288.7 | 117.3 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 480.0 | 195.0 | 2.46× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,200.5 | 7,800.0 | 2.46× faster |
| round.decimals | 3 elements | 1,646.0 | 668.0 | 2.46× faster |
| integer operator.less | 3 elements, int64 | 285.9 | 116.0 | 2.46× faster |
| integer operator.greater | 3 elements, int64 | 284.6 | 115.4 | 2.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,250.5 | 2.47× faster |
| operator.xor | 3 elements | 294.4 | 119.0 | 2.47× faster |
| operator.divmod | 1,024 elements | 2,046.0 | 826.6 | 2.48× faster |
| around.decimals | 1,024 elements | 2,227.5 | 898.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,580.0 | 1,440.0 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 290.9 | 116.9 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| frombuffer | 3 elements | 231.0 | 92.5 | 2.50× faster |
| operator.left shift | 3 elements | 311.0 | 124.5 | 2.50× faster |
| diag | 32 elements | 965.5 | 386.5 | 2.50× faster |
| integer operator.less equal | 3 elements, int64 | 303.4 | 121.4 | 2.50× faster |
| negative | 3 elements | 237.7 | 95.1 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 775.0 | 310.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| bool | scalar 1,024 | 185.0 | 74.0 | 2.50× faster |
| positive | 3 elements | 239.0 | 95.6 | 2.50× faster |
| full | 1,024 elements | 706.0 | 282.0 | 2.50× faster |
| floor | 3 elements | 253.5 | 101.1 | 2.51× faster |
| bool | scalar 3 | 184.5 | 73.5 | 2.51× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,130.0 | 450.0 | 2.51× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,105.0 | 440.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 4,300.0 | 2.51× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 215.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 330.0 | 2.52× faster |
| diag | 3 elements | 739.0 | 293.5 | 2.52× faster |
| bitwise invert | 1,024 elements | 476.6 | 189.1 | 2.52× faster |
| frombuffer | 1,024 elements | 232.0 | 92.0 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,050.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| result type | 3 elements | 173.7 | 68.7 | 2.53× faster |
| operator.floordiv | 1,024 elements | 1,236.9 | 488.5 | 2.53× faster |
| absolute | 3 elements | 238.6 | 94.2 | 2.53× faster |
| integer operator.positive | 1,024 elements, int64 | 476.5 | 188.0 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 304.8 | 120.2 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| integer positive | 1,024 elements, int64 | 475.5 | 187.3 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,200.0 | 2.54× faster |
| shape | 3 elements | 183.0 | 72.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,555.0 | 2,960.0 | 2.55× faster |
| abs | 3 elements | 249.2 | 97.6 | 2.55× faster |
| ceil | 3 elements | 247.8 | 96.9 | 2.56× faster |
| vstack | 3 elements | 1,262.5 | 493.5 | 2.56× faster |
| shape | 1,024 elements | 183.0 | 71.5 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,250.0 | 2.56× faster |
| array equal | 1,024 elements | 1,065.5 | 416.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 254.1 | 99.1 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| log | 1,024 elements | 3,660.5 | 1,427.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 3,800.0 | 2.57× faster |
| power | 3 elements | 275.7 | 107.3 | 2.57× faster |
| around.decimals | 3 elements | 1,659.0 | 645.5 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,800.0 | 2.57× faster |
| in-place floor divide | 3 elements | 900.0 | 350.0 | 2.57× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 175.0 | 2.57× faster |
| bitwise not | 1,024 elements | 461.4 | 179.1 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 7,190.0 | 2,790.0 | 2.58× faster |
| pow | 3 elements | 292.0 | 113.1 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,850.0 | 4,200.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| invert | 1,024 elements | 462.7 | 178.8 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,145.0 | 1,600.0 | 2.59× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.5 | 112.0 | 2.59× faster |
| integer operator.bitwise and | 3 elements, int64 | 312.1 | 120.3 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 505.7 | 194.5 | 2.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,070.0 | 410.0 | 2.61× faster |
| Output reuse: log | 512 × 3, float64 | 5,300.0 | 2,030.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| integer abs | 1,024 elements, int64 | 488.3 | 186.0 | 2.63× faster |
| integer absolute | 1,024 elements, int64 | 487.7 | 185.4 | 2.63× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 500.0 | 190.0 | 2.63× faster |
| 3D vector absolute value | pre-existing rows | 247.7 | 93.9 | 2.64× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.0 | 2,710.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 2,220.0 | 2.64× faster |
| unravel index | 1,024 elements | 1,861.5 | 704.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 253.5 | 95.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,700.0 | 2.66× faster |
| 2D vector absolute value | pre-existing rows | 247.2 | 92.9 | 2.66× faster |
| arctan2 | 1,024 elements | 8,424.8 | 3,162.6 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 480.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| arange | 3 elements | 312.7 | 117.1 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,230.0 | 460.0 | 2.67× faster |
| 2D vector unary plus | pre-existing rows | 253.2 | 94.5 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,580.0 | 2,080.0 | 2.68× faster |
| integer operator.invert | 1,024 elements, int64 | 498.9 | 185.9 | 2.68× faster |
| 3D vector unary plus | pre-existing rows | 253.0 | 94.1 | 2.69× faster |
| reshape | 3 elements | 523.0 | 194.5 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,650.0 | 4,700.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 6,365.0 | 2.69× faster |
| eye | 32 × 32 | 1,003.5 | 372.5 | 2.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,830.0 | 1,050.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 253.3 | 93.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,460.0 | 2.72× faster |
| transpose | 1 × 3 | 310.0 | 114.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.5 | 4,100.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| add | 3 elements | 262.8 | 96.3 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,100.0 | 2.73× faster |
| Array method: any | 3 elements | 740.5 | 271.0 | 2.73× faster |
| transpose | 16 × 64 | 309.0 | 113.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,650.0 | 1,700.0 | 2.74× faster |
| 3D vector negation | pre-existing rows | 255.2 | 93.1 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 700.0 | 2.74× faster |
| Array method: min | 3 elements | 421.6 | 153.6 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 830.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,550.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 850.0 | 2.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| sin out | 512 elements | 2,380.0 | 860.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,350.0 | 4,100.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,000.0 | 2.77× faster |
| eye | 2 × 2 | 796.5 | 287.0 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,450.0 | 2.78× faster |
| diagonal | 1 × 3 | 522.0 | 188.0 | 2.78× faster |
| Array method: max | 3 elements | 430.1 | 154.9 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,150.0 | 4,000.0 | 2.79× faster |
| diagonal | 32 × 32 | 523.0 | 187.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,175.0 | 420.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 150.0 | 2.80× faster |
| stack | 1,024 elements | 1,835.1 | 655.2 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 810.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,100.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,100.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,100.0 | 2.80× faster |
| subtract | 3 elements | 262.4 | 93.4 | 2.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,180.0 | 420.0 | 2.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 420.0 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 690.0 | 2.81× faster |
| outer | 1,024 elements | 6,401.5 | 2,276.5 | 2.81× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,015.0 | 3,560.1 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| count nonzero | 3 elements | 222.5 | 79.0 | 2.82× faster |
| 2D vector negation | pre-existing rows | 261.3 | 92.4 | 2.83× faster |
| moveaxis | 16 × 64 | 2,001.0 | 707.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,525.0 | 890.0 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,250.0 | 4,300.0 | 2.85× faster |
| sort | 3 elements, non-monotonic | 564.0 | 197.5 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,150.0 | 2,500.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,150.0 | 1,100.0 | 2.86× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,150.0 | 2.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,550.0 | 2.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,800.5 | 4,100.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,650.0 | 3,700.0 | 2.88× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 330.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 450.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,650.0 | 2,300.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,780.0 | 615.5 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,382.2 | 475.4 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,781.0 | 612.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| sinh | 1,024 elements | 7,148.0 | 2,450.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| divmod | 3 elements | 585.3 | 200.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,200.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 4,200.0 | 2.93× faster |
| flip | 1,024 elements | 344.5 | 117.5 | 2.93× faster |
| ones | 1,024 elements | 840.7 | 286.3 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,050.0 | 4,100.0 | 2.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 820.0 | 2.94× faster |
| logical xor | 1,024 elements | 874.6 | 297.2 | 2.94× faster |
| Arguments: interp period | 512 elements | 9,870.0 | 3,350.0 | 2.95× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 280.0 | 2.95× faster |
| take | 1,024 elements | 1,325.5 | 449.5 | 2.95× faster |
| flip | 3 elements | 349.5 | 118.5 | 2.95× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.0 | 4,000.0 | 2.95× faster |
| fmin.different | 3 elements | 240.5 | 81.5 | 2.95× faster |
| 3D vector addition | pre-existing rows | 291.1 | 98.6 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| Output reuse: sum | 512 × 3, float64 | 5,090.0 | 1,720.0 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 570.0 | 2.96× faster |
| intp | scalar 1,024 | 216.5 | 73.0 | 2.97× faster |
| 2D vector addition | pre-existing rows | 288.8 | 97.2 | 2.97× faster |
| normalize | 1,024 elements | 1,931.1 | 649.2 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 4,100.0 | 2.98× faster |
| multiply | 3 elements | 276.3 | 92.8 | 2.98× faster |
| int64 | scalar 1,024 | 218.0 | 73.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 500.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| integer pow | 1,024 elements, int64 | 1,516.3 | 504.7 | 3.00× faster |
| integer power | 1,024 elements, int64 | 1,516.7 | 504.6 | 3.01× faster |
| trace | 32 × 32 | 771.5 | 256.5 | 3.01× faster |
| intp | scalar 3 | 217.0 | 72.0 | 3.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 2,000.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 4,000.0 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,470.0 | 485.0 | 3.03× faster |
| squeeze | 1 × 3 | 229.5 | 75.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 467.3 | 152.8 | 3.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,450.0 | 5,050.0 | 3.06× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 150.0 | 3.07× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 150.0 | 3.07× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 150.0 | 3.07× faster |
| int64 | scalar 3 | 222.5 | 72.5 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 270.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| frombuffer.offset | 1,024 elements | 435.5 | 141.5 | 3.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 415.9 | 135.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,400.0 | 3.08× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 720.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,050.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.5 | 5,050.0 | 3.09× faster |
| all | 1,024 elements | 1,358.9 | 439.7 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| array equal | 3 elements | 869.0 | 281.0 | 3.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,531.4 | 494.4 | 3.10× faster |
| Output reuse: less equal | 8 × 3, float64 | 465.0 | 150.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,450.0 | 3.10× faster |
| frombuffer.offset | 3 elements | 439.0 | 141.5 | 3.10× faster |
| Output reuse: std | 512 × 3, float64 | 15,230.0 | 4,900.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,270.0 | 730.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,900.0 | 610.0 | 3.11× faster |
| full like | 1,024 elements | 1,017.0 | 326.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,000.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,900.0 | 3.12× faster |
| trace | 1 × 3 | 773.5 | 247.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| arange | 1,024 elements | 659.9 | 209.5 | 3.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| fliplr | 1,024 elements | 282.0 | 89.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| isneginf | 1,024 elements | 1,105.0 | 350.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,900.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| count nonzero | 1,024 elements | 510.0 | 161.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,000.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,350.0 | 2,000.0 | 3.17× faster |
| broadcast arrays | 3 elements | 898.5 | 282.5 | 3.18× faster |
| random.randint | 1,024 elements | 8,808.0 | 2,768.5 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,800.0 | 3.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,050.0 | 640.0 | 3.20× faster |
| integer mod | 1,024 elements, int64 | 1,638.3 | 510.4 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,700.0 | 3.21× faster |
| broadcast arrays | 1,024 elements | 906.5 | 282.0 | 3.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| argmax | 1,024 elements | 1,049.0 | 325.5 | 3.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,550.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,700.0 | 3.23× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 340.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,305.0 | 4,720.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,280.0 | 700.0 | 3.26× faster |
| 3D vector component-wise multiplication | pre-existing rows | 303.3 | 93.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,649.0 | 5,394.7 | 3.27× faster |
| Array method: any | 1,024 elements | 854.0 | 261.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| fliplr | 3 elements | 288.5 | 88.0 | 3.28× faster |
| 3D vector subtraction | pre-existing rows | 304.3 | 92.8 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| Arguments: std correction | 512 × 3, float64 | 15,465.0 | 4,700.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D vector subtraction | pre-existing rows | 303.1 | 91.8 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,300.0 | 2,500.0 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 650.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,200.0 | 3.33× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 330.0 | 3.33× faster |
| 2D vector component-wise multiplication | pre-existing rows | 301.7 | 90.3 | 3.34× faster |
| stack | 3 elements | 1,364.5 | 408.4 | 3.34× faster |
| flatnonzero | 3 elements | 767.5 | 229.5 | 3.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 850.0 | 3.35× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 310.0 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.0 | 2,110.0 | 3.36× faster |
| positive | 1,024 elements | 628.6 | 187.1 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| array equiv | 3 elements | 1,280.0 | 379.5 | 3.37× faster |
| hstack | 1,024 elements | 1,410.2 | 418.1 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| ix  | 1,024 elements | 1,811.7 | 536.3 | 3.38× faster |
| random.rand | 3 elements | 434.5 | 128.5 | 3.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,663.0 | 491.8 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 660.0 | 3.39× faster |
| moveaxis | 1 × 3 | 2,003.5 | 590.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| integer remainder | 1,024 elements, int64 | 1,707.5 | 501.6 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,665.5 | 488.5 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| diff | 1,024 elements | 1,605.5 | 470.5 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| linspace: dtype=float64 | 512 samples | 3,460.0 | 1,010.0 | 3.43× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 550.0 | 160.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 380.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,850.0 | 3.46× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 280.0 | 3.46× faster |
| matmul | 3 elements | 495.7 | 143.0 | 3.47× faster |
| Array method: sum | 1,024 elements | 584.2 | 167.7 | 3.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,885.0 | 540.0 | 3.49× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,690.0 | 1,630.0 | 3.49× faster |
| identity | 32 × 32 | 1,385.0 | 396.5 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 535.0 | 3.51× faster |
| diff | 3 elements | 1,369.0 | 389.0 | 3.52× faster |
| Arguments: take clip | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| cumprod | 1,024 elements | 4,665.5 | 1,322.7 | 3.53× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 150.0 | 3.53× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,300.0 | 3.54× faster |
| log10 | 1,024 elements | 5,264.5 | 1,487.0 | 3.54× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,080.0 | 305.0 | 3.54× faster |
| mod | 1,024 elements | 5,129.6 | 1,447.1 | 3.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,100.0 | 3.55× faster |
| ix  | 3 elements | 1,830.7 | 515.8 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 225.0 | 3.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 785.0 | 220.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 8,083.5 | 2,258.0 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 610.0 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Output reuse: mean | 512 × 3, float64 | 6,130.0 | 1,710.0 | 3.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,250.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 549.5 | 151.9 | 3.62× faster |
| vecdot | 3 elements | 413.0 | 114.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,200.0 | 3.62× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,040.0 | 1,390.0 | 3.63× faster |
| 3D vector addition | indexed row, tuple as right operand | 578.1 | 159.3 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 561.3 | 154.5 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 557.2 | 153.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 557.6 | 153.0 | 3.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 950.0 | 260.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 7,535.0 | 2,060.0 | 3.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 610.0 | 3.66× faster |
| ones like | 1,024 elements | 1,037.5 | 283.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 554.3 | 150.3 | 3.69× faster |
| remainder | 1,024 elements | 5,103.1 | 1,381.6 | 3.69× faster |
| 3D vector addition | indexed row, tuple as left operand | 574.1 | 155.3 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,295.0 | 350.0 | 3.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 850.0 | 3.71× faster |
| identity | 2 × 2 | 1,097.5 | 296.0 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,200.0 | 3.71× faster |
| ravel multi index | 3 elements | 631.0 | 170.0 | 3.71× faster |
| where | 3 elements | 556.3 | 149.8 | 3.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,200.0 | 590.0 | 3.73× faster |
| Arguments: full like shape | 8 × 3, float64 | 970.0 | 260.0 | 3.73× faster |
| take | 3 elements | 662.5 | 177.0 | 3.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 800.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 882.0 | 234.5 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 552.1 | 146.5 | 3.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 980.0 | 260.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 567.9 | 150.1 | 3.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 580.3 | 153.3 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,855.0 | 490.0 | 3.79× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| where | 1,024 elements | 1,122.2 | 296.2 | 3.79× faster |
| fromiter | 1,024 elements | 13,491.5 | 3,559.0 | 3.79× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,815.0 | 1,270.0 | 3.79× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,780.0 | 1,260.0 | 3.79× faster |
| Array method: sum | 3 elements | 396.6 | 104.4 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,050.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| broadcast shapes | 3 elements | 896.5 | 234.5 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 575.2 | 150.2 | 3.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 573.7 | 149.6 | 3.83× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.0 | 490.0 | 3.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| linspace: dtype=bool | 512 samples | 3,780.0 | 980.0 | 3.86× faster |
| rollaxis | 1 × 3 | 502.0 | 130.0 | 3.86× faster |
| rollaxis | 16 × 64 | 500.5 | 129.5 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 568.8 | 146.9 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 800.0 | 3.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,760.0 | 2,260.0 | 3.88× faster |
| Arguments: searchsorted right | 8 elements | 815.0 | 210.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| squared distance | 1,024 elements | 1,314.6 | 337.5 | 3.90× faster |
| integer operator.matmul | 3 elements, int64 | 495.4 | 127.1 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.5 | 1,100.0 | 3.91× faster |
| integer divide | 3 elements, int64 | 553.9 | 141.5 | 3.91× faster |
| linspace: retstep=True | 512 samples | 3,250.0 | 830.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,410.0 | 360.0 | 3.92× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,060.0 | 2,310.0 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 589.3 | 150.1 | 3.93× faster |
| ptp | 1,024 elements | 1,544.0 | 392.5 | 3.93× faster |
| isposinf | 1,024 elements | 1,369.5 | 348.0 | 3.94× faster |
| rad2deg | 1,024 elements | 1,212.2 | 307.9 | 3.94× faster |
| integer true divide | 3 elements, int64 | 560.7 | 142.2 | 3.94× faster |
| linalg.norm | 1,024 elements | 1,245.4 | 314.8 | 3.96× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,130.0 | 1,800.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 1,400.0 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 475.8 | 119.9 | 3.97× faster |
| linspace: dtype=int64 | 512 samples | 4,170.0 | 1,050.0 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 601.7 | 151.5 | 3.97× faster |
| deg2rad | 1,024 elements | 1,219.5 | 305.8 | 3.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,150.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,400.0 | 350.0 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,085.0 | 1,265.0 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 608.3 | 151.2 | 4.02× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,440.0 | 7,515.0 | 4.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,580.0 | 390.0 | 4.05× faster |
| Output reuse: radians | 512 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| broadcast to | 1,024 elements | 1,588.0 | 390.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,140.0 | 1,260.0 | 4.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,650.0 | 890.0 | 4.10× faster |
| 2D vector subtraction | existing row, tuple as left operand | 498.9 | 121.6 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| degrees | 1,024 elements | 1,293.6 | 314.2 | 4.12× faster |
| radians | 1,024 elements | 1,270.1 | 308.4 | 4.12× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,320.0 | 7,115.0 | 4.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,130.0 | 1,000.0 | 4.13× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,820.0 | 440.0 | 4.14× faster |
| repeat | 1,024 elements | 1,895.0 | 458.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,890.0 | 3,590.0 | 4.15× faster |
| 2D vector addition | existing row, tuple as right operand | 482.0 | 116.1 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| Array method: all | 3 elements | 659.5 | 158.6 | 4.16× faster |
| expand dims | 3 elements | 1,194.5 | 287.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,900.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| integer divide | 1,024 elements, int64 | 1,256.1 | 300.4 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| prod | 1,024 elements | 2,185.5 | 522.5 | 4.18× faster |
| expand dims | 1,024 elements | 1,201.0 | 287.0 | 4.18× faster |
| integer true divide | 1,024 elements, int64 | 1,254.5 | 299.7 | 4.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 800.0 | 4.19× faster |
| 2D vector addition | existing row, tuple as left operand | 484.1 | 115.4 | 4.19× faster |
| Output reuse: var | 512 × 3, float64 | 14,725.0 | 3,510.0 | 4.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 750.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 150.0 | 4.20× faster |
| matmul | 1,024 elements | 975.4 | 231.6 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,520.0 | 360.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,010.0 | 4.23× faster |
| integer operator.true divide | 3 elements, int64 | 596.5 | 140.6 | 4.24× faster |
| 3D vector addition | existing row, tuple as left operand | 501.4 | 117.7 | 4.26× faster |
| full like | 3 elements | 611.5 | 143.5 | 4.26× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 570.0 | 4.26× faster |
| full | 3 elements | 487.0 | 114.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,345.0 | 1,015.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,320.0 | 6,115.0 | 4.30× faster |
| array split | 1,024 elements | 4,425.0 | 1,026.5 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 485.5 | 112.5 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 479.4 | 110.9 | 4.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 504.5 | 115.8 | 4.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,294.5 | 297.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 518.8 | 118.9 | 4.36× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 190.0 | 4.37× faster |
| unique: return index | 512 elements | 8,810.0 | 2,015.0 | 4.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,110.0 | 710.0 | 4.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 499.4 | 113.8 | 4.39× faster |
| cumsum | 1,024 elements | 4,437.0 | 1,011.0 | 4.39× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: var correction | 512 × 3, float64 | 14,875.0 | 3,380.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,350.0 | 2,800.0 | 4.41× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,420.0 | 1,000.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 514.3 | 116.0 | 4.43× faster |
| around | 1,024 elements | 929.5 | 209.5 | 4.44× faster |
| meshgrid | two 3-element vectors | 7,174.0 | 1,614.0 | 4.44× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,455.1 | 6,400.0 | 4.45× faster |
| 2D vector subtraction | existing row, tuple as right operand | 506.6 | 113.5 | 4.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 850.0 | 4.47× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,915.0 | 3,335.0 | 4.47× faster |
| vecdot | 1,024 elements | 846.0 | 189.0 | 4.48× faster |
| repeat | 3 elements | 638.0 | 142.5 | 4.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,375.0 | 530.0 | 4.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,980.0 | 440.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,340.0 | 960.0 | 4.52× faster |
| hypot | 1,024 elements | 4,265.9 | 943.3 | 4.52× faster |
| split | 1,024 elements | 4,916.5 | 1,086.5 | 4.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 513.0 | 113.2 | 4.53× faster |
| Output reuse: stack | 512 × 3, float64 | 4,800.0 | 1,055.0 | 4.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 900.0 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 850.0 | 4.59× faster |
| operator.matmul | 3 elements | 440.5 | 96.0 | 4.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,890.0 | 410.0 | 4.61× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,940.0 | 420.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 503.3 | 108.8 | 4.63× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 190.0 | 4.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,780.0 | 1,030.0 | 4.64× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 280.0 | 4.64× faster |
| 3D vector subtraction | existing row, tuple as right operand | 523.2 | 112.5 | 4.65× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| interp | 1,024 elements | 3,310.5 | 703.5 | 4.71× faster |
| split | 3 elements | 4,426.5 | 938.0 | 4.72× faster |
| interp.unordered | 3 elements | 567.5 | 120.0 | 4.73× faster |
| clip | 1,024 elements | 1,734.1 | 366.6 | 4.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 400.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,950.0 | 2,500.0 | 4.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| linspace: endpoint=False | 512 samples | 3,125.0 | 650.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| argwhere | 1,024 elements | 3,565.3 | 735.4 | 4.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 12,150.0 | 2,500.0 | 4.86× faster |
| Array method: mean | 1,024 elements | 1,570.5 | 322.5 | 4.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| interp | 3 elements | 571.0 | 117.0 | 4.88× faster |
| distance | 1,024 elements | 1,808.7 | 369.5 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,000.0 | 4.90× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,505.0 | 510.0 | 4.91× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,070.0 | 625.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,565.0 | 520.0 | 4.93× faster |
| inner | 3 elements | 452.5 | 91.5 | 4.95× faster |
| operator.matmul | 1,024 elements | 874.0 | 176.5 | 4.95× faster |
| array split | 3 elements | 4,263.5 | 857.0 | 4.97× faster |
| round | 1,024 elements | 887.2 | 177.5 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| amin | 1,024 elements | 1,067.6 | 213.3 | 5.01× faster |
| inner | 1,024 elements | 890.5 | 177.5 | 5.02× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,810.0 | 360.0 | 5.03× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,810.0 | 360.0 | 5.03× faster |
| dot | 1,024 elements | 830.0 | 164.7 | 5.04× faster |
| Output reuse: take | 512 × 3, float64 | 2,120.0 | 420.0 | 5.05× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,425.0 | 480.0 | 5.05× faster |
| array | 1,024 elements | 18,483.0 | 3,652.9 | 5.06× faster |
| broadcast to | 3 elements | 1,921.0 | 379.5 | 5.06× faster |
| bincount | 1,024 elements | 1,246.0 | 246.0 | 5.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| 3D vector addition | existing row, tuple as right operand | 578.2 | 113.5 | 5.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,745.0 | 930.0 | 5.10× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 150.0 | 5.13× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,775.0 | 930.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,065.5 | 5,239.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,650.0 | 900.0 | 5.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,380.0 | 650.0 | 5.20× faster |
| zeros like: dtype=int | 8 elements | 885.0 | 170.0 | 5.21× faster |
| 2D vector cross product | pre-existing rows | 392.2 | 75.0 | 5.23× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,715.0 | 710.0 | 5.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,105.0 | 210.0 | 5.26× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,695.0 | 320.0 | 5.30× faster |
| nonzero | 1,024 elements | 2,339.0 | 441.5 | 5.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 500.0 | 5.30× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,080.0 | 1,710.0 | 5.31× faster |
| flatnonzero | 1,024 elements | 2,840.5 | 533.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| determinant | 32 × 32 | 6,381.8 | 1,185.7 | 5.38× faster |
| 3D vector dot product | pre-existing rows | 396.8 | 73.6 | 5.39× faster |
| Array protocol: iter | 1,024 int64 elements | 27,014.5 | 4,988.0 | 5.42× faster |
| Array method: mean | 3 elements | 1,415.0 | 261.0 | 5.42× faster |
| 2D vector dot product | pre-existing rows | 396.0 | 72.7 | 5.45× faster |
| linalg.det | 32 × 32 | 6,674.2 | 1,224.5 | 5.45× faster |
| squared length | 1,024 elements | 844.8 | 154.9 | 5.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 750.0 | 5.47× faster |
| Output reuse: amin | 512 × 3, float64 | 8,530.0 | 1,560.0 | 5.47× faster |
| amax | 1,024 elements | 1,073.8 | 194.7 | 5.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,940.0 | 530.0 | 5.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 295.0 | 5.56× faster |
| Output reuse: sum | 8 × 3, float64 | 1,335.0 | 240.0 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| argmin | 1,024 elements | 1,054.5 | 187.0 | 5.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,120.0 | 1,260.0 | 5.65× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| Arguments: unique options | 512 elements | 16,950.0 | 2,995.0 | 5.66× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 180.0 | 5.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,420.0 | 250.0 | 5.68× faster |
| hstack | 3 elements | 957.5 | 168.1 | 5.70× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| dot | 3 elements | 419.0 | 73.0 | 5.74× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,825.0 | 490.0 | 5.77× faster |
| isclose | 1,024 elements | 10,266.0 | 1,778.5 | 5.77× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,721.5 | 642.0 | 5.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 500.0 | 5.80× faster |
| diagflat | 32 elements | 2,648.5 | 454.5 | 5.83× faster |
| Output reuse: amax | 8 × 3, float64 | 1,405.0 | 240.0 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,120.0 | 2,920.0 | 5.86× faster |
| Output reuse: prod | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,125.0 | 190.0 | 5.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,175.0 | 1,700.0 | 5.99× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,140.0 | 190.0 | 6.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,920.0 | 320.0 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,325.0 | 880.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,090.0 | 510.0 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| squared length | 3 elements | 425.5 | 69.6 | 6.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| around | 3 elements | 785.5 | 127.0 | 6.19× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,975.0 | 480.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 600.0 | 6.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,965.1 | 1,750.0 | 6.27× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,995.0 | 1,115.0 | 6.27× faster |
| Output reuse: take | 8 × 3, float64 | 1,130.0 | 180.0 | 6.28× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| ones | 3 elements | 601.6 | 95.6 | 6.29× faster |
| argmin | 3 elements | 786.0 | 124.5 | 6.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,685.0 | 4,060.0 | 6.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,760.0 | 1,700.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,940.0 | 1,250.0 | 6.35× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 140.0 | 6.36× faster |
| 3D vector squared length | pre-existing rows | 443.3 | 69.6 | 6.37× faster |
| 2D vector squared length | pre-existing rows | 440.5 | 68.8 | 6.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,840.0 | 440.0 | 6.45× faster |
| random.uniform | 3 elements | 1,142.5 | 177.0 | 6.45× faster |
| Array protocol: contains | 1,024 int64 elements | 1,328.6 | 204.9 | 6.48× faster |
| unique: return index | 8 elements | 2,930.0 | 450.0 | 6.51× faster |
| zeros like | 1,024 elements | 972.5 | 149.3 | 6.51× faster |
| outer | 3 elements | 1,107.5 | 170.0 | 6.51× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,360.0 | 1,125.0 | 6.54× faster |
| sum | 1,024 elements | 1,143.0 | 173.8 | 6.58× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,710.0 | 2,370.0 | 6.63× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,950.0 | 1,800.0 | 6.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,330.0 | 200.0 | 6.65× faster |
| ones like | 3 elements | 779.0 | 117.0 | 6.66× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,865.0 | 280.0 | 6.66× faster |
| linspace | 1,024 elements | 3,351.4 | 502.5 | 6.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,935.0 | 440.0 | 6.67× faster |
| tile | 1,024 elements | 2,193.0 | 328.5 | 6.68× faster |
| argmax | 3 elements | 846.0 | 126.5 | 6.69× faster |
| argsort | 3 elements, non-monotonic | 921.5 | 137.0 | 6.73× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,165.0 | 4,030.0 | 6.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,800.0 | 6.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,155.0 | 4,255.0 | 6.85× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,910.0 | 4,210.0 | 6.87× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| linspace: dtype=int64 | 8 samples | 3,445.0 | 500.0 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| linspace: dtype=float64 | 8 samples | 3,050.0 | 440.0 | 6.93× faster |
| ptp | 3 elements | 1,360.5 | 196.0 | 6.94× faster |
| searchsorted | 3 elements | 675.0 | 96.5 | 6.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| round | 3 elements | 725.3 | 103.5 | 7.01× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,100.0 | 1,850.0 | 7.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,490.0 | 210.0 | 7.10× faster |
| allclose | 1,024 elements | 11,751.5 | 1,650.0 | 7.12× faster |
| diagflat | 3 elements | 2,611.5 | 354.5 | 7.37× faster |
| zeros like | 3 elements | 725.0 | 98.4 | 7.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| any | 3 elements | 1,258.0 | 169.5 | 7.42× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 180.0 | 7.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,450.0 | 1,000.0 | 7.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,800.0 | 3,450.0 | 7.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,350.0 | 1,650.0 | 7.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 500.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| linspace: retstep=True | 8 samples | 2,850.0 | 380.0 | 7.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,110.0 | 1,875.0 | 7.53× faster |
| isneginf | 3 elements | 828.5 | 110.0 | 7.53× faster |
| prod | 3 elements | 957.0 | 126.5 | 7.57× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,420.0 | 450.0 | 7.60× faster |
| Arguments: interp period | 8 elements | 6,470.0 | 850.0 | 7.61× faster |
| linspace: dtype=bool | 8 samples | 3,435.0 | 450.0 | 7.63× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,375.0 | 180.0 | 7.64× faster |
| linspace: endpoint=False | 8 samples | 2,760.0 | 360.0 | 7.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 240.0 | 7.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,460.0 | 3,430.0 | 7.71× faster |
| nansum | 1,024 elements, finite/NaN | 4,349.5 | 562.0 | 7.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,230.0 | 3,470.0 | 7.85× faster |
| cumsum | 3 elements | 1,061.5 | 134.5 | 7.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,025.0 | 3,650.0 | 7.95× faster |
| indices | 2 × 2 | 1,674.5 | 209.5 | 7.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 140.0 | 8.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,850.0 | 230.0 | 8.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,545.0 | 190.0 | 8.13× faster |
| cumprod | 3 elements | 990.1 | 121.4 | 8.16× faster |
| any | 1,024 elements | 1,385.0 | 166.5 | 8.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| interp.periodic | 3 elements | 5,617.0 | 667.5 | 8.41× faster |
| interp.unordered | 1,024 elements | 45,070.0 | 5,337.5 | 8.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| mean | 1,024 elements | 1,859.0 | 218.0 | 8.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,980.0 | 230.0 | 8.61× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,990.0 | 230.0 | 8.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| amax | 3 elements | 985.0 | 108.8 | 9.05× faster |
| var | 1,024 elements | 5,581.0 | 613.5 | 9.10× faster |
| roll | 1,024 elements | 4,519.0 | 496.5 | 9.10× faster |
| 3D vector squared distance | pre-existing rows | 663.2 | 72.7 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| amin | 3 elements | 985.0 | 107.5 | 9.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,048.5 | 2,180.0 | 9.20× faster |
| 2D vector squared distance | pre-existing rows | 670.6 | 72.9 | 9.20× faster |
| std | 1,024 elements | 5,924.0 | 643.5 | 9.21× faster |
| sum | 3 elements | 1,026.2 | 111.2 | 9.23× faster |
| cross | 1,024 × 3 | 16,635.5 | 1,801.5 | 9.23× faster |
| isposinf | 3 elements | 1,026.5 | 111.0 | 9.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 210.0 | 9.33× faster |
| sin | 1,024 elements | 4,003.9 | 426.0 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 800.4 | 84.1 | 9.52× faster |
| clip | 3 elements | 1,440.0 | 151.1 | 9.53× faster |
| 3D vector length (norm) | pre-existing rows | 798.8 | 83.0 | 9.62× faster |
| squared distance | 3 elements | 705.3 | 72.8 | 9.69× faster |
| fabs | 1,024 elements | 2,131.5 | 220.0 | 9.69× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,800.0 | 700.0 | 9.71× faster |
| Output reuse: any | 512 × 3, float64 | 5,085.0 | 520.0 | 9.78× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,470.0 | 250.0 | 9.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,880.0 | 190.0 | 9.89× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,475.0 | 250.0 | 9.90× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,490.0 | 1,250.0 | 9.99× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 175.0 | 10.06× faster |
| Output reuse: all | 512 × 3, float64 | 5,050.0 | 500.0 | 10.10× faster |
| Output reuse: mean | 8 × 3, float64 | 2,440.0 | 240.0 | 10.17× faster |
| tan | 1,024 elements | 4,407.5 | 431.9 | 10.20× faster |
| all | 3 elements | 1,153.3 | 112.2 | 10.28× faster |
| linalg.norm | 3 elements | 818.7 | 79.3 | 10.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 600.0 | 10.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,740.0 | 840.0 | 10.40× faster |
| nansum | 3 elements, finite/NaN | 2,298.5 | 219.5 | 10.47× faster |
| cos | 1,024 elements | 4,319.3 | 409.2 | 10.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| 2D vector distance | pre-existing rows | 1,094.1 | 102.7 | 10.65× faster |
| distance | 3 elements | 1,100.0 | 103.2 | 10.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,450.0 | 600.0 | 10.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,650.0 | 700.0 | 10.93× faster |
| mean | 3 elements | 1,679.0 | 153.5 | 10.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 600.0 | 11.00× faster |
| 3D vector distance | pre-existing rows | 1,146.4 | 103.3 | 11.10× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,802.0 | 1,666.0 | 11.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| linalg.det | 3 × 3 | 1,572.5 | 135.7 | 11.59× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| random.randint | 3 elements | 2,684.0 | 226.5 | 11.85× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,150.0 | 180.0 | 11.94× faster |
| determinant | 3 × 3 | 1,560.8 | 129.9 | 12.02× faster |
| Output reuse: var | 8 × 3, float64 | 5,565.0 | 460.0 | 12.10× faster |
| Output reuse: std | 8 × 3, float64 | 5,830.0 | 480.0 | 12.15× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,770.0 | 2,205.0 | 12.59× faster |
| Arguments: unique equal nan | 8 elements | 5,175.0 | 410.0 | 12.62× faster |
| unique: return counts | 8 elements | 5,255.0 | 410.0 | 12.82× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 225.0 | 12.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,160.0 | 2,160.0 | 13.04× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,295.0 | 2,170.0 | 13.04× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,660.0 | 2,100.0 | 13.17× faster |
| linspace | 3 elements | 2,644.0 | 200.6 | 13.18× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,270.0 | 2,250.0 | 13.45× faster |
| roll | 3 elements | 4,294.5 | 319.0 | 13.46× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,010.0 | 2,060.0 | 13.60× faster |
| tile | 3 elements | 1,940.5 | 140.0 | 13.86× faster |
| normalize | 3 elements | 1,286.0 | 92.1 | 13.96× faster |
| argwhere | 3 elements | 1,639.5 | 116.7 | 14.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,790.0 | 2,180.0 | 14.12× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,290.0 | 580.0 | 14.29× faster |
| 3D vector normalization | pre-existing rows | 1,324.1 | 92.6 | 14.30× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,055.0 | 560.0 | 14.38× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,085.0 | 630.0 | 14.42× faster |
| 2D vector normalization | pre-existing rows | 1,330.3 | 91.5 | 14.54× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,985.0 | 2,130.0 | 14.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 6,025.0 | 410.0 | 14.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.0 | 385.0 | 14.70× faster |
| nanmax | 3 elements, finite/NaN | 1,683.5 | 108.5 | 15.52× faster |
| Arguments: unique options | 8 elements | 9,765.0 | 620.0 | 15.75× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,325.0 | 400.0 | 15.81× faster |
| nanmin | 3 elements, finite/NaN | 1,713.0 | 106.5 | 16.08× faster |
| Arguments: std correction | 8 × 3, float64 | 6,305.0 | 390.0 | 16.17× faster |
| Array protocol: contains | 3 int64 elements | 1,096.6 | 67.8 | 16.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,970.0 | 1,600.0 | 16.23× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,880.0 | 1,580.0 | 16.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,225.0 | 380.0 | 16.38× faster |
| unique | 1,024 elements | 8,423.1 | 511.4 | 16.47× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,645.0 | 340.0 | 16.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,895.0 | 1,640.0 | 17.01× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,690.0 | 1,560.0 | 17.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,305.0 | 805.0 | 20.25× faster |
| unique | 3 elements | 4,900.0 | 224.4 | 21.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,520.0 | 720.0 | 29.89× faster |
| isclose | 3 elements | 8,405.5 | 266.5 | 31.54× faster |
| unique: axis=0, return index | 8 × 2 | 16,480.0 | 520.0 | 31.69× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,400.0 | 4,680.0 | 32.14× faster |
| unique: axis=0, return counts | 512 × 2 | 146,285.1 | 4,550.0 | 32.15× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,840.0 | 740.0 | 32.22× faster |
| std | 3 elements | 5,171.0 | 154.5 | 33.47× faster |
| unique: axis=0, return counts | 8 × 2 | 19,775.0 | 570.0 | 34.69× faster |
| unique: axis=0, return index | 512 × 2 | 147,550.1 | 4,080.0 | 36.16× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,550.1 | 5,050.0 | 38.33× faster |
| var | 3 elements | 4,780.5 | 119.0 | 40.17× faster |
| allclose | 3 elements | 9,593.0 | 155.5 | 61.69× faster |
| 3D vector cross product | pre-existing rows | 11,279.0 | 95.0 | 118.73× faster |
| cross | 3 elements | 11,358.0 | 94.5 | 120.19× faster |
| Array protocol: repr | 3 int64 elements | 13,042.5 | 106.5 | 122.46× faster |
| coplanar | 4 points | 13,503.5 | 50.5 | 267.40× faster |
| coplanar | 1,024 points | 701,954.8 | 979.5 | 716.65× faster |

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
