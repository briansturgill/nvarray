# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:57 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.20× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 70.0 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.8 | 56.3 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.0 | 71.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 55.6 | 56.2 | 1.01× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 88,886.0 | 89,042.0 | 1.00× slower |
| Array method: tolist.rows.int **NumPy wins** | 1,024 × 3 int64 | 73,115.0 | 73,187.0 | 1.00× slower |
| Array method: tolist | 3 elements | 129.0 | 126.7 | 1.02× faster |
| Array method: tolist | 1,024 elements | 16,317.0 | 15,457.5 | 1.06× faster |
| Array method: reshape | 1,024 elements | 169.9 | 160.9 | 1.06× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.0 | 206.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 217.8 | 202.5 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,367.5 | 65,877.0 | 1.10× faster |
| Array method: transpose | 3 elements | 186.5 | 169.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.1 | 87.8 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 271.1 | 243.1 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,894.5 | 52,455.5 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,399.8 | 1,237.4 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,221.4 | 1,078.3 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 152.0 | 129.0 | 1.18× faster |
| Array method: ravel | 1,024 elements | 114.4 | 94.7 | 1.21× faster |
| Array method: transpose | 1,024 elements | 196.5 | 162.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: ravel | 3 elements | 119.4 | 97.5 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| zeros | 1,024 elements | 203.6 | 162.2 | 1.26× faster |
| empty | 1,024 elements | 150.0 | 117.2 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,300.0 | 12,615.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: reshape | 3 elements | 169.3 | 129.3 | 1.31× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 710.0 | 540.0 | 1.31× faster |
| nvarray | 3 elements | 130.6 | 99.3 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| sqrt | 1,024 elements | 572.8 | 419.5 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| nvarray | 1,024 elements | 205.7 | 146.3 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,600.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 14,000.0 | 9,890.0 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,764.6 | 1,947.4 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,840.0 | 5,430.0 | 1.44× faster |
| random.seed | seed value | 1,378.0 | 950.5 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,650.0 | 1.45× faster |
| integer less | 1,024 elements, int64 | 396.4 | 272.0 | 1.46× faster |
| array | 3 elements | 217.0 | 148.8 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 280.0 | 1.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,265.0 | 9,740.0 | 1.46× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| multiply | 1,024 elements | 441.1 | 300.2 | 1.47× faster |
| zeros | 3 elements | 135.0 | 91.8 | 1.47× faster |
| radians | 3 elements | 215.0 | 145.7 | 1.48× faster |
| bincount | 3 elements | 240.5 | 162.5 | 1.48× faster |
| empty | 3 elements | 130.0 | 87.7 | 1.48× faster |
| arcsin | 1,024 elements | 4,037.5 | 2,693.5 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| float64 | scalar 3 | 129.0 | 86.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,250.0 | 3,490.0 | 1.50× faster |
| Array method: copy | 1,024 elements | 321.8 | 213.7 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| integer greater | 1,024 elements, int64 | 418.2 | 274.1 | 1.53× faster |
| remainder | 3 elements | 257.7 | 168.1 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,515.0 | 4,900.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 418.0 | 272.5 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 401.8 | 261.0 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,805.0 | 3,770.0 | 1.54× faster |
| random.rand | 1,024 elements | 3,772.0 | 2,449.5 | 1.54× faster |
| mod | 3 elements | 269.3 | 174.7 | 1.54× faster |
| less | 1,024 elements | 413.7 | 266.2 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Array method: flatten | 1,024 elements | 324.8 | 208.7 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 4,200.0 | 1.56× faster |
| arctan | 1,024 elements | 3,380.5 | 2,168.0 | 1.56× faster |
| deg2rad | 3 elements | 214.4 | 137.1 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 408.5 | 260.4 | 1.57× faster |
| greater | 1,024 elements | 406.6 | 258.8 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,325.0 | 1.57× faster |
| Array method: flatten | 3 elements | 175.9 | 111.7 | 1.57× faster |
| greater equal | 1,024 elements | 406.7 | 257.9 | 1.58× faster |
| fmax | 1,024 elements | 464.0 | 293.5 | 1.58× faster |
| integer operator.subtract | 1,024 elements, int64 | 478.9 | 302.9 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| iterable | 1,024 elements | 111.5 | 70.5 | 1.58× faster |
| iterable | 3 elements | 111.0 | 70.0 | 1.59× faster |
| Array method: all | 1,024 elements | 778.8 | 490.9 | 1.59× faster |
| operator.xor | 1,024 elements | 489.0 | 308.2 | 1.59× faster |
| less equal | 1,024 elements | 412.2 | 259.6 | 1.59× faster |
| trunc | 3 elements | 236.0 | 148.5 | 1.59× faster |
| equal | 1,024 elements | 430.4 | 270.6 | 1.59× faster |
| Array method: copy | 3 elements | 179.6 | 112.9 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 620.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.2 | 274.7 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,620.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| bitwise and | 1,024 elements | 474.3 | 294.4 | 1.61× faster |
| floor divide | 1,024 elements | 4,884.1 | 3,021.4 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 235.0 | 1.62× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 509.5 | 314.9 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 440.9 | 272.1 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| indices | 32 × 32 | 2,395.5 | 1,473.0 | 1.63× faster |
| bitwise xor | 1,024 elements | 477.0 | 292.5 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| bitwise or | 1,024 elements | 478.1 | 292.4 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 513.4 | 313.6 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 452.3 | 276.2 | 1.64× faster |
| fmin | 1,024 elements | 453.5 | 276.5 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 395.0 | 240.0 | 1.65× faster |
| integer subtract | 1,024 elements, int64 | 498.4 | 302.8 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 510.0 | 1.65× faster |
| isinf | 1,024 elements | 367.5 | 223.0 | 1.65× faster |
| isnan | 1,024 elements | 368.5 | 223.5 | 1.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.7 | 273.2 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 525.0 | 1.66× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 265.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,541.3 | 1,529.4 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| take | 1,024 elements | 1,438.0 | 862.5 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,600.0 | 1.67× faster |
| fabs | 3 elements | 234.0 | 140.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 641.7 | 382.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 440.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,340.0 | 4,360.0 | 1.68× faster |
| arcsinh | 1,024 elements | 6,844.0 | 4,064.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| divide | 1,024 elements | 456.2 | 270.1 | 1.69× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.6 | 130.3 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| sqrt out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 495.0 | 290.0 | 1.71× faster |
| not equal | 1,024 elements | 442.7 | 259.0 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 666.3 | 389.6 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 520.0 | 1.71× faster |
| rint | 1,024 elements | 398.5 | 232.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| fromiter | 3 elements | 434.0 | 253.0 | 1.72× faster |
| trunc | 1,024 elements | 382.0 | 222.5 | 1.72× faster |
| fmin.different | 1,024 elements | 417.5 | 242.5 | 1.72× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 550.0 | 1.73× faster |
| integer maximum | 1,024 elements, int64 | 432.7 | 250.5 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 740.0 | 1.73× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 280.0 | 1.73× faster |
| degrees | 3 elements | 215.8 | 124.4 | 1.73× faster |
| true divide | 3 elements | 238.9 | 137.6 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| floor divide | 3 elements | 269.8 | 155.2 | 1.74× faster |
| integer add | 3 elements, int64 | 243.0 | 139.6 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,075.0 | 1,190.0 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 750.0 | 1.75× faster |
| fmax | 3 elements | 283.0 | 162.0 | 1.75× faster |
| empty like | 3 elements | 204.5 | 117.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| integer multiply | 3 elements, int64 | 248.0 | 141.7 | 1.75× faster |
| isfinite | 1,024 elements | 357.5 | 203.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,080.0 | 6,280.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| integer subtract | 3 elements, int64 | 251.9 | 142.6 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| concatenate | 1,024 elements | 698.5 | 394.5 | 1.77× faster |
| rad2deg | 3 elements | 219.3 | 123.8 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,388.2 | 2,475.6 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 445.6 | 250.8 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| integer divide | 1,024 elements, int64 | 1,209.8 | 680.4 | 1.78× faster |
| arcsinh | 3 elements | 255.0 | 143.0 | 1.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,200.0 | 1.79× faster |
| logical and | 1,024 elements | 754.2 | 421.7 | 1.79× faster |
| signbit | 1,024 elements | 332.5 | 185.5 | 1.79× faster |
| true divide | 1,024 elements | 459.1 | 256.1 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| fmin | 3 elements | 274.0 | 152.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,390.0 | 1.80× faster |
| log1p | 3 elements | 244.5 | 135.5 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 360.0 | 1.81× faster |
| arctan2 | 3 elements | 270.3 | 149.6 | 1.81× faster |
| log10 | 3 elements | 259.5 | 143.5 | 1.81× faster |
| sinh | 3 elements | 252.5 | 139.5 | 1.81× faster |
| exp | 1,024 elements | 3,148.5 | 1,739.0 | 1.81× faster |
| subtract | 1,024 elements | 431.8 | 238.0 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 330.0 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,200.0 | 1.83× faster |
| logical not | 1,024 elements | 670.2 | 366.2 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 503.7 | 274.4 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 2,640.0 | 1.84× faster |
| operator.divmod | 3 elements | 574.6 | 311.7 | 1.84× faster |
| concatenate | 3 elements | 390.0 | 211.5 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 415.0 | 225.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| logical or | 1,024 elements | 788.7 | 425.8 | 1.85× faster |
| divide | 3 elements | 253.8 | 137.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,050.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| arcsin | 3 elements | 243.5 | 131.0 | 1.86× faster |
| expm1 | 3 elements | 245.5 | 132.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| absolute | 1,024 elements | 370.9 | 198.6 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,330.0 | 4,460.0 | 1.87× faster |
| integer pow | 3 elements, int64 | 241.1 | 129.0 | 1.87× faster |
| integer divmod | 3 elements, int64 | 552.0 | 295.2 | 1.87× faster |
| logical xor | 3 elements | 249.7 | 133.5 | 1.87× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| ndim | 1,024 elements | 160.0 | 85.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 470.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| ndim | 3 elements | 160.0 | 85.0 | 1.88× faster |
| rint | 3 elements | 249.0 | 132.0 | 1.89× faster |
| arctan | 3 elements | 240.0 | 127.0 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 820.0 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,910.0 | 1,010.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,230.0 | 3,815.0 | 1.90× faster |
| right shift | 3 elements | 242.4 | 127.8 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,234.7 | 650.4 | 1.90× faster |
| abs | 1,024 elements | 369.9 | 194.7 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,766.5 | 2,503.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 383.8 | 200.4 | 1.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| log | 3 elements | 254.0 | 132.5 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 1,244.8 | 648.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| integer floor divide | 3 elements, int64 | 238.6 | 124.2 | 1.92× faster |
| logical or | 3 elements | 264.4 | 137.5 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| exp | 3 elements | 242.5 | 126.0 | 1.92× faster |
| add | 1,024 elements | 433.0 | 224.9 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 96.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,215.0 | 630.0 | 1.93× faster |
| left shift | 3 elements | 244.0 | 126.3 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 520.0 | 1.94× faster |
| log2 | 3 elements | 256.5 | 132.0 | 1.94× faster |
| copy | 1,024 elements | 473.0 | 243.0 | 1.95× faster |
| Array method: astype | 3 elements | 235.4 | 120.9 | 1.95× faster |
| integer power | 3 elements, int64 | 251.0 | 128.9 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 580.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Array method: max | 1,024 elements | 460.5 | 236.2 | 1.95× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,010.0 | 1.95× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D vector component-wise division | pre-existing rows | 260.1 | 133.2 | 1.95× faster |
| integer operator.less | 1,024 elements, int64 | 531.4 | 272.0 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,550.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| Output reuse: logical not | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| Array method: astype | 1,024 elements | 464.2 | 235.7 | 1.97× faster |
| Array method: min | 1,024 elements | 463.3 | 234.3 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 470.0 | 1.98× faster |
| hypot | 3 elements | 245.6 | 124.1 | 1.98× faster |
| fmin.different | 3 elements | 237.5 | 120.0 | 1.98× faster |
| negative | 1,024 elements | 378.0 | 190.9 | 1.98× faster |
| bitwise xor | 3 elements | 240.7 | 121.4 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,300.0 | 1.98× faster |
| log1p | 1,024 elements | 4,964.5 | 2,499.5 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 237.5 | 119.5 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,740.0 | 3,890.0 | 1.99× faster |
| integer not equal | 1,024 elements, int64 | 671.2 | 337.2 | 1.99× faster |
| sin | 3 elements | 219.1 | 109.9 | 1.99× faster |
| empty like | 1,024 elements | 230.5 | 115.5 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,415.0 | 1,210.0 | 2.00× faster |
| square | 1,024 elements | 400.5 | 200.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 360.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 840.0 | 420.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 420.0 | 2.00× faster |
| 3D vector component-wise division | pre-existing rows | 266.1 | 133.0 | 2.00× faster |
| bitwise or | 3 elements | 243.5 | 121.7 | 2.00× faster |
| expm1 | 1,024 elements | 3,843.0 | 1,920.0 | 2.00× faster |
| floor | 1,024 elements | 366.8 | 183.0 | 2.00× faster |
| integer minimum | 3 elements, int64 | 252.6 | 125.9 | 2.01× faster |
| bitwise and | 3 elements | 247.2 | 123.2 | 2.01× faster |
| column stack | 1,024 elements | 1,689.5 | 842.0 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 273.8 | 136.3 | 2.01× faster |
| integer mod | 3 elements, int64 | 241.9 | 120.4 | 2.01× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| sign | 1,024 elements | 727.7 | 359.6 | 2.02× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| bitwise invert | 3 elements | 214.2 | 105.8 | 2.02× faster |
| Output reuse: tan | 8 × 3, float64 | 405.0 | 200.0 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 263.3 | 129.9 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| copy | 3 elements | 309.0 | 152.0 | 2.03× faster |
| integer remainder | 3 elements, int64 | 241.8 | 118.9 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,250.0 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,570.0 | 770.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| cos | 3 elements | 218.8 | 106.8 | 2.05× faster |
| integer negative | 3 elements, int64 | 215.3 | 105.0 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| signbit | 3 elements | 231.0 | 112.5 | 2.05× faster |
| maximum | 1,024 elements | 460.0 | 223.4 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,650.0 | 800.0 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| integer add | 1,024 elements, int64 | 484.8 | 235.0 | 2.06× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 290.0 | 2.07× faster |
| integer not equal | 3 elements, int64 | 242.7 | 117.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 388.5 | 187.5 | 2.07× faster |
| integer operator.power | 3 elements, int64 | 259.6 | 125.2 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,080.0 | 520.0 | 2.08× faster |
| minimum | 3 elements | 244.9 | 117.7 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| arccos | 3 elements | 230.4 | 110.5 | 2.09× faster |
| integer greater | 3 elements, int64 | 243.4 | 116.7 | 2.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,800.0 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 412.5 | 197.6 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,940.0 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| integer less equal | 3 elements, int64 | 257.4 | 123.2 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 330.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,665.0 | 5,100.0 | 2.09× faster |
| integer greater equal | 3 elements, int64 | 256.4 | 122.6 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.7 | 128.3 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 4,116.7 | 1,965.3 | 2.09× faster |
| less | 3 elements | 259.9 | 123.8 | 2.10× faster |
| integer less | 3 elements, int64 | 256.6 | 122.2 | 2.10× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| ceil | 1,024 elements | 372.7 | 177.1 | 2.10× faster |
| integer equal | 3 elements, int64 | 243.5 | 115.7 | 2.10× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| frombuffer.writable | 3 elements | 202.5 | 96.0 | 2.11× faster |
| square | 3 elements | 237.5 | 112.5 | 2.11× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| isfinite | 3 elements | 238.5 | 112.5 | 2.12× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,550.0 | 730.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| minimum | 1,024 elements | 473.7 | 222.8 | 2.13× faster |
| invert | 3 elements | 215.0 | 101.1 | 2.13× faster |
| integer maximum | 3 elements, int64 | 252.1 | 118.4 | 2.13× faster |
| sign | 3 elements | 218.9 | 102.8 | 2.13× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| copysign | 3 elements | 256.5 | 119.5 | 2.15× faster |
| operator.right shift | 3 elements | 270.0 | 125.7 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 200.0 | 2.15× faster |
| logical and | 3 elements | 262.2 | 121.8 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| not equal | 3 elements | 248.1 | 115.0 | 2.16× faster |
| operator.left shift | 3 elements | 283.1 | 131.2 | 2.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 278.6 | 129.1 | 2.16× faster |
| operator.floordiv | 3 elements | 268.0 | 124.0 | 2.16× faster |
| isscalar | 1,024 elements | 555.5 | 256.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| isinf | 3 elements | 246.0 | 113.5 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 315.0 | 145.0 | 2.17× faster |
| right shift | 1,024 elements | 553.9 | 254.8 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,600.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,150.0 | 2.17× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,305.0 | 1,060.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 4,800.0 | 2.18× faster |
| negative | 3 elements | 228.9 | 105.1 | 2.18× faster |
| bitwise not | 3 elements | 221.3 | 101.6 | 2.18× faster |
| tan | 3 elements | 231.7 | 106.2 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,300.0 | 2.18× faster |
| size | 3 elements | 197.5 | 90.5 | 2.18× faster |
| integer positive | 3 elements, int64 | 230.5 | 105.6 | 2.18× faster |
| isscalar | 3 elements | 566.5 | 259.5 | 2.18× faster |
| isnan | 3 elements | 248.0 | 113.5 | 2.19× faster |
| copysign | 1,024 elements | 703.0 | 321.5 | 2.19× faster |
| positive | 3 elements | 222.2 | 101.6 | 2.19× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| greater | 3 elements | 258.2 | 117.8 | 2.19× faster |
| interp.periodic | 1,024 elements | 24,662.0 | 11,249.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,070.0 | 1,400.0 | 2.19× faster |
| size | 1,024 elements | 198.5 | 90.5 | 2.19× faster |
| less equal | 3 elements | 258.0 | 117.3 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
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
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| operator.xor | 3 elements | 281.6 | 128.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| equal | 3 elements | 255.0 | 115.9 | 2.20× faster |
| integer operator.remainder | 3 elements, int64 | 260.7 | 118.2 | 2.21× faster |
| greater equal | 3 elements | 255.3 | 115.6 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,630.0 | 2.21× faster |
| operator.right shift | 1,024 elements | 565.8 | 255.9 | 2.21× faster |
| left shift | 1,024 elements | 540.1 | 244.1 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer operator.add | 1,024 elements, int64 | 475.5 | 214.7 | 2.21× faster |
| integer abs | 3 elements, int64 | 216.3 | 97.5 | 2.22× faster |
| sqrt | 3 elements | 210.2 | 94.6 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.4 | 129.5 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D vector absolute value | pre-existing rows | 218.0 | 97.3 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 282.0 | 125.6 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| logical not | 3 elements | 218.2 | 96.7 | 2.26× faster |
| arange | 3 elements | 277.9 | 123.1 | 2.26× faster |
| operator.left shift | 1,024 elements | 534.0 | 236.1 | 2.26× faster |
| operator.divmod | 1,024 elements | 1,933.5 | 854.8 | 2.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 436.7 | 192.5 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 277.0 | 122.0 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 275.6 | 121.1 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 900.0 | 2.28× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer operator.greater | 3 elements, int64 | 277.9 | 121.8 | 2.28× faster |
| reshape | 1,024 elements | 498.0 | 218.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 432.5 | 189.2 | 2.29× faster |
| pow | 1,024 elements | 6,809.1 | 2,976.4 | 2.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 217.3 | 94.8 | 2.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 205.0 | 2.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,330.0 | 580.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 287.6 | 124.5 | 2.31× faster |
| vstack | 1,024 elements | 1,622.0 | 702.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 350.0 | 2.31× faster |
| operator.floordiv | 1,024 elements | 1,221.4 | 527.6 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,250.0 | 8,300.0 | 2.32× faster |
| atleast 1d | 3 elements | 206.5 | 89.0 | 2.32× faster |
| integer operator.invert | 3 elements, int64 | 242.4 | 104.3 | 2.32× faster |
| absolute | 3 elements | 218.8 | 94.1 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 462.8 | 199.0 | 2.33× faster |
| integer operator.positive | 3 elements, int64 | 245.0 | 105.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| atleast 1d | 1,024 elements | 206.5 | 88.5 | 2.33× faster |
| abs | 3 elements | 219.4 | 94.0 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 283.0 | 121.1 | 2.34× faster |
| atleast 2d | 3 elements | 384.5 | 164.5 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.0 | 4,960.0 | 2.34× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.4 | 505.7 | 2.34× faster |
| floor | 3 elements | 217.2 | 92.7 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 4,500.0 | 2.34× faster |
| atleast 2d | 1,024 elements | 386.0 | 164.5 | 2.35× faster |
| arccos | 1,024 elements | 4,327.5 | 1,842.7 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 234.4 | 99.5 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| hypot | 1,024 elements | 4,215.1 | 1,779.1 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,600.0 | 2.37× faster |
| unravel index | 3 elements | 533.5 | 225.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 400.0 | 2.38× faster |
| integer absolute | 3 elements, int64 | 229.8 | 96.7 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,670.0 | 700.0 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,840.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| logical xor | 1,024 elements | 862.5 | 360.5 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 479.7 | 200.4 | 2.39× faster |
| column stack | 3 elements | 1,169.5 | 488.5 | 2.39× faster |
| 3D vector unary plus | pre-existing rows | 238.4 | 99.5 | 2.40× faster |
| ceil | 3 elements | 217.9 | 90.9 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| result type | 1,024 elements | 165.6 | 69.0 | 2.40× faster |
| round.decimals | 3 elements | 1,555.5 | 646.5 | 2.41× faster |
| power | 1,024 elements | 6,816.8 | 2,831.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 220.0 | 2.41× faster |
| nonzero | 3 elements | 413.0 | 171.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| divmod | 1,024 elements | 5,207.0 | 2,153.5 | 2.42× faster |
| result type | 3 elements | 167.6 | 69.3 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 252.0 | 103.9 | 2.43× faster |
| integer operator.absolute | 3 elements, int64 | 247.9 | 102.1 | 2.43× faster |
| around.decimals | 3 elements | 1,571.0 | 646.5 | 2.43× faster |
| 2D vector negation | pre-existing rows | 237.8 | 97.7 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,150.0 | 2.43× faster |
| 3D vector negation | pre-existing rows | 236.8 | 97.2 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| invert | 1,024 elements | 443.8 | 181.6 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,500.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,840.0 | 1,160.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,117.0 | 3,723.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,750.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| log2 | 1,024 elements | 3,782.0 | 1,539.0 | 2.46× faster |
| bitwise invert | 1,024 elements | 451.1 | 183.5 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,900.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,850.0 | 2.47× faster |
| diagonal | 1 × 3 | 497.5 | 201.5 | 2.47× faster |
| around.decimals | 1,024 elements | 2,143.0 | 866.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,650.0 | 4,300.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 4,300.0 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 489.2 | 197.5 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,150.0 | 2.48× faster |
| round.decimals | 1,024 elements | 2,139.5 | 859.0 | 2.49× faster |
| diag | 32 elements | 981.0 | 393.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: power | 8 × 3, float64 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,750.0 | 1,500.0 | 2.50× faster |
| array equiv | 1,024 elements | 1,333.0 | 532.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 477.7 | 190.6 | 2.51× faster |
| frombuffer | 1,024 elements | 221.0 | 88.0 | 2.51× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 2,210.0 | 2.52× faster |
| vstack | 3 elements | 1,238.5 | 491.0 | 2.52× faster |
| Array method: prod | 3 elements | 438.0 | 173.5 | 2.52× faster |
| where(condition): 2d | 512 × 2 | 4,090.0 | 1,620.0 | 2.52× faster |
| frombuffer | 3 elements | 220.0 | 87.0 | 2.53× faster |
| power | 3 elements | 276.9 | 109.4 | 2.53× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,750.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| diag | 3 elements | 750.5 | 295.5 | 2.54× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.0 | 6,750.0 | 2.54× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 185.0 | 2.54× faster |
| pow | 3 elements | 274.6 | 107.9 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| add | 3 elements | 246.9 | 96.9 | 2.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 2,180.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.0 | 3,700.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Array method: min | 3 elements | 373.0 | 145.7 | 2.56× faster |
| bitwise not | 1,024 elements | 467.3 | 182.4 | 2.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 480.0 | 2.56× faster |
| full | 1,024 elements | 721.5 | 281.5 | 2.56× faster |
| Array method: max | 3 elements | 389.0 | 151.5 | 2.57× faster |
| log | 1,024 elements | 3,796.0 | 1,476.5 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 175.0 | 2.57× faster |
| unravel index | 1,024 elements | 1,822.0 | 708.5 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 7,320.0 | 2,840.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,150.0 | 445.0 | 2.58× faster |
| shape | 3 elements | 182.5 | 70.5 | 2.59× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,645.0 | 635.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 1,994.4 | 769.3 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 880.0 | 2.60× faster |
| subtract | 3 elements | 241.9 | 93.1 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,150.0 | 3,900.0 | 2.60× faster |
| bool | scalar 3 | 196.5 | 75.5 | 2.60× faster |
| reshape | 3 elements | 508.0 | 195.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,350.0 | 2.63× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 175.0 | 2.63× faster |
| bool | scalar 1,024 | 198.5 | 75.5 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 950.0 | 2.63× faster |
| shape | 1,024 elements | 183.0 | 69.5 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| diagonal | 32 × 32 | 531.0 | 201.0 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,850.0 | 4,100.0 | 2.65× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| sinh | 1,024 elements | 6,498.0 | 2,450.0 | 2.65× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,275.0 | 480.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,100.0 | 2.66× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 690.0 | 2.66× faster |
| outer | 1,024 elements | 6,707.0 | 2,520.0 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| multiply | 3 elements | 247.1 | 92.4 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 900.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,850.0 | 4,050.0 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,550.0 | 950.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| transpose | 16 × 64 | 312.5 | 116.0 | 2.69× faster |
| 3D vector addition | pre-existing rows | 266.8 | 99.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,600.0 | 2.70× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D vector addition | pre-existing rows | 265.3 | 98.2 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 880.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,450.0 | 4,600.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,170.0 | 1,540.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| transpose | 1 × 3 | 313.0 | 115.5 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.0 | 730.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| ones | 1,024 elements | 783.2 | 288.3 | 2.72× faster |
| eye | 32 × 32 | 1,023.0 | 375.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 465.0 | 170.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,350.0 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 285.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,450.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.0 | 3,740.0 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| array equal | 1,024 elements | 1,193.0 | 432.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 294.5 | 106.5 | 2.77× faster |
| array equiv | 3 elements | 1,074.5 | 388.5 | 2.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: any | 3 elements | 723.5 | 261.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| divmod | 3 elements | 557.1 | 200.1 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| full like | 1,024 elements | 851.5 | 305.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.8 | 136.9 | 2.80× faster |
| eye | 2 × 2 | 766.5 | 274.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 300.0 | 2.80× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.2 | 94.5 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| arctan2 | 1,024 elements | 8,625.6 | 3,053.4 | 2.82× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.5 | 93.9 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,650.0 | 4,100.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,050.0 | 4,200.0 | 2.87× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,250.0 | 2.88× faster |
| all | 1,024 elements | 1,303.9 | 451.4 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| stack | 1,024 elements | 1,892.3 | 654.9 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,858.0 | 643.0 | 2.89× faster |
| flip | 1,024 elements | 346.0 | 119.5 | 2.90× faster |
| Output reuse: logical not | 512 × 3, float64 | 985.0 | 340.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,930.0 | 1,010.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,950.0 | 4,100.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,950.0 | 4,100.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| flip | 3 elements | 348.0 | 119.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| normalize | 1,024 elements | 1,905.8 | 651.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 750.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,300.0 | 2.93× faster |
| sort | 3 elements, non-monotonic | 609.0 | 207.5 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,400.0 | 2.94× faster |
| count nonzero | 3 elements | 237.0 | 80.5 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,065.0 | 360.0 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 500.0 | 2.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 280.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 290.0 | 2.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,300.0 | 2.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,400.0 | 2.98× faster |
| Arguments: interp period | 512 elements | 10,015.0 | 3,360.0 | 2.98× faster |
| integer pow | 1,024 elements, int64 | 1,511.5 | 507.1 | 2.98× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,770.0 | 590.0 | 3.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,440.0 | 810.0 | 3.01× faster |
| stack | 3 elements | 1,327.0 | 437.9 | 3.03× faster |
| arange | 1,024 elements | 654.0 | 215.6 | 3.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 2,500.0 | 3.04× faster |
| intp | scalar 3 | 225.0 | 74.0 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,100.0 | 3.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,959.5 | 643.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 3D vector subtraction | pre-existing rows | 280.6 | 92.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 950.0 | 3.05× faster |
| Output reuse: sum | 512 × 3, float64 | 5,495.0 | 1,800.0 | 3.05× faster |
| trace | 32 × 32 | 777.0 | 254.5 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,230.0 | 730.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 520.0 | 170.0 | 3.06× faster |
| array equal | 3 elements | 881.0 | 288.0 | 3.06× faster |
| frombuffer.offset | 3 elements | 410.0 | 134.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,400.0 | 3.06× faster |
| Array method: sum | 1,024 elements | 517.6 | 168.6 | 3.07× faster |
| integer power | 1,024 elements, int64 | 1,487.2 | 484.1 | 3.07× faster |
| 2D vector subtraction | pre-existing rows | 279.0 | 90.7 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 4,900.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,950.0 | 630.0 | 3.10× faster |
| squeeze | 1 × 3 | 235.5 | 76.0 | 3.10× faster |
| fliplr | 3 elements | 279.0 | 90.0 | 3.10× faster |
| intp | scalar 1,024 | 229.5 | 74.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,800.0 | 3.10× faster |
| fliplr | 1,024 elements | 278.0 | 89.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,511.6 | 485.7 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 133.5 | 3.11× faster |
| ix  | 1,024 elements | 1,663.7 | 534.2 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.0 | 4,800.0 | 3.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,417.9 | 453.8 | 3.12× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 480.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,950.0 | 3.13× faster |
| int64 | scalar 3 | 219.0 | 70.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| positive | 1,024 elements | 604.8 | 192.6 | 3.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 535.0 | 170.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 200.0 | 3.15× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,000.0 | 3.16× faster |
| isneginf | 1,024 elements | 1,102.5 | 348.5 | 3.16× faster |
| Array protocol: iter | 3 int64 elements | 469.9 | 148.4 | 3.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.6 | 162.2 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| matmul | 3 elements | 451.5 | 142.3 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,905.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 680.0 | 3.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.4 | 167.5 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,950.0 | 3.18× faster |
| 2D vector addition | indexed row, tuple as right operand | 531.7 | 167.2 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| count nonzero | 1,024 elements | 534.5 | 167.5 | 3.19× faster |
| int64 | scalar 1,024 | 235.0 | 73.5 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| maximum | 3 elements | 391.7 | 122.4 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,650.0 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| Output reuse: std | 512 × 3, float64 | 16,455.0 | 5,130.0 | 3.21× faster |
| trace | 1 × 3 | 783.0 | 244.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| random.randint | 1,024 elements | 8,884.5 | 2,761.5 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 505.8 | 156.8 | 3.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,600.0 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,235.0 | 690.0 | 3.24× faster |
| argmax | 1,024 elements | 1,040.5 | 321.0 | 3.24× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.2 | 156.5 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,285.0 | 1,010.0 | 3.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 660.0 | 3.26× faster |
| 2D vector addition | indexed row, tuple as left operand | 506.3 | 154.9 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,275.0 | 695.0 | 3.27× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.7 | 163.0 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 380.0 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 550.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| Array method: any | 1,024 elements | 860.5 | 261.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| integer remainder | 1,024 elements, int64 | 1,617.1 | 489.0 | 3.31× faster |
| integer mod | 1,024 elements, int64 | 1,626.8 | 491.7 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 310.0 | 3.32× faster |
| broadcast arrays | 1,024 elements | 926.0 | 278.5 | 3.32× faster |
| ix  | 3 elements | 1,639.2 | 492.1 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 18,621.5 | 5,588.6 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 270.0 | 3.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,510.0 | 4,950.0 | 3.34× faster |
| where | 3 elements | 489.5 | 146.6 | 3.34× faster |
| Arguments: std correction | 512 × 3, float64 | 16,545.0 | 4,955.0 | 3.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.4 | 155.1 | 3.36× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.9 | 157.3 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,664.0 | 494.5 | 3.37× faster |
| random.rand | 3 elements | 436.0 | 129.5 | 3.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,445.0 | 2,210.0 | 3.37× faster |
| moveaxis | 16 × 64 | 2,004.5 | 594.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 516.4 | 152.8 | 3.38× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 526.1 | 155.6 | 3.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 310.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| flatnonzero | 3 elements | 785.0 | 231.5 | 3.39× faster |
| cumprod | 1,024 elements | 4,478.0 | 1,319.9 | 3.39× faster |
| Array method: sum | 3 elements | 373.7 | 110.1 | 3.39× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.0 | 149.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.3 | 155.6 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 2,340.0 | 3.41× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.3 | 154.4 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.8 | 153.9 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,642.8 | 479.3 | 3.43× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,270.0 | 370.0 | 3.43× faster |
| moveaxis | 1 × 3 | 2,035.5 | 593.0 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| meshgrid | two 32-element vectors | 7,835.5 | 2,264.5 | 3.46× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 260.0 | 3.46× faster |
| diff | 1,024 elements | 1,644.5 | 473.0 | 3.48× faster |
| log10 | 1,024 elements | 5,530.0 | 1,590.5 | 3.48× faster |
| 2D vector addition | existing row, tuple as left operand | 425.7 | 122.4 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 540.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| diff | 3 elements | 1,387.0 | 395.0 | 3.51× faster |
| integer divide | 3 elements, int64 | 519.9 | 147.9 | 3.52× faster |
| Output reuse: round | 512 × 3, float64 | 1,020.0 | 290.0 | 3.52× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 2,075.0 | 3.53× faster |
| integer true divide | 3 elements, int64 | 529.3 | 149.7 | 3.54× faster |
| broadcast arrays | 3 elements | 977.0 | 276.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| remainder | 1,024 elements | 4,894.8 | 1,375.1 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 557.2 | 155.6 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,920.0 | 1,640.0 | 3.61× faster |
| where | 1,024 elements | 1,128.3 | 312.4 | 3.61× faster |
| Arguments: ones like shape | 8 × 3, float64 | 940.0 | 260.0 | 3.62× faster |
| ravel multi index | 3 elements | 618.5 | 171.0 | 3.62× faster |
| identity | 32 × 32 | 1,471.5 | 406.5 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 480.0 | 3.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,285.0 | 630.0 | 3.63× faster |
| 3D vector addition | existing row, tuple as left operand | 443.1 | 122.0 | 3.63× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,890.0 | 520.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,000.0 | 550.0 | 3.64× faster |
| ones like | 1,024 elements | 1,039.0 | 285.5 | 3.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 610.0 | 3.64× faster |
| take | 3 elements | 704.0 | 193.0 | 3.65× faster |
| 2D vector subtraction | existing row, tuple as right operand | 442.7 | 121.2 | 3.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 1,910.0 | 3.67× faster |
| integer operator.matmul | 3 elements, int64 | 483.6 | 131.6 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,100.0 | 3.68× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 225.0 | 3.69× faster |
| mod | 1,024 elements | 5,080.7 | 1,375.5 | 3.69× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 428.4 | 115.9 | 3.70× faster |
| Arguments: std ddof | 512 × 3, float64 | 18,375.0 | 4,970.0 | 3.70× faster |
| Output reuse: mean | 512 × 3, float64 | 6,695.0 | 1,810.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.1 | 114.6 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 3,950.0 | 1,065.0 | 3.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,935.0 | 1,330.0 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,610.0 | 970.0 | 3.72× faster |
| vecdot | 3 elements | 417.0 | 112.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 220.0 | 3.73× faster |
| squared distance | 1,024 elements | 1,253.4 | 336.2 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,095.0 | 830.0 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.0 | 121.0 | 3.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,000.0 | 1,330.0 | 3.76× faster |
| hstack | 1,024 elements | 1,351.4 | 359.3 | 3.76× faster |
| linalg.norm | 1,024 elements | 1,195.6 | 317.1 | 3.77× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| identity | 2 × 2 | 1,117.5 | 295.5 | 3.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 205.0 | 3.80× faster |
| 3D vector subtraction | existing row, tuple as right operand | 454.7 | 119.4 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 438.8 | 115.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| broadcast shapes | 1,024 elements | 888.0 | 232.5 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.5 | 116.6 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| rollaxis | 1 × 3 | 505.0 | 131.5 | 3.84× faster |
| fromiter | 1,024 elements | 13,820.0 | 3,598.5 | 3.84× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 460.0 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| deg2rad | 1,024 elements | 1,180.0 | 305.6 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 465.8 | 120.6 | 3.86× faster |
| radians | 1,024 elements | 1,177.9 | 304.8 | 3.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,470.0 | 380.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.1 | 116.1 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,470.0 | 2,440.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| broadcast shapes | 3 elements | 910.5 | 234.0 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 380.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| integer operator.true divide | 3 elements, int64 | 555.7 | 142.4 | 3.90× faster |
| 3D vector addition | existing row, tuple as right operand | 453.9 | 116.1 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 451.9 | 115.4 | 3.92× faster |
| rollaxis | 16 × 64 | 517.0 | 132.0 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 452.6 | 114.9 | 3.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 900.0 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 459.5 | 115.6 | 3.97× faster |
| Array method: all | 3 elements | 609.8 | 153.3 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 448.4 | 112.5 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| matmul | 1,024 elements | 884.8 | 221.2 | 4.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,320.0 | 330.0 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,325.0 | 1,330.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,340.0 | 4.01× faster |
| isposinf | 1,024 elements | 1,401.0 | 349.5 | 4.01× faster |
| expand dims | 1,024 elements | 1,173.0 | 292.0 | 4.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,490.0 | 370.0 | 4.03× faster |
| rad2deg | 1,024 elements | 1,181.4 | 293.1 | 4.03× faster |
| repeat | 1,024 elements | 1,865.0 | 458.0 | 4.07× faster |
| expand dims | 3 elements | 1,177.0 | 289.0 | 4.07× faster |
| broadcast to | 1,024 elements | 1,578.5 | 386.5 | 4.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,200.0 | 1,020.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,950.0 | 1,200.0 | 4.12× faster |
| ptp | 1,024 elements | 1,556.5 | 376.5 | 4.13× faster |
| cumsum | 1,024 elements | 4,442.5 | 1,072.5 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,350.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,750.0 | 2,800.0 | 4.20× faster |
| full | 3 elements | 478.5 | 114.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 550.0 | 4.20× faster |
| Output reuse: amax | 512 × 3, float64 | 8,920.0 | 2,120.0 | 4.21× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 605.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 710.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,650.0 | 1,100.0 | 4.23× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,310.0 | 7,165.0 | 4.23× faster |
| clip | 1,024 elements | 1,610.1 | 380.3 | 4.23× faster |
| unique: return index | 512 elements | 9,030.0 | 2,130.0 | 4.24× faster |
| degrees | 1,024 elements | 1,243.0 | 293.0 | 4.24× faster |
| broadcast to | 3 elements | 1,642.0 | 387.0 | 4.24× faster |
| bincount | 1,024 elements | 1,247.5 | 294.0 | 4.24× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 190.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,950.0 | 2,800.0 | 4.27× faster |
| array split | 1,024 elements | 4,396.0 | 1,029.0 | 4.27× faster |
| full like | 3 elements | 607.0 | 142.0 | 4.27× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,540.0 | 360.0 | 4.28× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 450.0 | 4.31× faster |
| around | 1,024 elements | 898.0 | 208.0 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| Output reuse: var | 512 × 3, float64 | 15,980.0 | 3,700.0 | 4.32× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,855.0 | 890.0 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,902.0 | 5,055.8 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| round | 1,024 elements | 824.1 | 189.6 | 4.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 2,800.0 | 4.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,575.0 | 1,050.0 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 333.7 | 76.5 | 4.36× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,365.0 | 6,730.0 | 4.36× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 300.0 | 4.37× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,440.0 | 1,010.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| dot | 3 elements | 345.7 | 78.1 | 4.43× faster |
| split | 1,024 elements | 4,886.0 | 1,103.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| vecdot | 1,024 elements | 870.5 | 196.0 | 4.44× faster |
| Output reuse: prod | 512 × 3, float64 | 4,510.0 | 1,015.0 | 4.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| linspace: endpoint=False | 512 samples | 2,890.0 | 650.0 | 4.45× faster |
| repeat | 3 elements | 636.0 | 143.0 | 4.45× faster |
| Array protocol: iter | 1,024 int64 elements | 22,114.0 | 4,960.4 | 4.46× faster |
| interp.unordered | 3 elements | 550.0 | 123.0 | 4.47× faster |
| Output reuse: stack | 512 × 3, float64 | 5,010.0 | 1,120.0 | 4.47× faster |
| meshgrid | two 3-element vectors | 7,254.5 | 1,615.5 | 4.49× faster |
| array split | 3 elements | 3,813.0 | 848.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,110.0 | 3,580.0 | 4.50× faster |
| operator.matmul | 3 elements | 443.5 | 98.5 | 4.50× faster |
| Arguments: var correction | 512 × 3, float64 | 16,020.0 | 3,550.0 | 4.51× faster |
| split | 3 elements | 4,385.5 | 971.0 | 4.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 1,200.0 | 4.54× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,964.9 | 3,515.0 | 4.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 850.0 | 4.59× faster |
| interp | 3 elements | 553.5 | 120.5 | 4.59× faster |
| Output reuse: take | 512 × 3, float64 | 2,125.0 | 460.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,400.0 | 5,680.0 | 4.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,780.0 | 380.0 | 4.68× faster |
| 3D vector dot product | pre-existing rows | 346.3 | 73.8 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,475.0 | 520.0 | 4.76× faster |
| 2D vector dot product | pre-existing rows | 347.7 | 73.0 | 4.76× faster |
| inner | 1,024 elements | 887.0 | 186.0 | 4.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,970.0 | 5,645.0 | 4.78× faster |
| interp | 1,024 elements | 3,326.5 | 693.5 | 4.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 505.0 | 4.83× faster |
| distance | 1,024 elements | 1,753.2 | 362.8 | 4.83× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,950.0 | 4.87× faster |
| Array method: mean | 1,024 elements | 1,542.0 | 316.5 | 4.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,930.0 | 395.0 | 4.89× faster |
| argwhere | 1,024 elements | 3,606.6 | 737.9 | 4.89× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| operator.matmul | 1,024 elements | 879.5 | 178.5 | 4.93× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,850.0 | 2,400.0 | 4.94× faster |
| prod | 1,024 elements | 2,268.0 | 458.5 | 4.95× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,890.0 | 980.0 | 4.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,930.0 | 985.0 | 5.01× faster |
| array | 1,024 elements | 18,733.0 | 3,734.4 | 5.02× faster |
| Output reuse: round | 8 × 3, float64 | 805.0 | 160.0 | 5.03× faster |
| dot | 1,024 elements | 785.7 | 156.0 | 5.04× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,820.0 | 360.0 | 5.06× faster |
| zeros like: dtype=int | 8 elements | 860.0 | 170.0 | 5.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,245.0 | 640.0 | 5.07× faster |
| amax | 1,024 elements | 1,041.8 | 204.3 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,130.0 | 610.0 | 5.13× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,740.0 | 530.0 | 5.17× faster |
| nonzero | 1,024 elements | 2,286.0 | 442.0 | 5.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,490.0 | 480.0 | 5.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,145.0 | 980.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 380.0 | 5.26× faster |
| flatnonzero | 1,024 elements | 2,814.0 | 534.5 | 5.26× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,200.0 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,495.0 | 1,800.0 | 5.28× faster |
| squared length | 1,024 elements | 817.8 | 154.8 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,615.8 | 1,251.4 | 5.29× faster |
| hstack | 3 elements | 896.4 | 169.5 | 5.29× faster |
| diagflat | 32 elements | 2,591.0 | 489.0 | 5.30× faster |
| determinant | 32 × 32 | 6,651.0 | 1,252.0 | 5.31× faster |
| inner | 3 elements | 485.5 | 91.0 | 5.34× faster |
| amin | 1,024 elements | 1,038.3 | 194.4 | 5.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,850.0 | 530.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 190.0 | 5.47× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 350.0 | 5.49× faster |
| Arguments: unique options | 512 elements | 17,475.0 | 3,180.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,600.0 | 290.0 | 5.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,920.0 | 710.0 | 5.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,880.0 | 340.0 | 5.53× faster |
| Array method: mean | 3 elements | 1,410.0 | 254.5 | 5.54× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| squared length | 3 elements | 389.5 | 70.0 | 5.56× faster |
| 2D vector squared length | pre-existing rows | 382.9 | 68.8 | 5.57× faster |
| 3D vector squared length | pre-existing rows | 391.4 | 69.7 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 190.0 | 5.63× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,315.0 | 3,050.0 | 5.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 200.0 | 5.70× faster |
| ravel multi index | 1,024 elements | 3,882.5 | 678.0 | 5.73× faster |
| Output reuse: prod | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| ones | 3 elements | 542.5 | 94.3 | 5.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,965.0 | 860.0 | 5.77× faster |
| Output reuse: amax | 8 × 3, float64 | 1,450.0 | 250.0 | 5.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,725.0 | 1,330.0 | 5.81× faster |
| argmin | 1,024 elements | 1,077.0 | 184.5 | 5.84× faster |
| isclose | 1,024 elements | 10,307.5 | 1,764.5 | 5.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 190.0 | 5.84× faster |
| Array protocol: contains | 1,024 int64 elements | 1,199.0 | 205.1 | 5.85× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 2,000.0 | 5.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,410.0 | 240.0 | 5.88× faster |
| around | 3 elements | 718.0 | 122.0 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,900.0 | 5.95× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,035.0 | 510.0 | 5.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 510.0 | 5.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,975.0 | 1,840.0 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 1,900.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 450.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,950.0 | 1,490.0 | 6.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,825.0 | 1,795.0 | 6.03× faster |
| Output reuse: amin | 8 × 3, float64 | 1,450.0 | 240.0 | 6.04× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 150.0 | 6.07× faster |
| zeros like | 1,024 elements | 912.3 | 150.0 | 6.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,360.0 | 2,505.0 | 6.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,760.0 | 450.0 | 6.13× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,445.0 | 880.0 | 6.19× faster |
| unique: return index | 8 elements | 2,790.0 | 450.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 290.0 | 6.21× faster |
| random.uniform | 3 elements | 1,171.0 | 186.5 | 6.28× faster |
| ones like | 3 elements | 763.0 | 121.5 | 6.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| argmax | 3 elements | 779.0 | 121.5 | 6.41× faster |
| argsort | 3 elements, non-monotonic | 910.5 | 142.0 | 6.41× faster |
| sum | 1,024 elements | 1,120.1 | 174.1 | 6.43× faster |
| argmin | 3 elements | 776.0 | 120.5 | 6.44× faster |
| linspace: dtype=int64 | 8 samples | 3,290.0 | 510.0 | 6.45× faster |
| searchsorted | 3 elements | 639.5 | 99.0 | 6.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,050.0 | 6.48× faster |
| diagflat | 3 elements | 2,329.0 | 359.5 | 6.48× faster |
| linspace | 1,024 elements | 3,143.7 | 483.2 | 6.51× faster |
| outer | 3 elements | 1,179.0 | 181.0 | 6.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 435.0 | 6.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| tile | 1,024 elements | 2,199.0 | 329.5 | 6.67× faster |
| round | 3 elements | 701.4 | 104.6 | 6.71× faster |
| allclose | 1,024 elements | 11,385.0 | 1,692.5 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,690.0 | 1,130.0 | 6.81× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 450.0 | 6.84× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 360.0 | 6.86× faster |
| ptp | 3 elements | 1,359.0 | 198.0 | 6.86× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,700.0 | 7.00× faster |
| Arguments: interp period | 8 elements | 6,040.0 | 860.0 | 7.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,500.0 | 4,050.0 | 7.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,825.0 | 4,070.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 260.0 | 7.12× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.0 | 180.0 | 7.22× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,300.0 | 1,700.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,170.0 | 160.0 | 7.31× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,390.0 | 190.0 | 7.32× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 450.0 | 7.33× faster |
| any | 3 elements | 1,215.0 | 165.5 | 7.34× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 380.0 | 7.37× faster |
| cumsum | 3 elements | 1,024.0 | 138.5 | 7.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,000.0 | 7.40× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 30,325.0 | 4,070.0 | 7.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 250.0 | 7.48× faster |
| nansum | 1,024 elements, finite/NaN | 4,376.5 | 577.5 | 7.58× faster |
| mean | 1,024 elements | 1,844.5 | 234.5 | 7.87× faster |
| zeros like | 3 elements | 753.6 | 95.5 | 7.89× faster |
| prod | 3 elements | 974.0 | 123.0 | 7.92× faster |
| indices | 2 × 2 | 1,670.0 | 210.0 | 7.95× faster |
| cumprod | 3 elements | 953.5 | 119.4 | 7.99× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,080.0 | 1,740.0 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 595.6 | 73.3 | 8.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,055.0 | 620.0 | 8.15× faster |
| 3D vector squared distance | pre-existing rows | 599.6 | 73.1 | 8.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 850.0 | 8.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 850.0 | 8.24× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,895.0 | 230.0 | 8.24× faster |
| any | 1,024 elements | 1,360.5 | 165.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| squared distance | 3 elements | 606.9 | 73.5 | 8.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| interp.periodic | 3 elements | 5,586.5 | 666.0 | 8.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,865.0 | 3,430.0 | 8.42× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,940.0 | 3,410.0 | 8.49× faster |
| amax | 3 elements | 974.1 | 114.7 | 8.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,730.0 | 3,490.0 | 8.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| sum | 3 elements | 944.9 | 109.2 | 8.65× faster |
| interp.unordered | 1,024 elements | 47,472.0 | 5,483.0 | 8.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,665.0 | 3,650.0 | 8.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 16,180.0 | 1,850.0 | 8.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,015.0 | 230.0 | 8.76× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 31,940.0 | 3,620.1 | 8.82× faster |
| amin | 3 elements | 954.2 | 106.9 | 8.93× faster |
| var | 1,024 elements | 5,631.5 | 626.5 | 8.99× faster |
| clip | 3 elements | 1,306.6 | 144.3 | 9.05× faster |
| std | 1,024 elements | 6,310.0 | 696.0 | 9.07× faster |
| isposinf | 3 elements | 1,020.5 | 112.5 | 9.07× faster |
| roll | 1,024 elements | 4,610.0 | 506.5 | 9.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| cross | 1,024 × 3 | 16,416.0 | 1,788.2 | 9.18× faster |
| 2D vector length (norm) | pre-existing rows | 740.3 | 79.6 | 9.30× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| linalg.norm | 3 elements | 784.5 | 83.9 | 9.35× faster |
| 3D vector length (norm) | pre-existing rows | 745.0 | 79.6 | 9.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| isneginf | 3 elements | 1,034.5 | 110.5 | 9.36× faster |
| fabs | 1,024 elements | 2,259.5 | 239.5 | 9.43× faster |
| Output reuse: any | 512 × 3, float64 | 5,200.0 | 550.0 | 9.45× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,930.0 | 200.0 | 9.65× faster |
| sin | 1,024 elements | 3,944.5 | 407.3 | 9.68× faster |
| 2D vector distance | pre-existing rows | 1,022.0 | 104.9 | 9.74× faster |
| distance | 3 elements | 1,015.2 | 104.2 | 9.74× faster |
| 3D vector distance | pre-existing rows | 1,025.0 | 104.2 | 9.84× faster |
| all | 3 elements | 1,123.9 | 113.6 | 9.89× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,690.0 | 170.0 | 9.94× faster |
| Output reuse: mean | 8 × 3, float64 | 2,495.0 | 250.0 | 9.98× faster |
| tan | 1,024 elements | 4,356.4 | 434.1 | 10.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 600.0 | 10.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,250.0 | 700.0 | 10.36× faster |
| Output reuse: all | 512 × 3, float64 | 5,290.0 | 510.0 | 10.37× faster |
| nansum | 3 elements, finite/NaN | 2,296.5 | 220.5 | 10.41× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 190.0 | 10.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,865.0 | 845.0 | 10.49× faster |
| mean | 3 elements | 1,659.0 | 156.5 | 10.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,450.0 | 600.0 | 10.75× faster |
| determinant | 3 × 3 | 1,533.9 | 142.3 | 10.78× faster |
| cos | 1,024 elements | 4,457.8 | 409.5 | 10.89× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,235.0 | 290.0 | 11.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,343.5 | 1,885.5 | 11.32× faster |
| linalg.det | 3 × 3 | 1,564.6 | 137.9 | 11.35× faster |
| Output reuse: var | 8 × 3, float64 | 5,500.0 | 480.0 | 11.46× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,810.0 | 500.0 | 11.62× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,078.5 | 1,636.0 | 11.66× faster |
| random.randint | 3 elements | 2,728.0 | 229.0 | 11.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,890.0 | 240.0 | 12.04× faster |
| linspace | 3 elements | 2,455.1 | 199.6 | 12.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 7,400.0 | 600.0 | 12.33× faster |
| normalize | 3 elements | 1,205.8 | 96.6 | 12.48× faster |
| unique: return counts | 8 elements | 5,140.0 | 410.0 | 12.54× faster |
| 3D vector normalization | pre-existing rows | 1,166.1 | 91.8 | 12.70× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,225.0 | 2,175.0 | 12.98× faster |
| linspace: array endpoints, axis=1 | 512 samples | 14,165.0 | 1,080.0 | 13.12× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,975.0 | 2,190.0 | 13.23× faster |
| 2D vector normalization | pre-existing rows | 1,215.9 | 91.4 | 13.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,565.0 | 2,215.0 | 13.35× faster |
| Arguments: unique equal nan | 8 elements | 5,240.0 | 390.0 | 13.44× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,905.0 | 2,150.0 | 13.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,440.0 | 2,110.0 | 13.48× faster |
| tile | 3 elements | 1,961.0 | 145.0 | 13.52× faster |
| argwhere | 3 elements | 1,654.7 | 121.6 | 13.61× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,275.0 | 2,290.0 | 13.66× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,730.0 | 2,080.0 | 13.81× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,745.0 | 630.0 | 13.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,695.0 | 410.0 | 13.89× faster |
| roll | 3 elements | 4,401.0 | 314.5 | 13.99× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,055.0 | 575.0 | 14.01× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,915.0 | 560.0 | 14.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,135.0 | 2,130.0 | 14.62× faster |
| Arguments: unique options | 8 elements | 9,310.0 | 635.0 | 14.66× faster |
| Arguments: var correction | 8 × 3, float64 | 5,690.0 | 380.0 | 14.97× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,990.0 | 400.0 | 14.98× faster |
| Array protocol: contains | 3 int64 elements | 1,020.0 | 65.4 | 15.60× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,620.0 | 350.0 | 16.06× faster |
| Arguments: std correction | 8 × 3, float64 | 5,970.0 | 370.0 | 16.14× faster |
| nanmin | 3 elements, finite/NaN | 1,802.5 | 111.0 | 16.24× faster |
| nanmax | 3 elements, finite/NaN | 1,839.5 | 113.0 | 16.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,965.0 | 365.0 | 16.34× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,400.0 | 1,600.0 | 16.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,530.0 | 1,600.0 | 16.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,080.0 | 1,560.0 | 17.36× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,230.0 | 1,565.0 | 17.40× faster |
| unique | 1,024 elements | 8,667.5 | 473.6 | 18.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,110.0 | 860.0 | 19.90× faster |
| unique | 3 elements | 5,300.0 | 235.0 | 22.55× faster |
| unique: axis=0, return index | 8 × 2 | 16,030.0 | 550.0 | 29.15× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,645.0 | 680.0 | 30.36× faster |
| unique: axis=0, return counts | 512 × 2 | 134,455.0 | 4,280.0 | 31.41× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,100.0 | 700.0 | 31.57× faster |
| isclose | 3 elements | 8,631.5 | 271.5 | 31.79× faster |
| std | 3 elements | 5,423.5 | 165.0 | 32.87× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,885.0 | 4,500.0 | 33.09× faster |
| unique: axis=0, return index | 512 × 2 | 140,525.0 | 4,090.0 | 34.36× faster |
| unique: axis=0, return counts | 8 × 2 | 18,290.0 | 530.0 | 34.51× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 208,175.0 | 5,490.0 | 37.92× faster |
| var | 3 elements | 5,057.0 | 114.0 | 44.36× faster |
| allclose | 3 elements | 9,515.5 | 151.0 | 63.02× faster |
| 3D vector cross product | pre-existing rows | 11,080.0 | 100.4 | 110.36× faster |
| Array protocol: repr | 3 int64 elements | 13,546.0 | 112.6 | 120.30× faster |
| cross | 3 elements | 11,841.0 | 95.7 | 123.73× faster |
| coplanar | 4 points | 14,169.5 | 51.0 | 277.83× faster |
| coplanar | 1,024 points | 706,141.4 | 980.5 | 720.19× faster |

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
