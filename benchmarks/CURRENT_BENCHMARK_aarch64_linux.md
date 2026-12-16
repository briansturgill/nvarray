# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:08 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.68× faster** · Average nvarray vs NumPy: **4.18× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 88,375.0 | 90,608.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.7 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 128.0 | 124.3 | 1.03× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 212.9 | 204.1 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,472.0 | 15,599.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,308.0 | 69,534.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.0 | 87.8 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.0 | 199.5 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,697.5 | 51,479.0 | 1.12× faster |
| integer add | 1,024 elements, int64 | 466.1 | 408.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,223.2 | 1,065.6 | 1.15× faster |
| Array method: reshape | 1,024 elements | 171.4 | 149.3 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 156.0 | 135.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,413.9 | 1,218.1 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,147.5 | 65,504.5 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 268.8 | 229.1 | 1.17× faster |
| Array method: transpose | 1,024 elements | 191.5 | 162.5 | 1.18× faster |
| Array method: transpose | 3 elements | 193.0 | 163.5 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,125.0 | 10,830.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,085.0 | 10,160.0 | 1.29× faster |
| zeros | 1,024 elements | 217.7 | 168.3 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.0 | 10,830.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| Array method: ravel | 3 elements | 113.7 | 86.3 | 1.32× faster |
| Array method: ravel | 1,024 elements | 114.1 | 86.3 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 168.1 | 123.4 | 1.36× faster |
| empty | 1,024 elements | 148.7 | 109.1 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 1,700.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 6,600.0 | 1.42× faster |
| nvarray | 1,024 elements | 212.0 | 149.6 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,500.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| sqrt | 1,024 elements | 588.7 | 410.7 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| isinf | 1,024 elements | 364.0 | 252.5 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 6,600.0 | 1.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,410.0 | 5,120.0 | 1.45× faster |
| random.seed | seed value | 1,419.5 | 977.5 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,915.0 | 1.45× faster |
| isnan | 1,024 elements | 365.0 | 251.0 | 1.45× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 260.0 | 1.46× faster |
| var | 1,024 elements | 5,573.0 | 3,804.5 | 1.46× faster |
| var | 3 elements | 4,866.5 | 3,275.0 | 1.49× faster |
| add | 1,024 elements | 436.3 | 293.2 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| bincount | 3 elements | 243.5 | 163.5 | 1.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| nvarray | 3 elements | 136.1 | 90.6 | 1.50× faster |
| empty | 3 elements | 125.1 | 83.2 | 1.50× faster |
| arcsin | 1,024 elements | 4,094.0 | 2,711.0 | 1.51× faster |
| multiply | 1,024 elements | 434.0 | 286.8 | 1.51× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 295.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,835.3 | 1,845.8 | 1.54× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 550.0 | 1.55× faster |
| fmax | 1,024 elements | 441.5 | 285.5 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,130.0 | 3,950.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 403.4 | 259.8 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| zeros | 3 elements | 139.5 | 89.6 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 3,985.0 | 1.56× faster |
| iterable | 3 elements | 111.0 | 71.0 | 1.56× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| integer subtract | 1,024 elements, int64 | 463.4 | 294.8 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,150.0 | 1.58× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| arctan | 1,024 elements | 3,443.5 | 2,172.0 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 401.7 | 252.8 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 396.3 | 249.2 | 1.59× faster |
| indices | 32 × 32 | 2,339.0 | 1,469.5 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 397.4 | 249.5 | 1.59× faster |
| random.rand | 1,024 elements | 3,865.0 | 2,422.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| iterable | 1,024 elements | 111.0 | 69.0 | 1.61× faster |
| Array method: all | 1,024 elements | 786.5 | 488.5 | 1.61× faster |
| fmin | 1,024 elements | 451.0 | 280.0 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,170.0 | 3,830.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| greater | 1,024 elements | 405.8 | 251.2 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 431.9 | 266.8 | 1.62× faster |
| Array method: copy | 1,024 elements | 314.3 | 194.1 | 1.62× faster |
| take | 1,024 elements | 1,321.0 | 815.5 | 1.62× faster |
| floor divide | 1,024 elements | 4,849.1 | 2,988.0 | 1.62× faster |
| less | 1,024 elements | 406.1 | 250.0 | 1.62× faster |
| greater equal | 1,024 elements | 403.8 | 248.5 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| equal | 1,024 elements | 401.6 | 247.1 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,100.0 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 215.0 | 1.63× faster |
| random.uniform | 1,024 elements | 4,843.0 | 2,966.5 | 1.63× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 409.4 | 249.3 | 1.64× faster |
| less equal | 1,024 elements | 409.5 | 249.0 | 1.64× faster |
| bitwise and | 1,024 elements | 473.1 | 287.6 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| array | 3 elements | 216.9 | 131.6 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| radians | 3 elements | 213.4 | 128.8 | 1.66× faster |
| fabs | 3 elements | 231.5 | 139.5 | 1.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 439.9 | 264.8 | 1.66× faster |
| isfinite | 1,024 elements | 352.5 | 212.0 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,453.5 | 1,475.3 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 440.5 | 264.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 325.8 | 195.0 | 1.67× faster |
| deg2rad | 3 elements | 215.6 | 129.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,550.0 | 1.68× faster |
| fmax | 3 elements | 268.5 | 160.0 | 1.68× faster |
| trunc | 3 elements | 240.0 | 143.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| signbit | 1,024 elements | 330.0 | 196.5 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 483.4 | 286.6 | 1.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 491.1 | 290.9 | 1.69× faster |
| arcsinh | 1,024 elements | 6,847.5 | 4,051.5 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,955.0 | 4,110.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 427.6 | 252.3 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 460.0 | 1.70× faster |
| trunc | 1,024 elements | 378.5 | 223.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 375.0 | 220.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 638.3 | 373.7 | 1.71× faster |
| fmin.different | 1,024 elements | 421.5 | 246.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Array method: copy | 3 elements | 172.4 | 100.3 | 1.72× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 570.0 | 1.72× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,275.0 | 4,215.0 | 1.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 550.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,950.0 | 1.73× faster |
| logical and | 1,024 elements | 759.3 | 438.7 | 1.73× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 440.3 | 253.1 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 662.3 | 379.9 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,060.0 | 1,180.0 | 1.75× faster |
| Array method: flatten | 3 elements | 176.4 | 101.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 437.4 | 249.3 | 1.75× faster |
| fromiter | 3 elements | 433.5 | 247.0 | 1.76× faster |
| bitwise xor | 1,024 elements | 496.4 | 282.2 | 1.76× faster |
| operator.xor | 1,024 elements | 499.5 | 283.9 | 1.76× faster |
| remainder | 3 elements | 257.3 | 146.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,900.0 | 1.76× faster |
| mod | 3 elements | 258.0 | 146.3 | 1.76× faster |
| concatenate | 1,024 elements | 692.0 | 392.0 | 1.77× faster |
| bitwise or | 1,024 elements | 497.4 | 281.7 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 730.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,950.0 | 1.77× faster |
| rint | 1,024 elements | 376.5 | 212.5 | 1.77× faster |
| not equal | 1,024 elements | 440.7 | 248.7 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 2,900.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 450.0 | 1.78× faster |
| fmin | 3 elements | 276.5 | 155.5 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 775.0 | 435.0 | 1.78× faster |
| ndim | 3 elements | 160.5 | 90.0 | 1.78× faster |
| ndim | 1,024 elements | 160.5 | 90.0 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 503.5 | 281.7 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| concatenate | 3 elements | 376.5 | 210.5 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| degrees | 3 elements | 219.3 | 122.2 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,220.0 | 1.80× faster |
| true divide | 1,024 elements | 462.1 | 255.8 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| arcsinh | 3 elements | 254.0 | 140.0 | 1.81× faster |
| divide | 1,024 elements | 457.2 | 251.9 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 550.0 | 1.82× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| sinh | 3 elements | 251.0 | 138.0 | 1.82× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 530.0 | 1.82× faster |
| integer negative | 1,024 elements, int64 | 356.0 | 195.1 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 423.1 | 231.5 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 585.0 | 320.0 | 1.83× faster |
| logical or | 1,024 elements | 752.3 | 410.9 | 1.83× faster |
| copy | 1,024 elements | 444.0 | 242.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,510.0 | 1.84× faster |
| log10 | 3 elements | 242.5 | 132.0 | 1.84× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 310.0 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| true divide | 3 elements | 238.6 | 129.6 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,281.3 | 2,320.7 | 1.84× faster |
| arcsin | 3 elements | 239.0 | 129.5 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 1,201.6 | 650.0 | 1.85× faster |
| divide | 3 elements | 238.7 | 129.1 | 1.85× faster |
| exp | 1,024 elements | 3,210.0 | 1,734.5 | 1.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 135.0 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 815.0 | 440.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| integer add | 3 elements, int64 | 244.7 | 131.6 | 1.86× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,000.0 | 1.86× faster |
| Output reuse: vecdot | 8 × 3, float64 | 540.0 | 290.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,165.0 | 3,845.0 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| expm1 | 3 elements | 241.0 | 129.0 | 1.87× faster |
| rad2deg | 3 elements | 217.1 | 116.2 | 1.87× faster |
| log1p | 3 elements | 242.0 | 129.5 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.7 | 118.1 | 1.87× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 700.0 | 1.87× faster |
| empty like | 3 elements | 212.5 | 113.5 | 1.87× faster |
| subtract | 1,024 elements | 429.9 | 229.5 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| rint | 3 elements | 234.5 | 125.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 434.9 | 231.8 | 1.88× faster |
| arctan2 | 3 elements | 258.1 | 137.4 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| logical not | 1,024 elements | 672.6 | 354.5 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| integer operator.not equal | 1,024 elements, int64 | 488.9 | 256.8 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 940.0 | 1.90× faster |
| integer multiply | 3 elements, int64 | 251.6 | 131.9 | 1.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 650.0 | 1.92× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 381.0 | 198.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 2,000.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,224.0 | 635.7 | 1.93× faster |
| signbit | 3 elements | 234.0 | 121.5 | 1.93× faster |
| arctan | 3 elements | 241.5 | 125.0 | 1.93× faster |
| integer subtract | 3 elements, int64 | 243.6 | 126.0 | 1.93× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| square | 1,024 elements | 391.0 | 202.0 | 1.94× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 95.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| exp | 3 elements | 238.0 | 122.5 | 1.94× faster |
| log2 | 3 elements | 239.0 | 123.0 | 1.94× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 875.0 | 450.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 120.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| expm1 | 1,024 elements | 3,837.5 | 1,969.5 | 1.95× faster |
| Array method: astype | 3 elements | 219.1 | 112.4 | 1.95× faster |
| floor divide | 3 elements | 252.1 | 129.3 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,229.7 | 630.6 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 210.0 | 1.95× faster |
| isinf | 3 elements | 243.5 | 124.5 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,200.0 | 1.96× faster |
| log | 3 elements | 241.5 | 123.0 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| frombuffer.writable | 3 elements | 190.0 | 96.5 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,700.0 | 1.97× faster |
| empty like | 1,024 elements | 230.5 | 116.5 | 1.98× faster |
| fmin.different | 3 elements | 241.5 | 122.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 575.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,100.0 | 6,100.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,690.0 | 1.99× faster |
| maximum | 1,024 elements | 432.8 | 217.4 | 1.99× faster |
| operator.divmod | 3 elements | 575.5 | 288.9 | 1.99× faster |
| log1p | 1,024 elements | 4,983.5 | 2,500.0 | 1.99× faster |
| isnan | 3 elements | 244.5 | 122.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 610.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| Array method: max | 1,024 elements | 450.5 | 225.1 | 2.00× faster |
| Array method: min | 1,024 elements | 452.3 | 225.9 | 2.00× faster |
| isfinite | 3 elements | 244.0 | 121.5 | 2.01× faster |
| column stack | 1,024 elements | 1,690.0 | 841.5 | 2.01× faster |
| negative | 1,024 elements | 393.8 | 195.8 | 2.01× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,735.0 | 860.0 | 2.02× faster |
| copy | 3 elements | 305.0 | 151.0 | 2.02× faster |
| Arguments: transpose axes | 8 × 3, float64 | 425.0 | 210.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 875.0 | 430.0 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,300.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| minimum | 1,024 elements | 442.6 | 216.9 | 2.04× faster |
| integer divmod | 3 elements, int64 | 592.0 | 290.0 | 2.04× faster |
| abs | 1,024 elements | 377.6 | 184.9 | 2.04× faster |
| logical xor | 3 elements | 245.8 | 119.9 | 2.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 512.6 | 249.6 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,300.0 | 2.06× faster |
| hypot | 3 elements | 246.3 | 119.6 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| integer pow | 3 elements, int64 | 242.3 | 116.9 | 2.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| integer maximum | 3 elements, int64 | 241.2 | 116.1 | 2.08× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.0 | 190.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,105.0 | 2.08× faster |
| integer power | 3 elements, int64 | 243.6 | 117.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,800.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 4,850.0 | 2.09× faster |
| Array method: astype | 1,024 elements | 450.1 | 215.7 | 2.09× faster |
| sign | 1,024 elements | 700.9 | 335.5 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,790.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 390.5 | 186.7 | 2.09× faster |
| size | 3 elements | 199.0 | 95.0 | 2.09× faster |
| right shift | 3 elements | 244.3 | 116.6 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| left shift | 3 elements | 243.8 | 116.2 | 2.10× faster |
| ceil | 1,024 elements | 395.3 | 188.4 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 4,034.2 | 1,922.3 | 2.10× faster |
| isscalar | 3 elements | 531.0 | 253.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| cos | 3 elements | 234.0 | 111.3 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 260.1 | 123.6 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 263.1 | 124.9 | 2.11× faster |
| bitwise xor | 3 elements | 240.4 | 114.1 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| isscalar | 1,024 elements | 531.5 | 251.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 420.0 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,485.0 | 700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| square | 3 elements | 239.5 | 112.5 | 2.13× faster |
| interp.periodic | 1,024 elements | 24,633.5 | 11,569.5 | 2.13× faster |
| sin | 3 elements | 219.5 | 103.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 241.7 | 113.4 | 2.13× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 220.0 | 2.14× faster |
| bitwise or | 3 elements | 242.1 | 113.3 | 2.14× faster |
| logical or | 3 elements | 269.7 | 126.2 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| integer operator.add | 3 elements, int64 | 281.9 | 131.6 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,550.0 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| right shift | 1,024 elements | 540.3 | 250.7 | 2.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,250.0 | 2.16× faster |
| size | 1,024 elements | 204.5 | 94.5 | 2.16× faster |
| bitwise and | 3 elements | 244.7 | 113.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 5,300.0 | 2.17× faster |
| logical not | 3 elements | 217.9 | 100.3 | 2.17× faster |
| absolute | 1,024 elements | 410.9 | 188.8 | 2.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 480.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,300.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| left shift | 1,024 elements | 509.6 | 232.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| arccos | 3 elements | 222.4 | 101.4 | 2.19× faster |
| tan | 3 elements | 220.1 | 100.2 | 2.20× faster |
| integer minimum | 3 elements, int64 | 241.8 | 110.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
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
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer operator.multiply | 3 elements, int64 | 265.6 | 120.4 | 2.21× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| integer operator.subtract | 3 elements, int64 | 264.9 | 119.2 | 2.22× faster |
| less | 3 elements | 249.8 | 112.1 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 5,200.0 | 2.23× faster |
| bitwise not | 3 elements | 214.8 | 96.2 | 2.23× faster |
| bitwise invert | 3 elements | 214.5 | 96.0 | 2.23× faster |
| invert | 3 elements | 214.5 | 96.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 243.1 | 108.8 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 5,950.0 | 2.24× faster |
| floor | 1,024 elements | 390.7 | 174.5 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| minimum | 3 elements | 244.1 | 108.9 | 2.24× faster |
| integer remainder | 3 elements, int64 | 244.5 | 108.9 | 2.25× faster |
| integer less | 3 elements, int64 | 245.8 | 109.3 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer less equal | 3 elements, int64 | 242.4 | 107.6 | 2.25× faster |
| atleast 2d | 1,024 elements | 374.0 | 166.0 | 2.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 470.0 | 2.26× faster |
| integer positive | 3 elements, int64 | 215.4 | 95.5 | 2.26× faster |
| integer greater | 3 elements, int64 | 242.2 | 107.3 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,650.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,150.0 | 2.26× faster |
| vstack | 1,024 elements | 1,597.5 | 705.5 | 2.26× faster |
| greater equal | 3 elements | 249.0 | 109.9 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.0 | 2.27× faster |
| positive | 3 elements | 217.4 | 95.8 | 2.27× faster |
| equal | 3 elements | 247.2 | 108.9 | 2.27× faster |
| maximum | 3 elements | 246.9 | 108.7 | 2.27× faster |
| copysign | 1,024 elements | 740.5 | 326.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| greater | 3 elements | 248.7 | 109.2 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 900.0 | 2.28× faster |
| integer negative | 3 elements, int64 | 217.4 | 95.2 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 4,400.0 | 2.28× faster |
| operator.left shift | 3 elements | 269.7 | 118.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 246.1 | 107.6 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| integer not equal | 3 elements, int64 | 246.6 | 107.7 | 2.29× faster |
| operator.right shift | 1,024 elements | 571.2 | 249.1 | 2.29× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 680.0 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| logical and | 3 elements | 255.0 | 110.8 | 2.30× faster |
| not equal | 3 elements | 248.8 | 108.0 | 2.30× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,330.0 | 1,010.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,390.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 206.0 | 89.0 | 2.31× faster |
| operator.right shift | 3 elements | 270.6 | 116.9 | 2.31× faster |
| less equal | 3 elements | 250.1 | 108.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| operator.xor | 3 elements | 267.1 | 115.3 | 2.32× faster |
| operator.left shift | 1,024 elements | 534.9 | 230.8 | 2.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| sqrt | 3 elements | 212.1 | 91.4 | 2.32× faster |
| atleast 1d | 3 elements | 205.5 | 88.5 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,040.0 | 4,740.0 | 2.33× faster |
| integer equal | 3 elements, int64 | 254.9 | 109.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| reshape | 1,024 elements | 503.0 | 215.5 | 2.33× faster |
| operator.floordiv | 3 elements | 281.6 | 120.6 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 268.0 | 114.7 | 2.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 430.0 | 2.35× faster |
| copysign | 3 elements | 269.0 | 114.5 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 4,150.0 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 270.2 | 115.0 | 2.35× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 540.0 | 2.35× faster |
| integer abs | 3 elements, int64 | 216.5 | 92.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 217.0 | 92.1 | 2.36× faster |
| column stack | 3 elements | 1,162.5 | 493.0 | 2.36× faster |
| atleast 2d | 3 elements | 389.5 | 165.0 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 446.3 | 188.9 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.4 | 113.6 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| sign | 3 elements | 230.9 | 97.5 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.0 | 2.38× faster |
| diag | 32 elements | 947.5 | 397.5 | 2.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.0 | 112.9 | 2.39× faster |
| negative | 3 elements | 218.7 | 91.2 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 443.1 | 184.6 | 2.40× faster |
| random.randint | 1,024 elements | 8,910.0 | 3,709.5 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 468.8 | 195.1 | 2.40× faster |
| arccos | 1,024 elements | 4,350.3 | 1,807.6 | 2.41× faster |
| result type | 1,024 elements | 165.5 | 68.6 | 2.41× faster |
| round.decimals | 3 elements | 1,567.5 | 649.5 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 240.0 | 2.42× faster |
| hypot | 1,024 elements | 4,228.5 | 1,747.9 | 2.42× faster |
| arange | 3 elements | 273.7 | 113.1 | 2.42× faster |
| Array method: prod | 3 elements | 426.0 | 176.0 | 2.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,100.0 | 1,280.0 | 2.42× faster |
| power | 1,024 elements | 6,830.9 | 2,819.9 | 2.42× faster |
| result type | 3 elements | 166.2 | 68.6 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 277.5 | 114.5 | 2.42× faster |
| array equiv | 1,024 elements | 1,247.0 | 514.5 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| operator.divmod | 1,024 elements | 1,916.4 | 788.8 | 2.43× faster |
| invert | 1,024 elements | 448.3 | 184.5 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 262.9 | 108.0 | 2.43× faster |
| pow | 1,024 elements | 6,821.4 | 2,801.9 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 267.0 | 109.6 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| around.decimals | 1,024 elements | 2,133.5 | 875.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| unravel index | 3 elements | 524.5 | 214.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 282.0 | 115.1 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 476.1 | 194.0 | 2.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,675.0 | 1,090.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| integer operator.greater | 3 elements, int64 | 265.9 | 108.3 | 2.46× faster |
| searchsorted | 1,024 elements | 9,143.5 | 3,723.5 | 2.46× faster |
| around.decimals | 3 elements | 1,562.5 | 635.5 | 2.46× faster |
| shape | 1,024 elements | 182.0 | 74.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| frombuffer | 3 elements | 218.5 | 88.5 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 227.8 | 92.2 | 2.47× faster |
| integer operator.greater equal | 3 elements, int64 | 278.4 | 112.6 | 2.47× faster |
| full | 1,024 elements | 701.5 | 283.5 | 2.47× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,700.0 | 2.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.9 | 476.4 | 2.49× faster |
| floor | 3 elements | 217.4 | 87.4 | 2.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 700.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 3,900.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| ceil | 3 elements | 232.6 | 93.0 | 2.50× faster |
| nonzero | 3 elements | 421.5 | 168.5 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 225.3 | 89.8 | 2.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,100.0 | 2.51× faster |
| round.decimals | 1,024 elements | 2,192.5 | 870.0 | 2.52× faster |
| vstack | 3 elements | 1,249.0 | 495.5 | 2.52× faster |
| bitwise not | 1,024 elements | 484.2 | 192.0 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 234.8 | 93.1 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,090.0 | 2.53× faster |
| power | 3 elements | 257.9 | 102.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,300.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,300.0 | 2.53× faster |
| bitwise invert | 1,024 elements | 454.8 | 179.3 | 2.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| frombuffer | 1,024 elements | 219.5 | 86.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.absolute | 3 elements, int64 | 239.2 | 94.2 | 2.54× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,530.0 | 1,390.0 | 2.54× faster |
| pow | 3 elements | 257.7 | 101.4 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| unravel index | 1,024 elements | 1,815.0 | 713.0 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 2,020.3 | 792.5 | 2.55× faster |
| absolute | 3 elements | 227.8 | 89.2 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| abs | 3 elements | 227.7 | 89.1 | 2.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| Array method: max | 3 elements | 363.6 | 142.0 | 2.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 471.5 | 184.1 | 2.56× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 620.0 | 2.56× faster |
| add | 3 elements | 242.7 | 94.5 | 2.57× faster |
| divmod | 1,024 elements | 5,480.9 | 2,132.9 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 236.2 | 91.8 | 2.57× faster |
| array equal | 1,024 elements | 1,067.0 | 414.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,100.0 | 2.59× faster |
| diag | 3 elements | 760.5 | 294.0 | 2.59× faster |
| eye | 32 × 32 | 997.5 | 385.5 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 237.6 | 91.8 | 2.59× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| log2 | 1,024 elements | 3,594.0 | 1,388.5 | 2.59× faster |
| bool | scalar 1,024 | 186.5 | 72.0 | 2.59× faster |
| shape | 3 elements | 181.5 | 70.0 | 2.59× faster |
| integer operator.invert | 1,024 elements, int64 | 460.4 | 177.4 | 2.60× faster |
| 3D vector unary plus | pre-existing rows | 238.4 | 91.8 | 2.60× faster |
| Array method: min | 3 elements | 369.6 | 142.3 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 4,100.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| bool | scalar 3 | 186.0 | 71.5 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,300.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,600.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,600.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| Output reuse: add | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| log | 1,024 elements | 3,642.0 | 1,390.5 | 2.62× faster |
| operator.floordiv | 1,024 elements | 1,277.9 | 487.6 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 247.0 | 94.2 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,150.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,580.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| sinh | 1,024 elements | 6,424.5 | 2,418.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 890.0 | 2.67× faster |
| Arguments: unique equal nan | 512 elements | 7,365.0 | 2,750.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,800.0 | 2.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 350.0 | 2.69× faster |
| array equiv | 3 elements | 1,015.5 | 378.0 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| diagonal | 1 × 3 | 503.5 | 187.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,050.0 | 6,330.0 | 2.69× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| reshape | 3 elements | 529.0 | 196.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 108.0 | 2.70× faster |
| 3D vector negation | pre-existing rows | 235.7 | 87.3 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| diagonal | 32 × 32 | 508.5 | 187.5 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.0 | 730.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,950.0 | 4,400.0 | 2.72× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,115.0 | 410.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,300.0 | 2.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 700.0 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 450.0 | 2.73× faster |
| subtract | 3 elements | 242.8 | 88.7 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,205.0 | 440.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,550.0 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 4,300.0 | 2.74× faster |
| cos | 1,024 elements | 4,455.2 | 1,623.5 | 2.74× faster |
| transpose | 1 × 3 | 313.0 | 114.0 | 2.75× faster |
| transpose | 16 × 64 | 314.5 | 114.5 | 2.75× faster |
| full like | 1,024 elements | 847.5 | 308.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,130.0 | 2.75× faster |
| ones | 1,024 elements | 800.1 | 290.6 | 2.75× faster |
| eye | 2 × 2 | 756.0 | 274.0 | 2.76× faster |
| sin | 1,024 elements | 3,939.8 | 1,425.2 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: any | 3 elements | 720.0 | 259.5 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,735.0 | 1,705.0 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 270.0 | 2.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,420.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 830.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 810.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 995.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| arctan2 | 1,024 elements | 8,832.8 | 3,153.3 | 2.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 785.0 | 280.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| outer | 1,024 elements | 6,405.0 | 2,276.0 | 2.81× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,418.1 | 503.2 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| normalize | 1,024 elements | 1,851.1 | 656.7 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,950.0 | 690.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 250.7 | 88.7 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 840.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 4,600.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 563.0 | 196.5 | 2.87× faster |
| multiply | 3 elements | 255.0 | 88.8 | 2.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,670.0 | 580.0 | 2.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,772.5 | 612.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| count nonzero | 3 elements | 225.0 | 77.5 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,787.5 | 611.0 | 2.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 790.0 | 270.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| all | 1,024 elements | 1,302.1 | 442.9 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,250.0 | 2.96× faster |
| logical xor | 1,024 elements | 852.2 | 287.2 | 2.97× faster |
| flip | 1,024 elements | 349.5 | 117.5 | 2.97× faster |
| squeeze | 1 × 3 | 232.5 | 78.0 | 2.98× faster |
| Array method: sum | 1,024 elements | 511.0 | 170.5 | 3.00× faster |
| 3D vector addition | pre-existing rows | 269.2 | 89.8 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| trace | 32 × 32 | 783.5 | 261.0 | 3.00× faster |
| stack | 1,024 elements | 1,905.7 | 634.7 | 3.00× faster |
| fliplr | 1,024 elements | 273.5 | 91.0 | 3.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 375.4 | 124.3 | 3.02× faster |
| intp | scalar 1,024 | 213.5 | 70.5 | 3.03× faster |
| flip | 3 elements | 356.5 | 117.5 | 3.03× faster |
| int64 | scalar 1,024 | 212.5 | 70.0 | 3.04× faster |
| array equal | 3 elements | 845.5 | 278.0 | 3.04× faster |
| isneginf | 1,024 elements | 1,095.0 | 360.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D vector addition | pre-existing rows | 273.1 | 89.5 | 3.05× faster |
| int64 | scalar 3 | 214.0 | 70.0 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 15,030.0 | 4,885.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 650.0 | 3.08× faster |
| frombuffer.offset | 1,024 elements | 410.0 | 133.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| intp | scalar 3 | 217.5 | 70.5 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| trace | 1 × 3 | 760.0 | 245.5 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,900.0 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 269.6 | 86.3 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| repeat | 1,024 elements | 1,858.0 | 594.5 | 3.13× faster |
| frombuffer.offset | 3 elements | 413.0 | 132.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 450.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| divmod | 3 elements | 549.2 | 174.3 | 3.15× faster |
| arange | 1,024 elements | 658.5 | 208.7 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 4,800.0 | 3.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| fliplr | 3 elements | 286.0 | 90.5 | 3.16× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.0 | 85.1 | 3.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 610.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,700.0 | 3.17× faster |
| positive | 1,024 elements | 609.4 | 192.2 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,650.0 | 2,400.0 | 3.19× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 530.0 | 3.19× faster |
| flatnonzero | 3 elements | 746.5 | 234.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| integer power | 1,024 elements, int64 | 1,493.2 | 467.6 | 3.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,050.0 | 2,205.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| integer pow | 1,024 elements, int64 | 1,496.6 | 467.3 | 3.20× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.5 | 83.8 | 3.20× faster |
| integer operator.power | 1,024 elements, int64 | 1,501.8 | 468.1 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 15,055.0 | 4,690.0 | 3.21× faster |
| count nonzero | 1,024 elements | 513.0 | 159.5 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,135.0 | 4,690.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| Arguments: interp period | 512 elements | 10,070.0 | 3,120.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,350.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 660.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,569.5 | 5,409.6 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,150.0 | 660.0 | 3.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 405.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D vector subtraction | pre-existing rows | 278.3 | 84.7 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| broadcast arrays | 3 elements | 917.5 | 278.0 | 3.30× faster |
| broadcast arrays | 1,024 elements | 908.5 | 275.0 | 3.30× faster |
| Array method: any | 1,024 elements | 863.5 | 261.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,500.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 365.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,670.0 | 502.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,718.6 | 1,404.3 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,250.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 975.0 | 3.38× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 425.0 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 453.4 | 133.8 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| moveaxis | 1 × 3 | 1,992.0 | 587.5 | 3.39× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,000.0 | 4,715.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| moveaxis | 16 × 64 | 1,997.0 | 587.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 570.0 | 3.40× faster |
| identity | 32 × 32 | 1,390.5 | 408.0 | 3.41× faster |
| Output reuse: mean | 512 × 3, float64 | 6,105.0 | 1,790.0 | 3.41× faster |
| argmax | 1,024 elements | 1,061.0 | 311.0 | 3.41× faster |
| random.rand | 3 elements | 447.5 | 131.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| integer mod | 1,024 elements, int64 | 1,627.0 | 475.1 | 3.42× faster |
| Array method: sum | 3 elements | 366.1 | 106.9 | 3.42× faster |
| diff | 1,024 elements | 1,628.5 | 475.0 | 3.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 630.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| integer remainder | 1,024 elements, int64 | 1,622.5 | 466.2 | 3.48× faster |
| diff | 3 elements | 1,371.5 | 393.5 | 3.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 645.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,721.9 | 491.5 | 3.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 600.0 | 3.52× faster |
| meshgrid | two 32-element vectors | 7,847.5 | 2,229.0 | 3.52× faster |
| log10 | 1,024 elements | 5,271.0 | 1,497.0 | 3.52× faster |
| mod | 1,024 elements | 4,950.9 | 1,400.0 | 3.54× faster |
| matmul | 3 elements | 478.0 | 135.0 | 3.54× faster |
| ones like | 1,024 elements | 1,013.5 | 286.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 600.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,700.0 | 3.56× faster |
| ix  | 1,024 elements | 1,666.5 | 467.8 | 3.56× faster |
| ravel multi index | 3 elements | 615.0 | 172.5 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 530.0 | 3.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,080.0 | 580.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 970.0 | 270.0 | 3.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 1,900.0 | 3.61× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 465.0 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 285.0 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 290.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| stack | 3 elements | 1,373.3 | 378.6 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| fromiter | 1,024 elements | 13,422.0 | 3,668.0 | 3.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| ix  | 3 elements | 1,668.1 | 453.9 | 3.68× faster |
| vecdot | 3 elements | 408.5 | 111.0 | 3.68× faster |
| where | 1,024 elements | 1,069.4 | 289.8 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.9 | 137.8 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,865.0 | 770.0 | 3.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 900.0 | 3.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 502.4 | 134.7 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.8 | 136.5 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.4 | 136.6 | 3.74× faster |
| linalg.norm | 1,024 elements | 1,242.2 | 332.3 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.9 | 136.4 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.3 | 136.9 | 3.74× faster |
| rollaxis | 1 × 3 | 501.5 | 134.0 | 3.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.4 | 136.3 | 3.75× faster |
| remainder | 1,024 elements | 5,120.0 | 1,364.2 | 3.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| take | 3 elements | 688.5 | 183.0 | 3.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| Arguments: fromiter count | 512 Python integers | 7,340.0 | 1,940.0 | 3.78× faster |
| rollaxis | 16 × 64 | 502.5 | 132.5 | 3.79× faster |
| hstack | 1,024 elements | 1,335.6 | 351.8 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 527.7 | 138.9 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.9 | 139.9 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.6 | 135.4 | 3.81× faster |
| identity | 2 × 2 | 1,131.0 | 297.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.7 | 132.5 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| linspace: dtype=int64 | 512 samples | 3,935.0 | 1,030.0 | 3.82× faster |
| broadcast shapes | 1,024 elements | 901.0 | 235.5 | 3.83× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 230.0 | 3.83× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,745.0 | 1,240.0 | 3.83× faster |
| 3D vector addition | indexed row, tuple as left operand | 531.2 | 138.6 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.0 | 490.0 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.5 | 111.9 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.7 | 137.9 | 3.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 580.0 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.2 | 137.9 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.3 | 137.6 | 3.86× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,230.0 | 3.86× faster |
| broadcast shapes | 3 elements | 912.0 | 235.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.0 | 134.7 | 3.88× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 800.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,750.0 | 450.0 | 3.89× faster |
| 2D vector addition | existing row, tuple as right operand | 434.2 | 111.4 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 205.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,050.0 | 3.90× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 210.0 | 3.90× faster |
| squared distance | 1,024 elements | 1,317.7 | 337.3 | 3.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,300.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 920.0 | 3.91× faster |
| isposinf | 1,024 elements | 1,413.0 | 361.0 | 3.91× faster |
| integer operator.matmul | 3 elements, int64 | 482.3 | 122.9 | 3.92× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,060.0 | 270.0 | 3.93× faster |
| 3D vector addition | existing row, tuple as right operand | 449.0 | 113.4 | 3.96× faster |
| integer divide | 3 elements, int64 | 522.6 | 131.6 | 3.97× faster |
| integer true divide | 3 elements, int64 | 524.9 | 131.8 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| radians | 1,024 elements | 1,181.1 | 294.7 | 4.01× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,565.0 | 390.0 | 4.01× faster |
| deg2rad | 1,024 elements | 1,185.9 | 294.4 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 422.3 | 104.8 | 4.03× faster |
| where | 3 elements | 509.8 | 125.9 | 4.05× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,785.0 | 440.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 429.6 | 105.7 | 4.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 310.0 | 4.06× faster |
| 2D vector addition | existing row, tuple as left operand | 439.4 | 108.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.2 | 105.6 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 418.6 | 102.5 | 4.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 590.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,230.0 | 4.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 454.1 | 111.1 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,230.0 | 4.11× faster |
| broadcast to | 1,024 elements | 1,591.5 | 387.5 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,785.0 | 6,980.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,300.0 | 4.13× faster |
| expand dims | 3 elements | 1,194.5 | 289.0 | 4.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| full | 3 elements | 478.5 | 115.5 | 4.14× faster |
| Output reuse: var | 512 × 3, float64 | 14,485.0 | 3,495.0 | 4.14× faster |
| expand dims | 1,024 elements | 1,190.5 | 287.0 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 442.3 | 106.6 | 4.15× faster |
| degrees | 1,024 elements | 1,187.5 | 286.1 | 4.15× faster |
| 3D vector addition | existing row, tuple as left operand | 445.0 | 107.2 | 4.15× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| broadcast to | 3 elements | 1,596.5 | 384.5 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| rad2deg | 1,024 elements | 1,186.9 | 284.3 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,625.0 | 1,820.0 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.5 | 106.3 | 4.19× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.3 | 110.9 | 4.20× faster |
| integer operator.true divide | 3 elements, int64 | 535.1 | 127.4 | 4.20× faster |
| ptp | 1,024 elements | 1,573.5 | 374.5 | 4.20× faster |
| Array method: all | 3 elements | 614.8 | 146.2 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 325.0 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,395.0 | 6,950.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,850.0 | 2,800.0 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,000.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.4 | 106.7 | 4.24× faster |
| matmul | 1,024 elements | 928.2 | 218.8 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as right operand | 451.9 | 106.5 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.6 | 103.9 | 4.25× faster |
| full like | 3 elements | 604.5 | 141.0 | 4.29× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,778.5 | 5,067.4 | 4.30× faster |
| Arguments: var correction | 512 × 3, float64 | 14,445.0 | 3,360.0 | 4.30× faster |
| bincount | 1,024 elements | 1,253.0 | 291.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 395.0 | 4.33× faster |
| around | 1,024 elements | 900.0 | 207.0 | 4.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,515.0 | 3,335.0 | 4.35× faster |
| meshgrid | two 3-element vectors | 7,189.5 | 1,649.5 | 4.36× faster |
| array split | 1,024 elements | 4,465.5 | 1,023.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,436.5 | 1,013.5 | 4.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 280.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| array split | 3 elements | 3,803.5 | 864.0 | 4.40× faster |
| operator.matmul | 3 elements | 436.0 | 99.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,210.0 | 5,950.0 | 4.41× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,850.0 | 1,100.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array protocol: iter | 1,024 int64 elements | 22,049.0 | 4,928.2 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 334.2 | 74.5 | 4.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,880.0 | 640.0 | 4.50× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 180.0 | 4.50× faster |
| unique: return index | 512 elements | 8,555.0 | 1,900.0 | 4.50× faster |
| split | 1,024 elements | 4,967.0 | 1,102.5 | 4.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,150.0 | 4.52× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,010.0 | 885.0 | 4.53× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,790.0 | 1,490.0 | 4.56× faster |
| round | 1,024 elements | 887.3 | 194.5 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,460.0 | 320.0 | 4.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,765.0 | 825.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 500.0 | 4.58× faster |
| repeat | 3 elements | 641.5 | 140.0 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,215.0 | 5,920.0 | 4.60× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,505.0 | 3,360.0 | 4.61× faster |
| Output reuse: stack | 512 × 3, float64 | 4,735.0 | 1,025.0 | 4.62× faster |
| clip | 1,024 elements | 1,636.5 | 353.9 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| 2D vector dot product | pre-existing rows | 355.3 | 76.7 | 4.63× faster |
| argwhere | 1,024 elements | 3,433.6 | 739.9 | 4.64× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 620.0 | 4.65× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,955.0 | 420.0 | 4.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| interp | 3 elements | 565.0 | 121.0 | 4.67× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,825.0 | 390.0 | 4.68× faster |
| vecdot | 1,024 elements | 851.5 | 181.5 | 4.69× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 390.0 | 4.69× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| split | 3 elements | 4,453.5 | 944.0 | 4.72× faster |
| dot | 3 elements | 344.1 | 72.9 | 4.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,300.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,000.0 | 4.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 180.0 | 4.78× faster |
| interp | 1,024 elements | 3,333.5 | 697.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,250.0 | 880.0 | 4.83× faster |
| Output reuse: take | 512 × 3, float64 | 2,030.0 | 420.0 | 4.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 750.0 | 4.87× faster |
| Array method: mean | 1,024 elements | 1,558.5 | 320.0 | 4.87× faster |
| array | 1,024 elements | 18,453.0 | 3,775.0 | 4.89× faster |
| inner | 3 elements | 456.5 | 93.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| operator.matmul | 1,024 elements | 879.5 | 178.0 | 4.94× faster |
| 3D vector dot product | pre-existing rows | 363.1 | 73.4 | 4.95× faster |
| prod | 1,024 elements | 2,208.5 | 445.5 | 4.96× faster |
| interp.unordered | 3 elements | 606.0 | 122.0 | 4.97× faster |
| distance | 1,024 elements | 1,739.6 | 349.6 | 4.98× faster |
| dot | 1,024 elements | 784.4 | 157.1 | 4.99× faster |
| inner | 1,024 elements | 887.0 | 177.5 | 5.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,450.0 | 490.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,105.0 | 220.0 | 5.02× faster |
| Arguments: index memoryview | 512 × 3, float64 | 5,075.0 | 1,010.0 | 5.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| std | 1,024 elements | 5,952.0 | 1,157.5 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,745.0 | 5.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,015.0 | 970.0 | 5.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,835.0 | 935.0 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Array method: mean | 3 elements | 1,389.0 | 266.5 | 5.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 360.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 440.0 | 5.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,955.0 | 560.0 | 5.28× faster |
| squared length | 1,024 elements | 866.5 | 164.1 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,293.5 | 1,187.0 | 5.30× faster |
| nonzero | 1,024 elements | 2,330.0 | 437.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 440.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,275.0 | 605.0 | 5.41× faster |
| flatnonzero | 1,024 elements | 2,693.5 | 497.0 | 5.42× faster |
| amin | 1,024 elements | 1,017.5 | 187.5 | 5.43× faster |
| amax | 1,024 elements | 1,022.5 | 188.1 | 5.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,800.0 | 5.44× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 320.0 | 5.47× faster |
| squared length | 3 elements | 399.5 | 72.7 | 5.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,975.0 | 905.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| diagflat | 32 elements | 2,558.0 | 464.0 | 5.51× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,775.0 | 320.0 | 5.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 450.0 | 5.56× faster |
| determinant | 32 × 32 | 6,926.0 | 1,246.5 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| argmin | 1,024 elements | 1,051.0 | 188.0 | 5.59× faster |
| 3D vector squared length | pre-existing rows | 394.0 | 70.1 | 5.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,105.0 | 1,250.0 | 5.68× faster |
| Array protocol: contains | 1,024 int64 elements | 1,171.0 | 205.8 | 5.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,735.0 | 480.0 | 5.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 170.0 | 5.71× faster |
| 2D vector squared length | pre-existing rows | 393.9 | 69.0 | 5.71× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 660.0 | 5.73× faster |
| Output reuse: prod | 512 × 3, float64 | 5,465.0 | 950.0 | 5.75× faster |
| Output reuse: sum | 8 × 3, float64 | 1,325.0 | 230.0 | 5.76× faster |
| ravel multi index | 1,024 elements | 3,728.0 | 646.5 | 5.77× faster |
| isclose | 1,024 elements | 10,208.0 | 1,769.5 | 5.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 170.0 | 5.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,630.0 | 450.0 | 5.84× faster |
| hstack | 3 elements | 895.5 | 152.1 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,870.0 | 2,830.0 | 5.96× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 1,900.0 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,410.0 | 6.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 210.0 | 6.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| zeros like | 1,024 elements | 970.3 | 159.8 | 6.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,890.0 | 1,790.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,160.0 | 1,660.0 | 6.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 800.0 | 6.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,665.0 | 1,740.0 | 6.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Output reuse: all | 8 × 3, float64 | 1,295.0 | 210.0 | 6.17× faster |
| argmax | 3 elements | 773.5 | 125.0 | 6.19× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,865.0 | 460.0 | 6.23× faster |
| ones | 3 elements | 579.2 | 92.1 | 6.29× faster |
| around | 3 elements | 753.5 | 119.5 | 6.31× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| ones like | 3 elements | 765.5 | 120.5 | 6.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,450.0 | 700.0 | 6.36× faster |
| diagflat | 3 elements | 2,283.5 | 357.5 | 6.39× faster |
| Output reuse: any | 8 × 3, float64 | 1,345.0 | 210.0 | 6.40× faster |
| Arguments: unique options | 512 elements | 17,700.0 | 2,760.0 | 6.41× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 450.0 | 6.42× faster |
| random.uniform | 3 elements | 1,132.0 | 176.0 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 300.0 | 6.43× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,030.0 | 160.0 | 6.44× faster |
| sum | 1,024 elements | 1,177.3 | 182.3 | 6.46× faster |
| argmin | 3 elements | 788.0 | 122.0 | 6.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 210.0 | 6.48× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,850.0 | 6.49× faster |
| outer | 3 elements | 1,108.5 | 170.5 | 6.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 420.0 | 6.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,800.0 | 6.61× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,715.0 | 410.0 | 6.62× faster |
| round | 3 elements | 661.1 | 99.4 | 6.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,420.0 | 2,310.0 | 6.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| linspace | 1,024 elements | 3,349.7 | 498.9 | 6.71× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| argsort | 3 elements, non-monotonic | 892.5 | 131.5 | 6.79× faster |
| tile | 1,024 elements | 2,226.5 | 328.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| isneginf | 3 elements | 834.0 | 121.5 | 6.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,710.0 | 830.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| allclose | 1,024 elements | 11,433.5 | 1,642.5 | 6.96× faster |
| searchsorted | 3 elements | 680.0 | 97.5 | 6.97× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,700.0 | 7.00× faster |
| unique: return index | 8 elements | 2,840.0 | 405.0 | 7.01× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 180.0 | 7.06× faster |
| linspace: dtype=int64 | 8 samples | 3,260.0 | 460.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,830.0 | 1,100.0 | 7.12× faster |
| interp.periodic | 3 elements | 5,569.5 | 781.5 | 7.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,345.0 | 3,950.0 | 7.18× faster |
| any | 3 elements | 1,183.5 | 164.5 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| ptp | 3 elements | 1,427.5 | 197.0 | 7.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 240.0 | 7.29× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 390.0 | 7.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,670.0 | 3,440.0 | 7.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,070.0 | 4,010.0 | 7.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,725.0 | 3,425.0 | 7.51× faster |
| cumsum | 3 elements | 1,022.0 | 134.5 | 7.60× faster |
| zeros like | 3 elements | 729.9 | 96.0 | 7.60× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 405.0 | 7.60× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 140.0 | 7.64× faster |
| linspace: retstep=True | 8 samples | 2,685.0 | 350.0 | 7.67× faster |
| nansum | 1,024 elements, finite/NaN | 4,375.5 | 568.5 | 7.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 230.0 | 7.74× faster |
| linspace: endpoint=False | 8 samples | 2,480.0 | 320.0 | 7.75× faster |
| prod | 3 elements | 973.0 | 125.0 | 7.78× faster |
| squared distance | 3 elements | 611.1 | 78.5 | 7.78× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 420.0 | 7.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,760.0 | 3,390.0 | 7.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,185.0 | 3,440.0 | 7.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,530.1 | 3,460.0 | 7.96× faster |
| interp.unordered | 1,024 elements | 42,220.5 | 5,286.0 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 5,795.0 | 720.0 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| indices | 2 × 2 | 1,711.5 | 210.0 | 8.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 170.0 | 8.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| mean | 1,024 elements | 1,850.0 | 220.0 | 8.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,300.0 | 1,580.0 | 8.42× faster |
| 3D vector squared distance | pre-existing rows | 616.7 | 73.2 | 8.42× faster |
| amax | 3 elements | 904.3 | 107.2 | 8.44× faster |
| any | 1,024 elements | 1,398.0 | 165.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| isposinf | 3 elements | 1,042.0 | 121.5 | 8.58× faster |
| amin | 3 elements | 909.1 | 105.5 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,825.0 | 210.0 | 8.69× faster |
| 2D vector squared distance | pre-existing rows | 638.8 | 73.1 | 8.74× faster |
| sum | 3 elements | 997.6 | 113.8 | 8.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| cumprod | 3 elements | 970.1 | 109.3 | 8.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,865.0 | 210.0 | 8.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,750.0 | 3,430.0 | 8.97× faster |
| linalg.norm | 3 elements | 739.2 | 82.3 | 8.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,825.0 | 200.0 | 9.12× faster |
| fabs | 1,024 elements | 2,130.0 | 232.5 | 9.16× faster |
| roll | 1,024 elements | 4,560.0 | 497.5 | 9.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,475.0 | 270.0 | 9.17× faster |
| cross | 1,024 × 3 | 17,456.0 | 1,881.6 | 9.28× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,505.0 | 270.0 | 9.28× faster |
| clip | 3 elements | 1,308.8 | 139.5 | 9.38× faster |
| 3D vector length (norm) | pre-existing rows | 754.3 | 80.0 | 9.43× faster |
| 2D vector distance | pre-existing rows | 1,031.1 | 109.0 | 9.46× faster |
| 3D vector distance | pre-existing rows | 1,028.4 | 108.6 | 9.47× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 510.0 | 9.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 800.9 | 80.0 | 10.01× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 500.0 | 10.06× faster |
| distance | 3 elements | 1,033.7 | 102.5 | 10.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 230.0 | 10.17× faster |
| all | 3 elements | 1,123.0 | 110.3 | 10.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 650.0 | 10.46× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,774.5 | 1,888.0 | 10.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 190.0 | 10.53× faster |
| tan | 1,024 elements | 4,411.6 | 419.0 | 10.53× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,060.0 | 290.0 | 10.55× faster |
| mean | 3 elements | 1,658.5 | 154.0 | 10.77× faster |
| nansum | 3 elements, finite/NaN | 2,373.0 | 218.5 | 10.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,435.0 | 770.0 | 10.95× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,650.0 | 600.0 | 11.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,725.5 | 1,685.0 | 11.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,190.0 | 1,030.0 | 11.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,720.0 | 220.0 | 12.36× faster |
| random.randint | 3 elements | 2,845.5 | 228.0 | 12.48× faster |
| determinant | 3 × 3 | 1,528.6 | 122.3 | 12.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 420.0 | 12.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 440.0 | 12.55× faster |
| normalize | 3 elements | 1,150.3 | 89.0 | 12.92× faster |
| linspace | 3 elements | 2,602.1 | 201.1 | 12.94× faster |
| linalg.det | 3 × 3 | 1,516.5 | 116.0 | 13.07× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,030.0 | 2,140.0 | 13.10× faster |
| roll | 3 elements | 4,230.0 | 321.5 | 13.16× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,375.0 | 2,080.0 | 13.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,500.0 | 2,080.0 | 13.22× faster |
| tile | 3 elements | 1,946.0 | 143.5 | 13.56× faster |
| unique: return counts | 8 elements | 5,065.0 | 370.0 | 13.69× faster |
| Arguments: unique equal nan | 8 elements | 4,955.0 | 360.0 | 13.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,060.0 | 2,110.0 | 13.77× faster |
| 3D vector normalization | pre-existing rows | 1,232.3 | 88.6 | 13.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,605.0 | 2,050.0 | 13.95× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,815.0 | 2,050.0 | 14.06× faster |
| 2D vector normalization | pre-existing rows | 1,243.8 | 87.5 | 14.21× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,830.0 | 2,130.0 | 14.47× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,510.0 | 2,105.0 | 14.97× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,660.0 | 510.0 | 15.02× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,435.0 | 360.0 | 15.10× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,860.0 | 520.0 | 15.12× faster |
| Array protocol: contains | 3 int64 elements | 1,008.7 | 66.6 | 15.15× faster |
| argwhere | 3 elements | 1,630.9 | 107.5 | 15.17× faster |
| nanmax | 3 elements, finite/NaN | 1,696.5 | 109.5 | 15.49× faster |
| nanmin | 3 elements, finite/NaN | 1,705.0 | 109.5 | 15.57× faster |
| Arguments: var correction | 8 × 3, float64 | 5,385.0 | 345.0 | 15.61× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 360.0 | 15.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,955.0 | 560.0 | 15.99× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 350.0 | 16.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,785.0 | 1,580.0 | 16.32× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,670.0 | 1,560.0 | 16.46× faster |
| Arguments: unique options | 8 elements | 8,840.0 | 530.0 | 16.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,605.0 | 330.0 | 16.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,340.0 | 310.0 | 17.23× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,865.0 | 1,550.0 | 17.33× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,855.0 | 1,530.0 | 17.55× faster |
| unique | 1,024 elements | 8,667.4 | 455.1 | 19.05× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.0 | 800.0 | 20.24× faster |
| std | 3 elements | 5,153.0 | 219.5 | 23.48× faster |
| unique | 3 elements | 5,100.0 | 210.8 | 24.19× faster |
| isclose | 3 elements | 8,388.0 | 273.5 | 30.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,330.0 | 620.0 | 31.18× faster |
| unique: axis=0, return counts | 512 × 2 | 134,175.0 | 4,270.0 | 31.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,915.0 | 4,530.0 | 32.43× faster |
| unique: axis=0, return index | 8 × 2 | 15,940.0 | 480.0 | 33.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,165.0 | 630.0 | 35.18× faster |
| unique: axis=0, return index | 512 × 2 | 139,065.0 | 3,820.0 | 36.40× faster |
| unique: axis=0, return counts | 8 × 2 | 18,030.0 | 490.0 | 36.80× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 205,819.9 | 5,000.0 | 41.16× faster |
| allclose | 3 elements | 9,513.5 | 149.5 | 63.64× faster |
| 3D vector cross product | pre-existing rows | 11,155.0 | 96.3 | 115.84× faster |
| cross | 3 elements | 11,124.0 | 94.9 | 117.22× faster |
| Array protocol: repr | 3 int64 elements | 12,911.0 | 104.7 | 123.31× faster |
| coplanar | 4 points | 14,356.0 | 54.0 | 265.85× faster |
| coplanar | 1,024 points | 706,530.7 | 1,069.5 | 660.62× faster |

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
