# nvarray full benchmark (aarch64, linux)

**2026-12-16 16:12 MST** · **4066 benchmark measurements** · **2033 NumPy comparisons**

nvarray faster than NumPy: **2027/2033**
Median nvarray vs NumPy: **2.73× faster** · Average nvarray vs NumPy: **4.28× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 68.0 | 71.5 | 1.05× slower |
| Array method: tolist **NumPy wins** | 3 elements | 127.8 | 133.1 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 70.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 70.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 67.5 | 69.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.8 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.9 | 53.3 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,586.0 | 68,872.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,493.5 | 80,708.0 | 1.06× faster |
| Array method: transpose | 1,024 elements | 196.0 | 184.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,085.0 | 16,066.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,567.0 | 64,863.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,210.1 | 1,104.1 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 222.5 | 202.8 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 265.2 | 239.9 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.3 | 87.0 | 1.11× faster |
| Array method: reshape | 1,024 elements | 168.0 | 149.7 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,559.5 | 51,378.5 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.0 | 140.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 245.0 | 206.0 | 1.19× faster |
| Array method: transpose | 3 elements | 190.5 | 160.0 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| zeros | 1,024 elements | 207.4 | 167.4 | 1.24× faster |
| Array method: ravel | 1,024 elements | 114.1 | 90.8 | 1.26× faster |
| exp | 1,024 elements | 3,178.5 | 2,477.5 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,442.3 | 1,122.9 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 155.5 | 119.5 | 1.30× faster |
| Array method: reshape | 3 elements | 167.9 | 129.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| nvarray | 1,024 elements | 206.5 | 156.8 | 1.32× faster |
| Array method: ravel | 3 elements | 119.6 | 90.5 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,125.0 | 9,780.0 | 1.34× faster |
| zeros | 3 elements | 128.9 | 94.9 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| empty | 1,024 elements | 154.0 | 111.3 | 1.38× faster |
| nvarray | 3 elements | 135.6 | 97.3 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,210.0 | 9,430.0 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,395.0 | 9,385.1 | 1.43× faster |
| empty | 3 elements | 130.4 | 91.3 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,755.2 | 1,926.6 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 1,000.0 | 1.45× faster |
| random.seed | seed value | 1,381.0 | 952.0 | 1.45× faster |
| multiply | 1,024 elements | 458.9 | 315.2 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,677.5 | 1,129.5 | 1.49× faster |
| equal | 1,024 elements | 406.7 | 271.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 420.0 | 1.50× faster |
| float64 | scalar 3 | 130.0 | 86.5 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,954.0 | 3,290.0 | 1.51× faster |
| random.rand | 1,024 elements | 3,793.5 | 2,519.0 | 1.51× faster |
| float64 | scalar 1,024 | 130.5 | 86.5 | 1.51× faster |
| arctan | 1,024 elements | 3,590.5 | 2,368.0 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 415.0 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| iterable | 3 elements | 116.5 | 76.5 | 1.52× faster |
| remainder | 3 elements | 250.0 | 164.0 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 305.0 | 200.0 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 458.7 | 300.3 | 1.53× faster |
| sqrt | 1,024 elements | 605.2 | 396.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| mod | 3 elements | 250.2 | 163.3 | 1.53× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| integer less | 1,024 elements, int64 | 398.1 | 258.5 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 397.1 | 256.7 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 404.4 | 260.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 401.2 | 256.4 | 1.56× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,780.0 | 3,690.0 | 1.57× faster |
| greater equal | 1,024 elements | 404.9 | 258.0 | 1.57× faster |
| integer operator.less equal | 1,024 elements, int64 | 421.5 | 268.4 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| radians | 3 elements | 214.9 | 136.6 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,800.0 | 3,680.0 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,150.0 | 1.58× faster |
| Array method: all | 1,024 elements | 774.3 | 489.2 | 1.58× faster |
| deg2rad | 3 elements | 214.7 | 135.2 | 1.59× faster |
| floor divide | 1,024 elements | 4,840.0 | 3,045.6 | 1.59× faster |
| bitwise xor | 1,024 elements | 479.0 | 301.1 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| iterable | 1,024 elements | 121.0 | 76.0 | 1.59× faster |
| array | 3 elements | 238.4 | 149.6 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 415.3 | 260.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 2,900.0 | 1.60× faster |
| integer not equal | 1,024 elements, int64 | 432.7 | 269.8 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 329.8 | 205.1 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 418.2 | 259.9 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 790.0 | 490.0 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 285.0 | 1.61× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,415.0 | 3,963.5 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 9,200.0 | 1.62× faster |
| greater | 1,024 elements | 423.6 | 261.4 | 1.62× faster |
| less equal | 1,024 elements | 422.7 | 260.7 | 1.62× faster |
| bitwise or | 1,024 elements | 471.8 | 290.7 | 1.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 624.6 | 384.6 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 481.7 | 296.2 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 421.4 | 258.1 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 607.3 | 371.6 | 1.63× faster |
| operator.xor | 1,024 elements | 490.3 | 299.8 | 1.64× faster |
| isnan | 1,024 elements | 386.0 | 236.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.0 | 259.5 | 1.64× faster |
| Array method: copy | 3 elements | 173.7 | 106.0 | 1.64× faster |
| arcsinh | 1,024 elements | 6,949.0 | 4,240.5 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 750.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 318.5 | 193.6 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| bitwise and | 1,024 elements | 475.3 | 288.5 | 1.65× faster |
| Array method: flatten | 3 elements | 174.8 | 106.1 | 1.65× faster |
| less | 1,024 elements | 426.4 | 258.2 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| fabs | 3 elements | 227.5 | 137.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,650.0 | 5,800.0 | 1.66× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,334.0 | 7,410.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 599.5 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 340.0 | 1.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,275.0 | 760.0 | 1.68× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,504.0 | 7,437.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 435.5 | 258.9 | 1.68× faster |
| trunc | 3 elements | 256.0 | 152.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 415.0 | 1.69× faster |
| divide | 1,024 elements | 451.0 | 266.6 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| not equal | 1,024 elements | 437.3 | 258.1 | 1.69× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,522.8 | 1,488.4 | 1.69× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| Arguments: bincount weights | 512 elements | 985.0 | 580.0 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 507.4 | 298.5 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| isinf | 1,024 elements | 400.5 | 235.0 | 1.70× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| floor divide | 3 elements | 252.4 | 146.7 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,600.0 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,110.0 | 1.74× faster |
| integer add | 3 elements, int64 | 252.5 | 145.2 | 1.74× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 515.4 | 295.1 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 220.0 | 1.75× faster |
| logical or | 1,024 elements | 784.5 | 447.1 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,150.0 | 5,200.0 | 1.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 500.0 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 335.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,529.9 | 5,975.0 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,600.0 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| ndim | 3 elements | 169.0 | 95.0 | 1.78× faster |
| ndim | 1,024 elements | 169.5 | 95.0 | 1.78× faster |
| Array method: astype | 3 elements | 216.5 | 121.1 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| logical and | 1,024 elements | 792.0 | 441.4 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 473.9 | 263.8 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,220.0 | 1.80× faster |
| true divide | 1,024 elements | 458.4 | 254.2 | 1.80× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| true divide | 3 elements | 242.7 | 133.8 | 1.81× faster |
| divide | 3 elements | 240.1 | 132.2 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| subtract | 1,024 elements | 431.1 | 237.1 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,315.0 | 1,270.0 | 1.82× faster |
| fromiter | 3 elements | 443.0 | 243.0 | 1.82× faster |
| Output reuse: arctan | 8 × 3, float64 | 365.0 | 200.0 | 1.83× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| operator.divmod | 3 elements | 563.6 | 308.5 | 1.83× faster |
| integer multiply | 3 elements, int64 | 243.0 | 132.7 | 1.83× faster |
| integer divmod | 3 elements, int64 | 545.8 | 298.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| unique: return counts | 512 elements | 7,140.0 | 3,889.9 | 1.84× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 305.0 | 1.84× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 845.0 | 460.0 | 1.84× faster |
| arcsinh | 3 elements | 270.5 | 147.0 | 1.84× faster |
| degrees | 3 elements | 228.4 | 124.0 | 1.84× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,268.5 | 4,487.5 | 1.84× faster |
| concatenate | 3 elements | 391.0 | 212.0 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 431.9 | 233.7 | 1.85× faster |
| empty like | 3 elements | 208.5 | 112.5 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,150.0 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,910.0 | 1,030.0 | 1.85× faster |
| concatenate | 1,024 elements | 731.0 | 394.0 | 1.86× faster |
| maximum | 1,024 elements | 429.1 | 231.2 | 1.86× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| left shift | 3 elements | 242.4 | 130.2 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,774.0 | 2,563.6 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 432.9 | 232.3 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 5,200.0 | 1.87× faster |
| arctan2 | 3 elements | 269.6 | 144.5 | 1.87× faster |
| logical xor | 3 elements | 246.1 | 131.9 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| Output reuse: exp | 8 × 3, float64 | 355.0 | 190.0 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 99.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| sinh | 3 elements | 274.0 | 146.5 | 1.87× faster |
| rad2deg | 3 elements | 226.7 | 121.2 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 810.0 | 1.88× faster |
| trunc | 1,024 elements | 438.5 | 233.5 | 1.88× faster |
| Output reuse: log1p | 8 × 3, float64 | 395.0 | 210.0 | 1.88× faster |
| random.uniform | 1,024 elements | 4,779.0 | 2,540.0 | 1.88× faster |
| logical or | 3 elements | 260.8 | 138.6 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,100.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| frombuffer.writable | 3 elements | 185.5 | 98.5 | 1.88× faster |
| arcsin | 3 elements | 265.0 | 140.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 510.0 | 1.90× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: exp | 512 × 3, float64 | 4,845.0 | 2,539.9 | 1.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| log1p | 3 elements | 247.5 | 129.5 | 1.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 340.0 | 1.91× faster |
| arctan | 3 elements | 252.5 | 132.0 | 1.91× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 785.0 | 410.0 | 1.91× faster |
| log10 | 3 elements | 247.0 | 129.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| Array method: max | 1,024 elements | 462.9 | 241.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 670.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 280.0 | 1.93× faster |
| integer subtract | 3 elements, int64 | 254.6 | 132.0 | 1.93× faster |
| expm1 | 3 elements | 260.5 | 135.0 | 1.93× faster |
| logical not | 1,024 elements | 676.2 | 350.4 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| integer pow | 3 elements, int64 | 241.4 | 124.7 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| hypot | 3 elements | 243.6 | 125.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| add | 1,024 elements | 457.2 | 235.5 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 243.5 | 125.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,950.0 | 5,100.0 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 238.6 | 121.5 | 1.96× faster |
| log1p | 1,024 elements | 5,002.0 | 2,542.5 | 1.97× faster |
| Arguments: tobytes order | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| Arguments: take clip | 512 × 3, float64 | 1,990.0 | 1,010.0 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 368.5 | 187.0 | 1.97× faster |
| exp | 3 elements | 238.5 | 121.0 | 1.97× faster |
| logical and | 3 elements | 249.3 | 126.3 | 1.97× faster |
| right shift | 3 elements | 243.2 | 123.2 | 1.97× faster |
| Array method: min | 1,024 elements | 485.8 | 246.0 | 1.97× faster |
| integer operator.add | 3 elements, int64 | 265.7 | 134.5 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 373.6 | 188.9 | 1.98× faster |
| fmin | 1,024 elements | 500.0 | 252.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 2,600.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,300.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,325.0 | 3,690.0 | 1.99× faster |
| floor | 1,024 elements | 381.8 | 191.9 | 1.99× faster |
| tan | 3 elements | 220.5 | 110.8 | 1.99× faster |
| bitwise or | 3 elements | 240.9 | 120.6 | 2.00× faster |
| square | 1,024 elements | 415.5 | 208.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 450.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 360.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| log | 3 elements | 242.5 | 121.0 | 2.00× faster |
| log2 | 3 elements | 242.5 | 121.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,937.6 | 1,961.6 | 2.01× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 925.0 | 460.0 | 2.01× faster |
| column stack | 1,024 elements | 1,697.5 | 844.0 | 2.01× faster |
| integer equal | 3 elements, int64 | 248.2 | 123.3 | 2.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 520.0 | 2.02× faster |
| integer power | 3 elements, int64 | 265.2 | 131.3 | 2.02× faster |
| 2D vector component-wise division | pre-existing rows | 263.7 | 130.3 | 2.02× faster |
| minimum | 1,024 elements | 448.3 | 221.3 | 2.03× faster |
| sign | 1,024 elements | 697.2 | 343.1 | 2.03× faster |
| bitwise xor | 3 elements | 241.0 | 118.5 | 2.03× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 280.0 | 2.04× faster |
| copy | 1,024 elements | 518.0 | 254.0 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 245.0 | 2.04× faster |
| sin | 3 elements | 221.8 | 108.6 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 460.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,850.0 | 10,200.0 | 2.04× faster |
| integer not equal | 3 elements, int64 | 242.2 | 118.4 | 2.05× faster |
| bitwise and | 3 elements | 247.7 | 120.9 | 2.05× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,550.0 | 755.0 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,700.0 | 5,200.0 | 2.06× faster |
| integer less | 3 elements, int64 | 253.4 | 123.1 | 2.06× faster |
| integer operator.power | 3 elements, int64 | 261.2 | 126.8 | 2.06× faster |
| integer remainder | 3 elements, int64 | 240.0 | 116.3 | 2.06× faster |
| integer operator.negative | 1,024 elements, int64 | 406.9 | 197.1 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| integer greater equal | 3 elements, int64 | 245.0 | 118.4 | 2.07× faster |
| integer maximum | 3 elements, int64 | 240.8 | 116.3 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 140.0 | 2.07× faster |
| equal | 3 elements | 248.2 | 119.8 | 2.07× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,495.0 | 720.0 | 2.08× faster |
| integer negative | 3 elements, int64 | 216.2 | 104.0 | 2.08× faster |
| not equal | 3 elements | 247.5 | 119.0 | 2.08× faster |
| integer less equal | 3 elements, int64 | 248.2 | 119.2 | 2.08× faster |
| cos | 3 elements | 217.7 | 104.5 | 2.08× faster |
| integer minimum | 3 elements, int64 | 242.5 | 116.4 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.0 | 1,070.0 | 2.08× faster |
| integer operator.subtract | 3 elements, int64 | 266.4 | 127.8 | 2.08× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 724.5 | 347.5 | 2.08× faster |
| abs | 1,024 elements | 364.1 | 174.6 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,800.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.0 | 4,860.0 | 2.09× faster |
| square | 3 elements | 235.0 | 112.5 | 2.09× faster |
| negative | 1,024 elements | 371.7 | 177.9 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 273.1 | 130.6 | 2.09× faster |
| less | 3 elements | 265.5 | 126.9 | 2.09× faster |
| greater | 3 elements | 261.3 | 124.6 | 2.10× faster |
| expm1 | 1,024 elements | 4,340.5 | 2,069.5 | 2.10× faster |
| copy | 3 elements | 323.0 | 154.0 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| greater equal | 3 elements | 247.9 | 118.1 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,625.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 950.0 | 2.11× faster |
| nanmax | 1,024 elements, finite/NaN | 1,923.5 | 913.5 | 2.11× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.0 | 126.3 | 2.11× faster |
| Output reuse: floor | 8 × 3, float64 | 295.0 | 140.0 | 2.11× faster |
| fmin.different | 1,024 elements | 474.0 | 224.5 | 2.11× faster |
| bitwise not | 3 elements | 212.1 | 100.3 | 2.11× faster |
| absolute | 1,024 elements | 369.3 | 174.6 | 2.12× faster |
| right shift | 1,024 elements | 537.9 | 254.3 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| fmax | 1,024 elements | 531.0 | 251.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| arccos | 3 elements | 220.2 | 103.9 | 2.12× faster |
| positive | 3 elements | 219.6 | 103.6 | 2.12× faster |
| isinf | 3 elements | 238.5 | 112.5 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.0 | 103.2 | 2.13× faster |
| invert | 3 elements | 214.7 | 100.7 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| bitwise invert | 3 elements | 214.8 | 100.1 | 2.15× faster |
| empty like | 1,024 elements | 241.5 | 112.5 | 2.15× faster |
| size | 1,024 elements | 208.5 | 97.0 | 2.15× faster |
| rint | 1,024 elements | 405.5 | 188.5 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| size | 3 elements | 210.0 | 97.5 | 2.15× faster |
| ceil | 1,024 elements | 379.6 | 176.1 | 2.16× faster |
| left shift | 1,024 elements | 534.6 | 248.0 | 2.16× faster |
| sign | 3 elements | 218.2 | 101.2 | 2.16× faster |
| maximum | 3 elements | 248.5 | 115.1 | 2.16× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 500.0 | 2.16× faster |
| integer operator.multiply | 3 elements, int64 | 276.7 | 128.0 | 2.16× faster |
| signbit | 3 elements | 240.0 | 111.0 | 2.16× faster |
| less equal | 3 elements | 258.4 | 119.4 | 2.16× faster |
| rint | 3 elements | 237.0 | 109.5 | 2.16× faster |
| integer positive | 3 elements, int64 | 214.4 | 99.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| operator.floordiv | 3 elements | 263.2 | 120.8 | 2.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 254.3 | 116.4 | 2.18× faster |
| isscalar | 3 elements | 565.0 | 258.5 | 2.19× faster |
| minimum | 3 elements | 252.0 | 115.1 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,850.0 | 1,300.0 | 2.19× faster |
| integer operator.less equal | 3 elements, int64 | 270.7 | 123.4 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| isscalar | 1,024 elements | 559.5 | 254.0 | 2.20× faster |
| Array method: astype | 1,024 elements | 474.9 | 215.3 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 530.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 480.5 | 217.5 | 2.21× faster |
| interp.periodic | 1,024 elements | 25,046.0 | 11,325.0 | 2.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,040.0 | 4,970.0 | 2.22× faster |
| integer operator.not equal | 3 elements, int64 | 265.1 | 119.3 | 2.22× faster |
| operator.right shift | 1,024 elements | 565.6 | 254.5 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 266.0 | 119.6 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,100.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,200.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,200.0 | 9,500.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 470.0 | 2.23× faster |
| signbit | 1,024 elements | 357.0 | 159.5 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| operator.right shift | 3 elements | 270.4 | 120.5 | 2.24× faster |
| isfinite | 1,024 elements | 386.0 | 172.0 | 2.24× faster |
| operator.left shift | 1,024 elements | 530.5 | 236.3 | 2.25× faster |
| isnan | 3 elements | 256.0 | 114.0 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 490.0 | 218.1 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 265.4 | 117.9 | 2.25× faster |
| sqrt | 3 elements | 212.1 | 94.2 | 2.25× faster |
| 3D vector absolute value | pre-existing rows | 217.8 | 96.5 | 2.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| column stack | 3 elements | 1,119.5 | 495.5 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,000.0 | 2.26× faster |
| reshape | 1,024 elements | 531.0 | 234.5 | 2.26× faster |
| arcsin | 1,024 elements | 4,186.0 | 1,848.5 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 465.7 | 205.5 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| integer greater | 3 elements, int64 | 263.7 | 116.3 | 2.27× faster |
| copysign | 1,024 elements | 769.0 | 339.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,295.0 | 570.0 | 2.27× faster |
| copysign | 3 elements | 271.5 | 119.5 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| result type | 1,024 elements | 166.0 | 73.0 | 2.27× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| operator.xor | 3 elements | 269.1 | 118.0 | 2.28× faster |
| atleast 1d | 3 elements | 206.5 | 90.5 | 2.28× faster |
| integer floor divide | 1,024 elements, int64 | 1,186.5 | 519.8 | 2.28× faster |
| atleast 1d | 1,024 elements | 205.5 | 90.0 | 2.28× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 5,900.0 | 2.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| isfinite | 3 elements | 260.0 | 113.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 4,800.0 | 2.29× faster |
| power | 3 elements | 256.6 | 111.9 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 271.8 | 118.2 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 449.7 | 195.3 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 262.3 | 113.6 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,297.5 | 993.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,350.0 | 4,900.0 | 2.32× faster |
| Array method: prod | 3 elements | 441.0 | 189.5 | 2.33× faster |
| ceil | 3 elements | 223.5 | 95.8 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.negative | 3 elements, int64 | 233.3 | 99.7 | 2.34× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 260.0 | 2.35× faster |
| operator.left shift | 3 elements | 286.1 | 121.9 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,450.0 | 5,300.0 | 2.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,500.0 | 8,300.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| atleast 2d | 3 elements | 382.0 | 162.5 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 2,640.0 | 2.35× faster |
| abs | 3 elements | 217.1 | 92.2 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,500.0 | 2.36× faster |
| arccos | 1,024 elements | 4,304.5 | 1,827.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.4 | 120.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| atleast 2d | 1,024 elements | 383.0 | 162.0 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 993.0 | 420.0 | 2.36× faster |
| floor | 3 elements | 218.7 | 92.4 | 2.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| absolute | 3 elements | 218.8 | 92.3 | 2.37× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 350.0 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 218.5 | 91.8 | 2.38× faster |
| operator.divmod | 1,024 elements | 1,896.2 | 795.7 | 2.38× faster |
| integer operator.less | 3 elements, int64 | 284.0 | 119.1 | 2.38× faster |
| pow | 1,024 elements | 6,790.3 | 2,847.4 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,700.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 4,400.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,900.0 | 2.39× faster |
| vstack | 3 elements | 1,278.0 | 535.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 435.0 | 2.39× faster |
| logical not | 3 elements | 231.4 | 96.7 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,650.0 | 8,200.0 | 2.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 5,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 670.0 | 2.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,090.0 | 1,285.0 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 454.0 | 188.7 | 2.41× faster |
| integer absolute | 1,024 elements, int64 | 453.4 | 188.0 | 2.41× faster |
| divmod | 1,024 elements | 5,188.0 | 2,149.7 | 2.41× faster |
| unravel index | 3 elements | 513.0 | 212.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,800.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| fmin | 3 elements | 285.5 | 118.0 | 2.42× faster |
| integer operator.absolute | 3 elements, int64 | 242.6 | 100.1 | 2.42× faster |
| vstack | 1,024 elements | 1,722.5 | 710.5 | 2.42× faster |
| fmax | 3 elements | 288.5 | 119.0 | 2.42× faster |
| pow | 3 elements | 257.5 | 106.2 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| result type | 3 elements | 168.1 | 69.3 | 2.43× faster |
| shape | 1,024 elements | 182.0 | 75.0 | 2.43× faster |
| integer absolute | 3 elements, int64 | 232.8 | 95.9 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| unravel index | 1,024 elements | 1,798.0 | 740.0 | 2.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.0 | 1,160.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 535.0 | 220.0 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,000.0 | 2.43× faster |
| Array method: max | 3 elements | 360.4 | 148.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 5,200.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,500.0 | 2.44× faster |
| negative | 3 elements | 230.6 | 94.1 | 2.45× faster |
| bitwise not | 1,024 elements | 437.7 | 178.6 | 2.45× faster |
| searchsorted | 1,024 elements | 9,154.5 | 3,730.5 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| invert | 1,024 elements | 440.2 | 179.0 | 2.46× faster |
| log2 | 1,024 elements | 3,995.0 | 1,624.5 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 235.2 | 95.5 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 483.9 | 196.4 | 2.46× faster |
| operator.floordiv | 1,024 elements | 1,215.5 | 493.1 | 2.47× faster |
| bincount | 3 elements | 267.5 | 108.5 | 2.47× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| bitwise invert | 1,024 elements | 442.4 | 179.2 | 2.47× faster |
| Array method: min | 3 elements | 362.9 | 146.9 | 2.47× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 803.5 | 325.0 | 2.47× faster |
| integer divmod | 1,024 elements, int64 | 1,892.8 | 764.8 | 2.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,900.0 | 4,400.0 | 2.48× faster |
| integer operator.invert | 3 elements, int64 | 246.4 | 99.4 | 2.48× faster |
| integer abs | 3 elements, int64 | 237.8 | 95.9 | 2.48× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,107.5 | 4,479.0 | 2.48× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,815.0 | 3,150.0 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,350.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,450.0 | 3,000.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 240.2 | 96.5 | 2.49× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,250.0 | 4,900.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| power | 1,024 elements | 7,162.3 | 2,861.1 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,750.0 | 2.51× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,130.0 | 450.0 | 2.51× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,130.0 | 450.0 | 2.51× faster |
| diag | 32 elements | 977.5 | 389.0 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 97.2 | 2.52× faster |
| bool | scalar 1,024 | 195.0 | 77.5 | 2.52× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,095.0 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| subtract | 3 elements | 246.2 | 97.1 | 2.54× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,300.0 | 2,090.0 | 2.54× faster |
| add | 3 elements | 259.7 | 102.4 | 2.54× faster |
| Arguments: unique equal nan | 512 elements | 7,000.0 | 2,760.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,700.0 | 2.54× faster |
| frombuffer | 3 elements | 221.5 | 87.0 | 2.55× faster |
| arange | 3 elements | 306.3 | 120.2 | 2.55× faster |
| shape | 3 elements | 182.5 | 71.5 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,090.0 | 6,690.0 | 2.55× faster |
| frombuffer | 1,024 elements | 221.0 | 86.5 | 2.55× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| bool | scalar 3 | 199.5 | 78.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 239.1 | 93.3 | 2.56× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.0 | 113.5 | 2.56× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,180.0 | 460.0 | 2.57× faster |
| round.decimals | 3 elements | 1,615.5 | 629.5 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 451.4 | 175.4 | 2.57× faster |
| around.decimals | 3 elements | 1,589.5 | 616.0 | 2.58× faster |
| around.decimals | 1,024 elements | 2,219.0 | 859.5 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| array equiv | 1,024 elements | 1,322.5 | 511.5 | 2.59× faster |
| round.decimals | 1,024 elements | 2,240.5 | 866.0 | 2.59× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,630.0 | 630.0 | 2.59× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,140.0 | 440.0 | 2.59× faster |
| diag | 3 elements | 763.5 | 294.5 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,350.0 | 2.59× faster |
| array equal | 1,024 elements | 1,141.5 | 440.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| reshape | 3 elements | 538.0 | 206.5 | 2.61× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,701.5 | 4,489.5 | 2.61× faster |
| log | 1,024 elements | 3,762.5 | 1,442.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,125.0 | 1,580.0 | 2.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 480.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,225.0 | 2.63× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,164.9 | 2,720.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,250.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 690.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,600.0 | 2.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 825.0 | 2.65× faster |
| full | 1,024 elements | 744.0 | 280.0 | 2.66× faster |
| 3D vector addition | pre-existing rows | 267.5 | 100.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,850.0 | 4,450.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,950.0 | 730.0 | 2.67× faster |
| 2D vector negation | pre-existing rows | 247.9 | 92.7 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 810.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,800.0 | 4,400.0 | 2.68× faster |
| 2D vector addition | pre-existing rows | 265.8 | 99.1 | 2.68× faster |
| diagonal | 1 × 3 | 501.5 | 186.5 | 2.69× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,750.0 | 2.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 690.0 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.0 | 880.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 405.0 | 150.0 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 850.0 | 2.71× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| transpose | 16 × 64 | 327.5 | 120.5 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| sin out | 512 elements | 2,245.0 | 825.0 | 2.72× faster |
| logical xor | 1,024 elements | 853.6 | 313.6 | 2.72× faster |
| arctan2 | 1,024 elements | 8,384.0 | 3,075.9 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| transpose | 1 × 3 | 327.5 | 120.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,570.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,650.0 | 2.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 860.0 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 950.0 | 2.74× faster |
| sinh | 1,024 elements | 7,132.0 | 2,604.5 | 2.74× faster |
| Array method: any | 3 elements | 719.0 | 262.5 | 2.74× faster |
| Arguments: reshape copy | 8 × 3, float64 | 850.0 | 310.0 | 2.74× faster |
| diagonal | 32 × 32 | 511.5 | 186.5 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 4,300.0 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,175.0 | 1,520.0 | 2.75× faster |
| nonzero | 3 elements | 415.0 | 151.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| eye | 2 × 2 | 744.5 | 270.0 | 2.76× faster |
| multiply | 3 elements | 254.7 | 92.2 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 4,200.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| divmod | 3 elements | 554.8 | 199.4 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| frombuffer.offset | 1,024 elements | 410.5 | 147.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 3D vector subtraction | pre-existing rows | 269.7 | 96.3 | 2.80× faster |
| ones | 1,024 elements | 794.1 | 283.5 | 2.80× faster |
| count nonzero | 3 elements | 227.0 | 81.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 790.0 | 2.82× faster |
| outer | 1,024 elements | 6,448.5 | 2,282.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: sum | 512 × 3, float64 | 5,115.0 | 1,800.0 | 2.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| fmin.different | 3 elements | 250.5 | 88.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| eye | 32 × 32 | 1,061.5 | 371.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,150.0 | 2.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.1 | 92.5 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 263.6 | 91.2 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| full like | 1,024 elements | 898.5 | 309.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| normalize | 1,024 elements | 1,878.0 | 644.3 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,725.5 | 590.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| all | 1,024 elements | 1,322.4 | 452.1 | 2.93× faster |
| integer pow | 1,024 elements, int64 | 1,493.3 | 510.1 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 4,300.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 2,203.0 | 750.5 | 2.94× faster |
| stack | 1,024 elements | 1,837.3 | 625.8 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 469.9 | 160.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 412.2 | 140.3 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 570.0 | 2.94× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,940.0 | 1,000.0 | 2.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,550.0 | 2.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 350.0 | 2.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.6 | 454.1 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 770.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,850.0 | 5,000.0 | 2.97× faster |
| Arguments: std correction | 512 × 3, float64 | 14,780.0 | 4,960.0 | 2.98× faster |
| 2D vector subtraction | pre-existing rows | 266.4 | 89.4 | 2.98× faster |
| intp | scalar 1,024 | 229.5 | 77.0 | 2.98× faster |
| Arguments: interp period | 512 elements | 10,025.0 | 3,360.0 | 2.98× faster |
| int64 | scalar 3 | 227.0 | 76.0 | 2.99× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,633.3 | 545.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| squeeze | 1 × 3 | 243.0 | 81.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 265.0 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,115.0 | 700.0 | 3.02× faster |
| Output reuse: std | 512 × 3, float64 | 15,655.0 | 5,160.0 | 3.03× faster |
| Array method: sum | 1,024 elements | 510.9 | 168.3 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,000.0 | 3.04× faster |
| flip | 1,024 elements | 357.5 | 117.5 | 3.04× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,950.0 | 640.0 | 3.05× faster |
| integer remainder | 1,024 elements, int64 | 1,648.3 | 540.9 | 3.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,050.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,950.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 950.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,500.0 | 3.06× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| trace | 1 × 3 | 775.5 | 253.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 4,800.0 | 3.08× faster |
| array equal | 3 elements | 862.0 | 279.0 | 3.09× faster |
| sort | 3 elements, non-monotonic | 602.5 | 195.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| Array protocol: repr | 1,024 int64 elements | 17,574.0 | 5,679.8 | 3.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,575.4 | 509.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,100.0 | 3.12× faster |
| int64 | scalar 1,024 | 237.0 | 76.0 | 3.12× faster |
| frombuffer.offset | 3 elements | 415.5 | 133.0 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 480.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,950.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,850.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| random.randint | 1,024 elements | 8,807.0 | 2,802.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| count nonzero | 1,024 elements | 515.0 | 163.5 | 3.15× faster |
| array equiv | 3 elements | 1,173.5 | 372.5 | 3.15× faster |
| take | 1,024 elements | 1,409.5 | 446.5 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 700.0 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,150.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| fliplr | 1,024 elements | 279.0 | 88.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| trace | 32 × 32 | 816.5 | 256.0 | 3.19× faster |
| arange | 1,024 elements | 653.8 | 204.9 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| fliplr | 3 elements | 281.0 | 88.0 | 3.19× faster |
| stack | 3 elements | 1,310.9 | 410.3 | 3.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 479.6 | 149.7 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,250.0 | 700.0 | 3.21× faster |
| positive | 1,024 elements | 647.9 | 201.1 | 3.22× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.0 | 158.6 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 790.0 | 3.23× faster |
| flip | 3 elements | 376.5 | 116.5 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 470.0 | 3.23× faster |
| matmul | 3 elements | 475.2 | 146.7 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,240.0 | 690.0 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,950.0 | 4,900.0 | 3.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 515.2 | 158.2 | 3.26× faster |
| integer power | 1,024 elements, int64 | 1,572.6 | 482.8 | 3.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 950.0 | 3.26× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 370.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,065.0 | 630.0 | 3.28× faster |
| ix  | 1,024 elements | 1,669.1 | 509.1 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,050.0 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,000.0 | 3.29× faster |
| integer mod | 1,024 elements, int64 | 1,621.0 | 492.7 | 3.29× faster |
| 2D vector addition | indexed row, tuple as right operand | 519.6 | 157.7 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 300.0 | 3.30× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,710.0 | 4,760.0 | 3.30× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 500.8 | 151.5 | 3.31× faster |
| Array method: any | 1,024 elements | 895.5 | 270.5 | 3.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| 3D vector addition | indexed row, tuple as left operand | 532.1 | 160.6 | 3.31× faster |
| isneginf | 1,024 elements | 1,165.0 | 351.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 540.0 | 3.33× faster |
| ix  | 3 elements | 1,648.9 | 494.2 | 3.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,099.9 | 2,125.0 | 3.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 380.0 | 3.34× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.9 | 156.9 | 3.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| random.rand | 3 elements | 433.0 | 129.0 | 3.36× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,070.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,105.0 | 625.0 | 3.37× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 270.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.4 | 150.4 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.0 | 149.1 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.0 | 150.4 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,470.0 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,220.0 | 3.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: round | 512 × 3, float64 | 1,010.0 | 295.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 987.5 | 288.0 | 3.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 600.0 | 3.43× faster |
| flatnonzero | 3 elements | 759.5 | 221.0 | 3.44× faster |
| broadcast arrays | 3 elements | 990.0 | 288.0 | 3.44× faster |
| moveaxis | 1 × 3 | 2,138.5 | 622.0 | 3.44× faster |
| moveaxis | 16 × 64 | 2,117.0 | 615.5 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,100.0 | 900.0 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.6 | 151.7 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 6,240.0 | 1,810.0 | 3.45× faster |
| argmax | 1,024 elements | 1,062.5 | 308.0 | 3.45× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,600.0 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,100.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,713.5 | 495.5 | 3.46× faster |
| cumprod | 1,024 elements | 4,552.2 | 1,315.5 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 508.6 | 146.9 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 534.7 | 154.4 | 3.46× faster |
| diff | 1,024 elements | 1,714.5 | 495.0 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.9 | 151.2 | 3.46× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 521.4 | 150.4 | 3.47× faster |
| identity | 32 × 32 | 1,405.0 | 403.5 | 3.48× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 870.0 | 3.48× faster |
| Array method: sum | 3 elements | 366.9 | 105.1 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| remainder | 1,024 elements | 4,926.2 | 1,402.7 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 523.8 | 148.6 | 3.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,060.0 | 300.0 | 3.53× faster |
| log10 | 1,024 elements | 5,336.0 | 1,506.5 | 3.54× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| mod | 1,024 elements | 4,913.1 | 1,379.6 | 3.56× faster |
| diff | 3 elements | 1,404.0 | 394.0 | 3.56× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 210.0 | 3.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.0 | 149.7 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,835.0 | 510.0 | 3.60× faster |
| 2D vector addition | existing row, tuple as left operand | 432.2 | 120.1 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 1,310.0 | 3.60× faster |
| linalg.norm | 1,024 elements | 1,187.0 | 328.9 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,250.0 | 4,500.0 | 3.61× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.7 | 119.2 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| integer divide | 3 elements, int64 | 516.7 | 142.9 | 3.62× faster |
| vecdot | 3 elements | 405.0 | 112.0 | 3.62× faster |
| meshgrid | two 32-element vectors | 8,434.0 | 2,328.5 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 230.0 | 3.65× faster |
| integer true divide | 3 elements, int64 | 515.1 | 141.0 | 3.65× faster |
| linspace: dtype=bool | 512 samples | 3,585.0 | 980.0 | 3.66× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,197.0 | 4,693.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.6 | 112.7 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 460.0 | 124.6 | 3.69× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,985.0 | 1,890.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: ones like shape | 8 × 3, float64 | 925.0 | 250.0 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| deg2rad | 1,024 elements | 1,179.5 | 317.3 | 3.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| broadcast shapes | 3 elements | 936.5 | 250.5 | 3.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 575.0 | 3.74× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,060.0 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 426.6 | 113.9 | 3.75× faster |
| fromiter | 1,024 elements | 13,510.0 | 3,607.0 | 3.75× faster |
| take | 3 elements | 663.5 | 177.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| squared distance | 1,024 elements | 1,272.7 | 339.0 | 3.75× faster |
| 3D vector addition | existing row, tuple as left operand | 452.3 | 120.1 | 3.77× faster |
| ravel multi index | 3 elements | 637.5 | 169.0 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,885.0 | 1,560.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| ones like | 1,024 elements | 1,070.0 | 283.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,400.0 | 3.79× faster |
| where | 1,024 elements | 1,064.3 | 280.6 | 3.79× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 390.0 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.6 | 119.1 | 3.80× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.5 | 118.8 | 3.80× faster |
| 3D vector addition | existing row, tuple as right operand | 452.0 | 118.7 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| identity | 2 × 2 | 1,120.5 | 292.5 | 3.83× faster |
| rollaxis | 16 × 64 | 532.5 | 139.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: var | 512 × 3, float64 | 14,154.9 | 3,680.0 | 3.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,810.0 | 470.0 | 3.85× faster |
| broadcast shapes | 1,024 elements | 957.0 | 248.5 | 3.85× faster |
| 2D vector addition | existing row, tuple as right operand | 437.5 | 113.5 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,090.0 | 1,320.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| where | 3 elements | 511.9 | 132.6 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,115.0 | 1,320.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| integer operator.true divide | 3 elements, int64 | 565.6 | 145.3 | 3.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| radians | 1,024 elements | 1,180.0 | 302.6 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,786.5 | 458.0 | 3.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.8 | 114.7 | 3.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| rollaxis | 1 × 3 | 545.5 | 139.0 | 3.92× faster |
| hstack | 1,024 elements | 1,404.8 | 357.7 | 3.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 700.0 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 430.6 | 109.3 | 3.94× faster |
| matmul | 1,024 elements | 885.0 | 224.5 | 3.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 1,200.0 | 3.96× faster |
| Array method: all | 3 elements | 605.8 | 152.5 | 3.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.8 | 118.6 | 3.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 454.3 | 113.7 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,200.0 | 550.0 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 457.1 | 113.9 | 4.01× faster |
| integer divide | 1,024 elements, int64 | 1,200.7 | 299.1 | 4.01× faster |
| full like | 3 elements | 609.0 | 151.5 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.5 | 109.8 | 4.02× faster |
| Arguments: var correction | 512 × 3, float64 | 14,335.0 | 3,560.0 | 4.03× faster |
| integer true divide | 1,024 elements, int64 | 1,201.1 | 298.0 | 4.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,250.0 | 1,300.0 | 4.04× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,270.0 | 1,800.0 | 4.04× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,255.0 | 3,520.0 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.3 | 112.9 | 4.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,750.0 | 2,900.0 | 4.05× faster |
| degrees | 1,024 elements | 1,199.3 | 295.8 | 4.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 700.0 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 150.0 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 420.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| repeat | 1,024 elements | 1,967.5 | 480.0 | 4.10× faster |
| expand dims | 1,024 elements | 1,237.5 | 301.0 | 4.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 13,022.5 | 3,166.5 | 4.11× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,359.9 | 1,060.0 | 4.11× faster |
| rad2deg | 1,024 elements | 1,191.2 | 289.3 | 4.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,200.0 | 1,020.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,305.2 | 316.2 | 4.13× faster |
| clip | 1,024 elements | 1,629.5 | 394.6 | 4.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,350.0 | 4.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,035.0 | 970.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| linspace: endpoint=False | 512 samples | 2,845.0 | 680.0 | 4.18× faster |
| broadcast to | 1,024 elements | 1,659.5 | 395.5 | 4.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 839.9 | 200.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,803.0 | 14,706.5 | 4.20× faster |
| Output reuse: amax | 512 × 3, float64 | 8,920.0 | 2,120.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,470.0 | 6,970.0 | 4.23× faster |
| isposinf | 1,024 elements | 1,476.5 | 349.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,257.0 | 5,255.2 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,099.5 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| unique: return index | 512 elements | 8,770.0 | 2,060.0 | 4.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 540.0 | 4.26× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 190.0 | 4.26× faster |
| full | 3 elements | 504.0 | 118.0 | 4.27× faster |
| broadcast to | 3 elements | 1,706.0 | 399.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| expand dims | 3 elements | 1,296.5 | 302.5 | 4.29× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,825.0 | 890.0 | 4.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| ptp | 1,024 elements | 1,606.5 | 373.5 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,065.0 | 475.0 | 4.35× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,480.0 | 6,995.0 | 4.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,860.0 | 885.0 | 4.36× faster |
| cumsum | 1,024 elements | 4,439.0 | 1,015.5 | 4.37× faster |
| array split | 1,024 elements | 4,690.5 | 1,072.5 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,250.0 | 2,800.0 | 4.38× faster |
| Array protocol: iter | 1,024 int64 elements | 22,031.0 | 5,017.7 | 4.39× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,845.0 | 420.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 2,800.0 | 4.43× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,185.0 | 3,410.0 | 4.45× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| argwhere | 1,024 elements | 3,504.7 | 780.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 180.0 | 4.50× faster |
| meshgrid | two 3-element vectors | 7,315.5 | 1,619.0 | 4.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| split | 1,024 elements | 5,204.5 | 1,147.0 | 4.54× faster |
| Output reuse: prod | 512 × 3, float64 | 4,585.0 | 1,010.0 | 4.54× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,200.0 | 4.55× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,319.9 | 290.0 | 4.55× faster |
| hypot | 1,024 elements | 4,214.8 | 925.0 | 4.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,950.0 | 2,400.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| array split | 3 elements | 4,087.0 | 892.5 | 4.58× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 5,947.5 | 1,298.5 | 4.58× faster |
| repeat | 3 elements | 673.5 | 147.0 | 4.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,560.0 | 340.0 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,265.0 | 5,939.9 | 4.59× faster |
| distance | 1,024 elements | 1,730.6 | 376.5 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| Output reuse: stack | 512 × 3, float64 | 4,800.0 | 1,040.0 | 4.62× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 210.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| round | 1,024 elements | 865.4 | 187.0 | 4.63× faster |
| indices | 32 × 32 | 2,519.0 | 542.5 | 4.64× faster |
| around | 1,024 elements | 929.5 | 200.0 | 4.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,800.0 | 600.0 | 4.67× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,285.0 | 5,990.0 | 4.72× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 220.0 | 4.73× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,656.5 | 350.0 | 4.73× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 490.0 | 4.76× faster |
| interp | 3 elements | 576.0 | 121.0 | 4.76× faster |
| vecdot | 1,024 elements | 927.0 | 194.5 | 4.77× faster |
| 2D vector cross product | pre-existing rows | 345.9 | 72.5 | 4.77× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,800.5 | 6,874.0 | 4.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,435.0 | 510.0 | 4.77× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 480.0 | 4.79× faster |
| 3D vector dot product | pre-existing rows | 353.4 | 73.6 | 4.80× faster |
| dot | 3 elements | 354.8 | 73.8 | 4.81× faster |
| interp.unordered | 3 elements | 571.5 | 118.0 | 4.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D vector dot product | pre-existing rows | 357.0 | 72.9 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,020.0 | 1,020.0 | 4.92× faster |
| split | 3 elements | 4,817.5 | 977.5 | 4.93× faster |
| operator.matmul | 1,024 elements | 922.0 | 187.0 | 4.93× faster |
| Output reuse: take | 512 × 3, float64 | 2,075.0 | 420.0 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| dot | 1,024 elements | 784.0 | 157.8 | 4.97× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,810.0 | 4.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 150.0 | 5.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,700.0 | 940.0 | 5.00× faster |
| interp | 1,024 elements | 3,479.0 | 692.5 | 5.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,125.0 | 1,020.0 | 5.02× faster |
| prod | 1,024 elements | 2,249.0 | 447.0 | 5.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,650.0 | 2,300.0 | 5.07× faster |
| linalg.det | 32 × 32 | 6,215.7 | 1,224.4 | 5.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,830.0 | 360.0 | 5.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,000.0 | 980.0 | 5.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 500.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 360.0 | 5.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,475.0 | 670.0 | 5.19× faster |
| Array method: mean | 1,024 elements | 1,626.0 | 313.0 | 5.19× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 340.0 | 5.21× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 1,800.0 | 5.22× faster |
| bincount | 1,024 elements | 1,253.5 | 239.5 | 5.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 510.0 | 5.27× faster |
| array | 1,024 elements | 19,610.0 | 3,714.6 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,130.0 | 590.0 | 5.31× faster |
| amin | 1,024 elements | 1,041.3 | 196.0 | 5.31× faster |
| flatnonzero | 1,024 elements | 2,653.5 | 498.0 | 5.33× faster |
| amax | 1,024 elements | 1,047.5 | 196.5 | 5.33× faster |
| inner | 3 elements | 486.0 | 91.0 | 5.34× faster |
| inner | 1,024 elements | 932.0 | 174.5 | 5.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 290.0 | 5.38× faster |
| nonzero | 1,024 elements | 2,379.5 | 442.0 | 5.38× faster |
| determinant | 32 × 32 | 6,481.0 | 1,203.1 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector squared length | pre-existing rows | 393.2 | 72.3 | 5.44× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 254.9 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 550.0 | 5.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,695.5 | 1,224.0 | 5.47× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 190.0 | 5.47× faster |
| diagflat | 32 elements | 2,530.0 | 458.0 | 5.52× faster |
| squared length | 1,024 elements | 826.7 | 148.7 | 5.56× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,355.0 | 1,320.0 | 5.57× faster |
| hstack | 3 elements | 921.1 | 165.1 | 5.58× faster |
| Array method: mean | 3 elements | 1,403.5 | 251.5 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| 3D vector squared length | pre-existing rows | 390.8 | 69.9 | 5.59× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,612.5 | 6,355.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| ravel multi index | 1,024 elements | 3,810.5 | 676.5 | 5.63× faster |
| argmin | 1,024 elements | 1,054.5 | 187.0 | 5.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,840.0 | 2,970.0 | 5.67× faster |
| Arguments: unique options | 512 elements | 17,365.0 | 3,050.0 | 5.69× faster |
| Output reuse: isneginf | 8 × 3, float64 | 855.0 | 150.0 | 5.70× faster |
| Output reuse: amax | 8 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.0 | 520.0 | 5.73× faster |
| zeros like | 1,024 elements | 964.0 | 167.6 | 5.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,839.9 | 4,640.0 | 5.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,165.0 | 890.0 | 5.80× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| ones | 3 elements | 568.7 | 97.6 | 5.83× faster |
| intp | scalar 3 | 447.5 | 76.5 | 5.85× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,905.0 | 1,180.0 | 5.85× faster |
| Array protocol: contains | 1,024 int64 elements | 1,205.0 | 204.7 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,470.0 | 1,775.0 | 5.90× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,010.0 | 340.0 | 5.91× faster |
| operator.matmul | 3 elements | 597.5 | 101.0 | 5.92× faster |
| isclose | 1,024 elements | 10,525.0 | 1,775.0 | 5.93× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 450.0 | 5.93× faster |
| unique: return index | 8 elements | 2,795.0 | 470.0 | 5.95× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| Output reuse: amin | 512 × 3, float64 | 8,940.0 | 1,500.0 | 5.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,160.0 | 1,700.0 | 5.98× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,795.0 | 300.0 | 5.98× faster |
| squared length | 3 elements | 417.6 | 69.7 | 5.99× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,965.5 | 4,830.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 480.0 | 6.02× faster |
| Output reuse: any | 8 × 3, float64 | 1,325.0 | 220.0 | 6.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,210.0 | 1,685.0 | 6.06× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,365.0 | 225.0 | 6.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,290.0 | 1,200.0 | 6.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 1,100.0 | 6.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.0 | 470.0 | 6.15× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,248.5 | 203.0 | 6.15× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,445.0 | 2,490.0 | 6.20× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| round | 3 elements | 663.8 | 106.4 | 6.24× faster |
| argmax | 3 elements | 781.0 | 124.5 | 6.27× faster |
| around | 3 elements | 739.5 | 117.5 | 6.29× faster |
| argmin | 3 elements | 784.0 | 124.5 | 6.30× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| random.uniform | 3 elements | 1,159.0 | 183.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,750.0 | 6.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 600.0 | 6.42× faster |
| linspace | 1,024 elements | 3,108.4 | 483.7 | 6.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,100.0 | 6.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,590.0 | 4,270.0 | 6.46× faster |
| sum | 1,024 elements | 1,174.6 | 181.7 | 6.46× faster |
| diagflat | 3 elements | 2,301.5 | 355.5 | 6.47× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,799.9 | 4,250.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| linspace: dtype=int64 | 8 samples | 3,290.0 | 500.0 | 6.58× faster |
| ones like | 3 elements | 767.0 | 116.5 | 6.58× faster |
| linspace: dtype=float64 | 8 samples | 2,900.0 | 440.0 | 6.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,800.0 | 6.67× faster |
| outer | 3 elements | 1,125.0 | 168.5 | 6.68× faster |
| searchsorted | 3 elements | 651.0 | 97.5 | 6.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 1,000.0 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 260.0 | 6.81× faster |
| argsort | 3 elements, non-monotonic | 918.5 | 133.5 | 6.88× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,775.5 | 254.0 | 6.99× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 440.0 | 7.02× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| ptp | 3 elements | 1,386.5 | 196.0 | 7.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,065.0 | 150.0 | 7.10× faster |
| tile | 1,024 elements | 2,379.0 | 335.0 | 7.10× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 250.0 | 7.12× faster |
| allclose | 1,024 elements | 11,793.0 | 1,648.5 | 7.15× faster |
| Arguments: interp period | 8 elements | 5,819.9 | 810.0 | 7.19× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,830.5 | 254.5 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| isneginf | 3 elements | 821.5 | 114.0 | 7.21× faster |
| linspace: endpoint=False | 8 samples | 2,455.0 | 340.0 | 7.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.0 | 180.0 | 7.22× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,300.0 | 180.0 | 7.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.0 | 480.0 | 7.25× faster |
| any | 3 elements | 1,203.0 | 164.5 | 7.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,005.0 | 3,685.0 | 7.33× faster |
| zeros like | 3 elements | 687.8 | 93.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| linspace: retstep=True | 8 samples | 2,820.0 | 380.0 | 7.42× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,790.0 | 240.0 | 7.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,420.0 | 1,795.0 | 7.48× faster |
| prod | 3 elements | 975.0 | 129.0 | 7.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| cumsum | 3 elements | 1,052.0 | 138.0 | 7.62× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,505.0 | 3,460.0 | 7.66× faster |
| cumprod | 3 elements | 960.9 | 125.2 | 7.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 180.0 | 7.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,445.0 | 3,420.0 | 7.73× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,852.5 | 235.0 | 7.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,500.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 900.0 | 8.06× faster |
| 2D vector squared distance | pre-existing rows | 618.7 | 76.8 | 8.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,189.9 | 3,470.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 625.1 | 76.7 | 8.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,220.0 | 3,445.0 | 8.19× faster |
| interp.unordered | 1,024 elements | 42,476.5 | 5,127.0 | 8.28× faster |
| indices | 2 × 2 | 1,860.5 | 222.0 | 8.38× faster |
| amax | 3 elements | 905.1 | 107.9 | 8.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 750.0 | 8.40× faster |
| any | 1,024 elements | 1,395.0 | 165.5 | 8.43× faster |
| amin | 3 elements | 905.8 | 107.3 | 8.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| sum | 3 elements | 986.2 | 115.9 | 8.51× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,501.5 | 175.0 | 8.58× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,889.9 | 220.0 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| interp.periodic | 3 elements | 5,687.0 | 657.0 | 8.66× faster |
| mean | 1,024 elements | 1,900.0 | 217.0 | 8.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,620.0 | 185.0 | 8.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 210.0 | 8.76× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,960.0 | 220.0 | 8.91× faster |
| cross | 1,024 × 3 | 16,027.0 | 1,788.5 | 8.96× faster |
| squared distance | 3 elements | 652.6 | 72.8 | 8.96× faster |
| var | 1,024 elements | 5,640.5 | 626.5 | 9.00× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,511.0 | 167.5 | 9.02× faster |
| roll | 1,024 elements | 4,496.0 | 497.0 | 9.05× faster |
| clip | 3 elements | 1,310.7 | 144.1 | 9.10× faster |
| isposinf | 3 elements | 1,020.0 | 112.0 | 9.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,300.0 | 250.0 | 9.20× faster |
| std | 1,024 elements | 6,095.5 | 662.5 | 9.20× faster |
| fabs | 1,024 elements | 2,159.5 | 234.0 | 9.23× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 250.0 | 9.28× faster |
| linalg.norm | 3 elements | 748.6 | 80.1 | 9.35× faster |
| Output reuse: any | 512 × 3, float64 | 5,150.0 | 550.0 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 753.6 | 80.2 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 754.0 | 80.2 | 9.40× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,788.5 | 597.5 | 9.69× faster |
| all | 3 elements | 1,136.6 | 117.1 | 9.71× faster |
| sin | 1,024 elements | 3,963.7 | 403.4 | 9.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,360.0 | 1,250.0 | 9.89× faster |
| tan | 1,024 elements | 4,705.9 | 473.8 | 9.93× faster |
| 2D vector distance | pre-existing rows | 1,036.0 | 103.7 | 9.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 3D vector distance | pre-existing rows | 1,035.1 | 103.4 | 10.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,420.0 | 840.0 | 10.02× faster |
| Output reuse: mean | 8 × 3, float64 | 2,510.0 | 250.0 | 10.04× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,050.0 | 600.0 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,106.4 | 108.0 | 10.24× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,446.5 | 237.0 | 10.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| Output reuse: all | 512 × 3, float64 | 5,285.0 | 510.0 | 10.36× faster |
| cos | 1,024 elements | 4,424.8 | 424.3 | 10.43× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,788.5 | 1,866.5 | 10.60× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,788.5 | 167.0 | 10.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,249.9 | 480.0 | 10.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 190.0 | 11.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,779.9 | 250.0 | 11.12× faster |
| determinant | 3 × 3 | 1,467.3 | 131.4 | 11.17× faster |
| mean | 3 elements | 1,735.5 | 154.5 | 11.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| linalg.det | 3 × 3 | 1,469.2 | 130.4 | 11.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,970.0 | 1,669.0 | 11.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 270.0 | 11.37× faster |
| random.randint | 3 elements | 2,805.5 | 241.5 | 11.62× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,712.0 | 146.0 | 11.73× faster |
| Output reuse: std | 8 × 3, float64 | 5,535.0 | 470.0 | 11.78× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 94,812.6 | 7,924.0 | 11.97× faster |
| unique: return counts | 8 elements | 5,040.0 | 410.0 | 12.29× faster |
| linspace | 3 elements | 2,453.6 | 198.4 | 12.37× faster |
| nansum | 1,024 elements, finite/NaN | 4,376.5 | 353.5 | 12.38× faster |
| 3D vector normalization | pre-existing rows | 1,186.0 | 95.6 | 12.41× faster |
| normalize | 3 elements | 1,147.5 | 91.0 | 12.61× faster |
| argwhere | 3 elements | 1,527.4 | 118.4 | 12.90× faster |
| 2D vector normalization | pre-existing rows | 1,185.6 | 91.5 | 12.96× faster |
| roll | 3 elements | 4,341.5 | 325.0 | 13.36× faster |
| Arguments: unique equal nan | 8 elements | 5,245.0 | 390.0 | 13.45× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,885.0 | 660.0 | 13.46× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,029.9 | 2,280.0 | 13.61× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,145.0 | 2,135.0 | 13.65× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,551.0 | 4,200.0 | 13.70× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,470.0 | 2,150.0 | 13.71× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,260.0 | 600.0 | 13.77× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,395.0 | 390.0 | 13.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,470.0 | 1,960.0 | 14.02× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,740.0 | 400.0 | 14.35× faster |
| tile | 3 elements | 2,068.5 | 144.0 | 14.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,360.0 | 2,030.0 | 14.46× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,320.0 | 2,020.0 | 14.51× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,810.0 | 2,240.0 | 14.65× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,120.0 | 550.0 | 14.76× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,025.0 | 1,960.0 | 14.81× faster |
| Arguments: unique options | 8 elements | 8,855.0 | 590.0 | 15.01× faster |
| Arguments: var correction | 8 × 3, float64 | 5,620.0 | 370.0 | 15.19× faster |
| Array protocol: contains | 3 int64 elements | 1,088.8 | 68.1 | 15.99× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,940.0 | 370.0 | 16.05× faster |
| nanmax | 3 elements, finite/NaN | 1,827.0 | 113.5 | 16.10× faster |
| Arguments: std correction | 8 × 3, float64 | 5,960.0 | 360.0 | 16.56× faster |
| unique | 1,024 elements | 8,165.0 | 489.1 | 16.69× faster |
| nanmin | 3 elements, finite/NaN | 1,862.5 | 111.0 | 16.78× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,630.0 | 325.0 | 17.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 920.0 | 17.61× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,873.5 | 161.0 | 17.85× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,220.0 | 1,520.0 | 17.91× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,189.9 | 1,450.0 | 18.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,324.9 | 1,450.0 | 18.84× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,975.0 | 1,410.0 | 19.13× faster |
| nansum | 3 elements, finite/NaN | 2,301.5 | 110.0 | 20.92× faster |
| unique | 3 elements | 4,900.0 | 224.0 | 21.88× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,670.0 | 720.0 | 27.32× faster |
| unique: axis=0, return index | 8 × 2 | 15,950.0 | 525.0 | 30.38× faster |
| unique: axis=0, return counts | 512 × 2 | 140,579.8 | 4,530.0 | 31.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,139.9 | 730.0 | 31.70× faster |
| unique: axis=0, return counts | 8 × 2 | 18,225.0 | 570.0 | 31.97× faster |
| isclose | 3 elements | 8,514.5 | 265.5 | 32.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,725.0 | 4,610.0 | 33.13× faster |
| std | 3 elements | 5,219.0 | 155.5 | 33.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,564.8 | 5,320.0 | 35.07× faster |
| unique: axis=0, return index | 512 × 2 | 139,129.9 | 3,870.0 | 35.95× faster |
| var | 3 elements | 4,924.5 | 121.0 | 40.70× faster |
| allclose | 3 elements | 9,456.0 | 152.5 | 62.01× faster |
| 3D vector cross product | pre-existing rows | 11,093.0 | 93.8 | 118.26× faster |
| cross | 3 elements | 11,231.5 | 93.2 | 120.51× faster |
| Array protocol: repr | 3 int64 elements | 13,685.0 | 110.2 | 124.18× faster |
| coplanar | 4 points | 13,852.5 | 54.0 | 256.53× faster |
| coplanar | 1,024 points | 724,509.3 | 1,036.0 | 699.33× faster |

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
