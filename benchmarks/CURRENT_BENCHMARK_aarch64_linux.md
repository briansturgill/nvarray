# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:29 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.25× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 68.0 | 71.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 71.0 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 128.2 | 133.3 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 69.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 68.5 | 69.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.6 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.6 | 53.6 | same speed |
| Array method: tobytes | 1,024 elements | 211.7 | 203.2 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,966.1 | 86,070.6 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,417.1 | 15,453.1 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: transpose | 3 elements | 176.5 | 160.5 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,638.5 | 68,673.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 102.0 | 92.6 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 282.1 | 254.3 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,290.4 | 50,811.8 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,426.6 | 1,259.8 | 1.13× faster |
| Array method: reshape | 1,024 elements | 169.3 | 148.9 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,396.5 | 63,810.9 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.0 | 188.5 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.5 | 127.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,287.7 | 1,073.6 | 1.20× faster |
| zeros | 1,024 elements | 200.9 | 166.6 | 1.21× faster |
| Array method: transpose | 1,024 elements | 190.0 | 157.5 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: ravel | 3 elements | 113.3 | 91.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 119.7 | 95.0 | 1.26× faster |
| Arguments: astype copy | 8 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 700.0 | 1.29× faster |
| empty | 1,024 elements | 151.1 | 115.8 | 1.30× faster |
| nvarray | 3 elements | 135.0 | 101.3 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 176.4 | 128.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 610.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,800.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,780.1 | 9,890.1 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,770.1 | 9,835.1 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.1 | 9,890.1 | 1.42× faster |
| random.seed | seed value | 1,349.0 | 952.0 | 1.42× faster |
| empty | 3 elements | 125.9 | 88.3 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| arcsin | 1,024 elements | 4,057.0 | 2,834.5 | 1.43× faster |
| nvarray | 1,024 elements | 216.1 | 149.9 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| multiply | 1,024 elements | 441.6 | 300.5 | 1.47× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 265.0 | 1.47× faster |
| array | 3 elements | 228.6 | 153.8 | 1.49× faster |
| zeros | 3 elements | 136.2 | 91.1 | 1.50× faster |
| integer operator.subtract | 1,024 elements, int64 | 486.7 | 324.6 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.5 | 500.0 | 1.50× faster |
| sqrt | 1,024 elements | 605.1 | 401.5 | 1.51× faster |
| float64 | scalar 1,024 | 130.5 | 86.5 | 1.51× faster |
| float64 | scalar 3 | 130.5 | 86.0 | 1.52× faster |
| greater | 1,024 elements | 409.2 | 269.5 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,818.1 | 1,844.1 | 1.53× faster |
| random.rand | 1,024 elements | 3,756.0 | 2,456.0 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 464.7 | 303.8 | 1.53× faster |
| iterable | 3 elements | 111.0 | 72.5 | 1.53× faster |
| mod | 3 elements | 251.4 | 163.5 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| remainder | 3 elements | 253.9 | 165.0 | 1.54× faster |
| iterable | 1,024 elements | 111.0 | 72.0 | 1.54× faster |
| arctan | 1,024 elements | 3,407.0 | 2,200.5 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 422.3 | 271.6 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| Array method: copy | 3 elements | 170.5 | 109.6 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 420.5 | 269.7 | 1.56× faster |
| integer less | 1,024 elements, int64 | 438.9 | 280.1 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,200.1 | 3,950.1 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 424.2 | 269.8 | 1.57× faster |
| bitwise and | 1,024 elements | 473.6 | 300.5 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 3,315.0 | 1.59× faster |
| Array method: flatten | 3 elements | 174.1 | 109.1 | 1.60× faster |
| Array method: copy | 1,024 elements | 323.1 | 202.2 | 1.60× faster |
| equal | 1,024 elements | 409.9 | 256.5 | 1.60× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.1 | 4,090.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| less equal | 1,024 elements | 409.3 | 255.8 | 1.60× faster |
| less | 1,024 elements | 409.0 | 255.4 | 1.60× faster |
| deg2rad | 3 elements | 223.1 | 139.3 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 437.4 | 272.9 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 9,200.0 | 1.60× faster |
| Array method: flatten | 1,024 elements | 326.1 | 202.4 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 422.5 | 261.6 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.5 | 650.0 | 1.62× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,865.2 | 2,992.3 | 1.63× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,565.0 | 4,650.1 | 1.63× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,240.1 | 3,830.0 | 1.63× faster |
| radians | 3 elements | 224.6 | 137.7 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 613.3 | 375.7 | 1.63× faster |
| greater equal | 1,024 elements | 418.9 | 256.6 | 1.63× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 444.4 | 270.8 | 1.64× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| bitwise xor | 1,024 elements | 504.7 | 307.0 | 1.64× faster |
| indices | 32 × 32 | 2,407.0 | 1,464.0 | 1.64× faster |
| Array method: all | 1,024 elements | 801.6 | 487.5 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.5 | 1.65× faster |
| Output reuse: multiply | 512 × 3, float64 | 675.1 | 410.0 | 1.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 600.0 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 345.0 | 1.65× faster |
| fmin | 1,024 elements | 482.5 | 292.0 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 430.0 | 259.8 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,235.0 | 3,160.0 | 1.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| fmax | 1,024 elements | 477.0 | 286.5 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 451.2 | 269.8 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,225.0 | 730.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 456.2 | 271.8 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 661.9 | 394.2 | 1.68× faster |
| isnan | 1,024 elements | 364.0 | 216.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| operator.xor | 1,024 elements | 490.1 | 289.7 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| bincount | 3 elements | 250.0 | 147.5 | 1.69× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| integer maximum | 1,024 elements, int64 | 446.7 | 263.4 | 1.70× faster |
| isinf | 1,024 elements | 365.5 | 214.5 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 524.0 | 306.2 | 1.71× faster |
| bitwise or | 1,024 elements | 525.5 | 306.9 | 1.71× faster |
| integer not equal | 1,024 elements, int64 | 469.9 | 274.2 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 499.5 | 290.4 | 1.72× faster |
| arcsinh | 1,024 elements | 6,882.0 | 3,993.0 | 1.72× faster |
| floor divide | 3 elements | 252.7 | 146.6 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,623.6 | 1,506.2 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,482.0 | 2,561.3 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| fmin.different | 1,024 elements | 443.0 | 253.0 | 1.75× faster |
| not equal | 1,024 elements | 470.1 | 268.4 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 485.0 | 1.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| divide | 1,024 elements | 460.8 | 262.1 | 1.76× faster |
| true divide | 3 elements | 242.0 | 137.5 | 1.76× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,975.0 | 1,120.0 | 1.76× faster |
| trunc | 3 elements | 243.5 | 138.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 340.0 | 1.76× faster |
| degrees | 3 elements | 222.6 | 126.1 | 1.77× faster |
| rad2deg | 3 elements | 223.1 | 126.3 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| logical and | 1,024 elements | 756.4 | 426.5 | 1.77× faster |
| fabs | 3 elements | 234.5 | 132.0 | 1.78× faster |
| logical or | 1,024 elements | 749.3 | 421.6 | 1.78× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| true divide | 1,024 elements | 462.2 | 257.8 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,400.0 | 1.80× faster |
| integer add | 3 elements, int64 | 261.6 | 145.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| sin out | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| subtract | 1,024 elements | 436.6 | 241.8 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| integer operator.not equal | 1,024 elements, int64 | 493.0 | 272.6 | 1.81× faster |
| integer multiply | 3 elements, int64 | 242.7 | 134.1 | 1.81× faster |
| isfinite | 1,024 elements | 354.0 | 195.5 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| divide | 3 elements | 250.0 | 137.7 | 1.82× faster |
| trunc | 1,024 elements | 395.0 | 217.5 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,400.0 | 770.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place power | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| operator.divmod | 3 elements | 568.8 | 312.6 | 1.82× faster |
| Output reuse: trunc | 512 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.5 | 126.8 | 1.83× faster |
| integer subtract | 3 elements, int64 | 243.8 | 133.5 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,050.0 | 5,500.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,020.0 | 1.83× faster |
| ndim | 3 elements | 159.5 | 87.0 | 1.83× faster |
| ndim | 1,024 elements | 159.0 | 86.5 | 1.84× faster |
| fmin | 3 elements | 284.0 | 154.0 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 980.0 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| concatenate | 1,024 elements | 692.0 | 373.5 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 1,214.0 | 654.6 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| arcsinh | 3 elements | 255.5 | 137.5 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 215.0 | 1.86× faster |
| integer divmod | 3 elements, int64 | 551.3 | 296.3 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,050.5 | 5,400.0 | 1.86× faster |
| arctan2 | 3 elements | 262.2 | 140.8 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,110.0 | 5,960.1 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 1,205.2 | 646.1 | 1.87× faster |
| Output reuse: floor | 512 × 3, float64 | 505.0 | 270.0 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| fmax | 3 elements | 288.0 | 153.5 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| log1p | 3 elements | 248.5 | 132.0 | 1.88× faster |
| random.uniform | 1,024 elements | 4,719.5 | 2,506.5 | 1.88× faster |
| Array method: astype | 3 elements | 222.3 | 118.0 | 1.88× faster |
| signbit | 1,024 elements | 336.5 | 178.5 | 1.89× faster |
| logical xor | 3 elements | 247.9 | 131.3 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| empty like | 3 elements | 207.0 | 109.5 | 1.89× faster |
| unique: return counts | 512 elements | 7,220.1 | 3,810.0 | 1.90× faster |
| sinh | 3 elements | 260.0 | 137.0 | 1.90× faster |
| integer floor divide | 3 elements, int64 | 242.2 | 127.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| integer minimum | 1,024 elements, int64 | 458.6 | 241.2 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,226.2 | 643.4 | 1.91× faster |
| Output reuse: tan | 512 × 3, float64 | 6,140.0 | 3,220.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| logical not | 1,024 elements | 681.4 | 355.7 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.0 | 670.0 | 1.92× faster |
| exp | 1,024 elements | 3,204.0 | 1,668.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 260.0 | 1.92× faster |
| logical or | 3 elements | 254.1 | 132.1 | 1.92× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 5,100.0 | 1.93× faster |
| integer power | 3 elements, int64 | 256.9 | 133.0 | 1.93× faster |
| integer pow | 3 elements, int64 | 246.1 | 127.4 | 1.93× faster |
| Array method: max | 1,024 elements | 457.4 | 236.6 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| fromiter | 3 elements | 432.5 | 223.0 | 1.94× faster |
| integer operator.add | 3 elements, int64 | 282.2 | 145.5 | 1.94× faster |
| Output reuse: exp | 8 × 3, float64 | 350.1 | 180.0 | 1.95× faster |
| arcsin | 3 elements | 240.5 | 123.5 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 210.0 | 1.95× faster |
| integer negative | 1,024 elements, int64 | 393.3 | 201.4 | 1.95× faster |
| maximum | 1,024 elements | 436.7 | 223.6 | 1.95× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 880.0 | 450.0 | 1.96× faster |
| Array protocol: pickle | 3 int64 elements | 3,903.8 | 1,990.8 | 1.96× faster |
| Array method: min | 1,024 elements | 461.8 | 235.1 | 1.96× faster |
| abs | 1,024 elements | 377.8 | 192.3 | 1.96× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,690.0 | 860.0 | 1.97× faster |
| rint | 1,024 elements | 407.0 | 207.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| expm1 | 3 elements | 242.5 | 123.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,205.0 | 610.0 | 1.98× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.1 | 2,455.1 | 1.98× faster |
| integer operator.negative | 1,024 elements, int64 | 400.5 | 201.8 | 1.98× faster |
| minimum | 1,024 elements | 439.2 | 221.2 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.0 | 760.0 | 1.99× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 775.0 | 390.0 | 1.99× faster |
| hypot | 3 elements | 245.7 | 123.6 | 1.99× faster |
| rint | 3 elements | 251.5 | 126.5 | 1.99× faster |
| log10 | 3 elements | 250.0 | 125.5 | 1.99× faster |
| log1p | 1,024 elements | 4,960.0 | 2,484.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.5 | 400.0 | 2.00× faster |
| 3D vector component-wise division | pre-existing rows | 267.6 | 133.7 | 2.00× faster |
| expm1 | 1,024 elements | 3,841.5 | 1,912.0 | 2.01× faster |
| bitwise or | 3 elements | 263.6 | 131.1 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 265.6 | 132.0 | 2.01× faster |
| log2 | 3 elements | 240.5 | 119.5 | 2.01× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 785.0 | 390.0 | 2.01× faster |
| square | 1,024 elements | 391.5 | 194.5 | 2.01× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 260.0 | 2.02× faster |
| copy | 1,024 elements | 479.5 | 237.0 | 2.02× faster |
| logical and | 3 elements | 247.7 | 122.4 | 2.02× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,310.0 | 1,140.0 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 367.0 | 181.0 | 2.03× faster |
| arctan | 3 elements | 242.5 | 119.5 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| left shift | 3 elements | 255.1 | 125.7 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Output reuse: fmax | 512 × 3, float64 | 895.1 | 440.0 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| integer operator.multiply | 3 elements, int64 | 274.1 | 134.7 | 2.03× faster |
| Output reuse: invert | 512 × 3, int64 | 570.1 | 280.0 | 2.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.1 | 275.0 | 2.04× faster |
| absolute | 1,024 elements | 397.2 | 194.8 | 2.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 500.0 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.1 | 435.0 | 2.05× faster |
| tan | 3 elements | 228.7 | 111.7 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 720.0 | 2.06× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| exp | 3 elements | 243.5 | 118.0 | 2.06× faster |
| integer minimum | 3 elements, int64 | 244.4 | 118.4 | 2.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| right shift | 3 elements | 258.7 | 125.3 | 2.06× faster |
| add | 1,024 elements | 457.9 | 221.7 | 2.07× faster |
| integer maximum | 3 elements, int64 | 258.0 | 124.9 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| floor | 1,024 elements | 381.8 | 184.4 | 2.07× faster |
| Array method: astype | 1,024 elements | 451.3 | 217.9 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| sin | 3 elements | 227.8 | 109.5 | 2.08× faster |
| integer operator.subtract | 3 elements, int64 | 269.9 | 129.7 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| bitwise invert | 3 elements | 220.4 | 105.6 | 2.09× faster |
| minimum | 3 elements | 246.6 | 118.1 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.9 | 130.5 | 2.09× faster |
| integer mod | 3 elements, int64 | 243.1 | 116.2 | 2.09× faster |
| fmin.different | 3 elements | 252.5 | 120.5 | 2.10× faster |
| Output reuse: less | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,760.0 | 3,700.0 | 2.10× faster |
| arccos | 3 elements | 227.8 | 108.5 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 500.0 | 2.10× faster |
| log | 3 elements | 250.0 | 119.0 | 2.10× faster |
| integer less | 3 elements, int64 | 260.4 | 123.8 | 2.10× faster |
| concatenate | 3 elements | 390.5 | 185.5 | 2.11× faster |
| negative | 1,024 elements | 405.4 | 192.3 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| bitwise and | 3 elements | 258.5 | 122.4 | 2.11× faster |
| integer greater | 3 elements, int64 | 253.5 | 120.0 | 2.11× faster |
| sign | 3 elements | 227.0 | 107.3 | 2.12× faster |
| integer remainder | 3 elements, int64 | 248.9 | 117.6 | 2.12× faster |
| ceil | 1,024 elements | 377.1 | 178.1 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| size | 3 elements | 196.0 | 92.5 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 269.7 | 126.8 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 150.0 | 2.13× faster |
| integer positive | 3 elements, int64 | 232.1 | 108.6 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| not equal | 3 elements | 250.3 | 116.7 | 2.14× faster |
| greater equal | 3 elements | 263.4 | 122.6 | 2.15× faster |
| equal | 3 elements | 249.6 | 116.1 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| positive | 3 elements | 224.9 | 104.3 | 2.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer less equal | 3 elements, int64 | 264.2 | 122.4 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,000.0 | 2.16× faster |
| left shift | 1,024 elements | 513.6 | 237.7 | 2.16× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 108.0 | 2.16× faster |
| size | 1,024 elements | 198.0 | 91.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| sign | 1,024 elements | 750.0 | 345.6 | 2.17× faster |
| empty like | 1,024 elements | 234.5 | 108.0 | 2.17× faster |
| bitwise xor | 3 elements | 261.9 | 120.3 | 2.18× faster |
| integer negative | 3 elements, int64 | 233.6 | 107.3 | 2.18× faster |
| integer equal | 3 elements, int64 | 265.0 | 121.7 | 2.18× faster |
| integer not equal | 3 elements, int64 | 262.0 | 120.3 | 2.18× faster |
| Output reuse: trunc | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| Output reuse: signbit | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| frombuffer.writable | 1,024 elements | 185.5 | 85.0 | 2.18× faster |
| interp.periodic | 1,024 elements | 25,007.7 | 11,457.6 | 2.18× faster |
| operator.right shift | 3 elements | 269.4 | 123.4 | 2.18× faster |
| isscalar | 1,024 elements | 562.5 | 257.5 | 2.18× faster |
| cos | 3 elements | 246.2 | 112.7 | 2.18× faster |
| less equal | 3 elements | 251.5 | 115.1 | 2.19× faster |
| maximum | 3 elements | 254.8 | 116.6 | 2.19× faster |
| integer operator.less equal | 3 elements, int64 | 265.9 | 121.4 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| less | 3 elements | 250.5 | 114.3 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| right shift | 1,024 elements | 587.1 | 267.8 | 2.19× faster |
| greater | 3 elements | 252.2 | 115.0 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.1 | 121.3 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 256.8 | 117.0 | 2.19× faster |
| operator.floordiv | 3 elements | 278.1 | 126.7 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,160.1 | 2,800.0 | 2.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 490.0 | 2.20× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.1 | 4,840.1 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 453.8 | 205.3 | 2.21× faster |
| bitwise not | 3 elements | 222.0 | 100.4 | 2.21× faster |
| integer operator.add | 1,024 elements, int64 | 503.4 | 227.6 | 2.21× faster |
| isscalar | 3 elements | 568.5 | 257.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| frombuffer.writable | 3 elements | 188.5 | 85.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| operator.xor | 3 elements | 269.5 | 120.9 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| operator.left shift | 3 elements | 277.1 | 124.2 | 2.23× faster |
| square | 3 elements | 240.0 | 107.5 | 2.23× faster |
| isinf | 3 elements | 239.0 | 107.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,750.0 | 4,800.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| atleast 1d | 1,024 elements | 205.0 | 91.5 | 2.24× faster |
| Output reuse: not equal | 512 × 3, float64 | 695.1 | 310.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| copy | 3 elements | 309.0 | 137.5 | 2.25× faster |
| 2D vector unary plus | pre-existing rows | 236.8 | 105.3 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 4,800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| signbit | 3 elements | 242.0 | 107.5 | 2.25× faster |
| copysign | 1,024 elements | 742.0 | 329.5 | 2.25× faster |
| operator.divmod | 1,024 elements | 1,902.4 | 844.5 | 2.25× faster |
| operator.right shift | 1,024 elements | 568.1 | 252.1 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 5,900.0 | 2.25× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 190.0 | 2.26× faster |
| isnan | 3 elements | 244.5 | 108.0 | 2.26× faster |
| integer absolute | 3 elements, int64 | 223.0 | 98.4 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 4,800.0 | 2.27× faster |
| isfinite | 3 elements | 243.0 | 107.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 279.7 | 123.1 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| column stack | 1,024 elements | 1,798.0 | 791.0 | 2.27× faster |
| integer abs | 3 elements, int64 | 233.4 | 102.6 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 262.4 | 115.3 | 2.28× faster |
| integer operator.equal | 3 elements, int64 | 264.8 | 116.3 | 2.28× faster |
| invert | 3 elements | 228.7 | 100.4 | 2.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.5 | 1,600.0 | 2.28× faster |
| hypot | 1,024 elements | 4,227.0 | 1,852.3 | 2.28× faster |
| logical not | 3 elements | 225.9 | 98.9 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 267.6 | 117.0 | 2.29× faster |
| sqrt | 3 elements | 218.0 | 95.3 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 281.1 | 122.8 | 2.29× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,035.0 | 450.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| atleast 1d | 3 elements | 210.5 | 91.5 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.greater | 3 elements, int64 | 281.2 | 121.8 | 2.31× faster |
| operator.left shift | 1,024 elements | 545.5 | 236.2 | 2.31× faster |
| negative | 3 elements | 224.3 | 97.0 | 2.31× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.1 | 1,020.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| result type | 3 elements | 167.6 | 72.3 | 2.32× faster |
| integer add | 1,024 elements, int64 | 502.3 | 216.4 | 2.32× faster |
| Output reuse: fabs | 8 × 3, float64 | 325.0 | 140.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 550.0 | 2.33× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.1 | 2,490.1 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 218.0 | 93.3 | 2.34× faster |
| arange | 3 elements | 272.9 | 116.7 | 2.34× faster |
| 3D vector unary plus | pre-existing rows | 246.6 | 105.4 | 2.34× faster |
| copysign | 3 elements | 273.5 | 116.5 | 2.35× faster |
| pow | 1,024 elements | 6,829.0 | 2,903.0 | 2.35× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 471.8 | 199.4 | 2.37× faster |
| Output reuse: vecdot | 8 × 3, float64 | 710.0 | 300.0 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| absolute | 3 elements | 224.7 | 94.8 | 2.37× faster |
| integer abs | 1,024 elements, int64 | 457.6 | 192.5 | 2.38× faster |
| arccos | 1,024 elements | 4,338.1 | 1,824.3 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Array method: max | 3 elements | 364.5 | 152.7 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 3D vector negation | pre-existing rows | 237.8 | 99.5 | 2.39× faster |
| power | 1,024 elements | 6,836.5 | 2,859.6 | 2.39× faster |
| atleast 2d | 1,024 elements | 372.5 | 155.5 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| result type | 1,024 elements | 165.1 | 68.7 | 2.40× faster |
| bitwise invert | 1,024 elements | 451.6 | 187.9 | 2.40× faster |
| integer operator.positive | 3 elements, int64 | 256.3 | 106.4 | 2.41× faster |
| integer divmod | 1,024 elements, int64 | 1,926.1 | 798.2 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 238.6 | 98.7 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 640.0 | 2.42× faster |
| integer operator.invert | 3 elements, int64 | 240.3 | 99.2 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 470.0 | 2.43× faster |
| vstack | 1,024 elements | 1,613.5 | 664.5 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 241.5 | 99.2 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,600.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,150.0 | 2.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,270.6 | 521.1 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| 2D vector negation | pre-existing rows | 239.4 | 97.9 | 2.45× faster |
| ceil | 3 elements | 224.0 | 91.6 | 2.45× faster |
| Output reuse: fmax | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| atleast 2d | 3 elements | 383.5 | 156.5 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,550.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 466.5 | 190.2 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| reshape | 1,024 elements | 502.0 | 204.5 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 502.1 | 204.4 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,600.0 | 2.46× faster |
| bitwise not | 1,024 elements | 462.7 | 188.3 | 2.46× faster |
| integer operator.absolute | 3 elements, int64 | 246.6 | 100.3 | 2.46× faster |
| floor | 3 elements | 225.5 | 91.7 | 2.46× faster |
| Array method: min | 3 elements | 360.5 | 146.3 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,400.0 | 2.46× faster |
| searchsorted | 1,024 elements | 9,159.1 | 3,715.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.5 | 2.47× faster |
| abs | 3 elements | 234.5 | 94.9 | 2.47× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,660.1 | 4,715.1 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| invert | 1,024 elements | 460.8 | 185.7 | 2.48× faster |
| Array method: prod | 3 elements | 435.0 | 175.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,950.5 | 4,000.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,100.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.5 | 4,100.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,535.1 | 1,420.0 | 2.49× faster |
| bool | scalar 1,024 | 193.0 | 77.5 | 2.49× faster |
| bool | scalar 3 | 194.5 | 78.0 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 479.8 | 192.3 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 400.5 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,796.5 | 718.5 | 2.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,680.0 | 670.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,785.1 | 2,700.0 | 2.51× faster |
| operator.floordiv | 1,024 elements | 1,231.6 | 489.3 | 2.52× faster |
| pow | 3 elements | 273.9 | 108.8 | 2.52× faster |
| add | 3 elements | 245.9 | 97.6 | 2.52× faster |
| diag | 32 elements | 949.5 | 376.5 | 2.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| divmod | 1,024 elements | 5,492.2 | 2,166.3 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.5 | 1,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| power | 3 elements | 274.8 | 108.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| shape | 3 elements | 182.0 | 71.5 | 2.55× faster |
| shape | 1,024 elements | 183.5 | 72.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,100.5 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,075.0 | 1,200.0 | 2.56× faster |
| around.decimals | 3 elements | 1,608.0 | 627.5 | 2.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 7,800.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,335.1 | 1,690.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.0 | 2,890.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 6,940.0 | 2,680.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 3,900.0 | 2.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| array equiv | 1,024 elements | 1,263.0 | 486.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| log2 | 1,024 elements | 3,649.5 | 1,403.0 | 2.60× faster |
| around.decimals | 1,024 elements | 2,171.5 | 832.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.5 | 900.0 | 2.61× faster |
| array equal | 1,024 elements | 1,068.5 | 409.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: copysign | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 500.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,700.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,100.0 | 3,850.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.5 | 800.0 | 2.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.1 | 870.0 | 2.63× faster |
| unravel index | 3 elements | 518.0 | 196.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.0 | 4,000.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,550.5 | 4,000.0 | 2.64× faster |
| log | 1,024 elements | 3,647.0 | 1,382.5 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,350.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.5 | 1,700.0 | 2.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 860.0 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.5 | 1,300.0 | 2.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,565.0 | 2,095.0 | 2.66× faster |
| sinh | 1,024 elements | 6,416.5 | 2,415.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,700.0 | 2.66× faster |
| multiply | 3 elements | 258.5 | 97.0 | 2.66× faster |
| ones | 1,024 elements | 776.6 | 291.4 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.1 | 6,390.0 | 2.67× faster |
| round.decimals | 1,024 elements | 2,211.0 | 829.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,150.0 | 4,550.0 | 2.67× faster |
| full | 1,024 elements | 716.5 | 268.0 | 2.67× faster |
| Output reuse: log | 512 × 3, float64 | 5,575.0 | 2,080.1 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,800.0 | 4,400.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.5 | 1,300.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 720.0 | 2.69× faster |
| nonzero | 3 elements | 411.0 | 152.5 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,575.1 | 955.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.1 | 1,460.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,945.0 | 720.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,450.0 | 4,600.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,200.0 | 2.71× faster |
| column stack | 3 elements | 1,179.0 | 435.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,400.0 | 2.71× faster |
| vstack | 3 elements | 1,247.5 | 459.5 | 2.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 460.0 | 2.72× faster |
| subtract | 3 elements | 256.1 | 94.2 | 2.72× faster |
| round.decimals | 3 elements | 1,722.5 | 633.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,750.0 | 3,200.0 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,050.0 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 850.1 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,300.0 | 2.74× faster |
| divmod | 3 elements | 576.9 | 210.1 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,010.0 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,120.1 | 770.0 | 2.75× faster |
| outer | 1,024 elements | 6,372.5 | 2,308.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,600.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.5 | 4,200.0 | 2.76× faster |
| Output reuse: right shift | 512 × 3, int64 | 775.0 | 280.0 | 2.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.5 | 1,800.0 | 2.78× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: sin | 512 × 3, float64 | 6,190.1 | 2,220.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,844.7 | 3,171.8 | 2.79× faster |
| count nonzero | 3 elements | 222.0 | 79.5 | 2.79× faster |
| reshape | 3 elements | 519.0 | 185.5 | 2.80× faster |
| logical xor | 1,024 elements | 858.1 | 306.5 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,900.0 | 4,600.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,900.0 | 4,600.0 | 2.80× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.4 | 95.9 | 2.81× faster |
| frombuffer | 3 elements | 222.0 | 79.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,650.5 | 4,500.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,550.5 | 4,450.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| frombuffer | 1,024 elements | 221.5 | 78.5 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,600.0 | 2.83× faster |
| 2D vector addition | pre-existing rows | 280.5 | 99.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 900.0 | 2.83× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.5 | 102.5 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| full like | 1,024 elements | 855.5 | 299.5 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| Array method: sum | 1,024 elements | 509.8 | 178.3 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,050.5 | 4,200.0 | 2.87× faster |
| sin out | 512 elements | 2,385.0 | 830.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 3D vector addition | pre-existing rows | 289.7 | 100.7 | 2.88× faster |
| stack | 1,024 elements | 1,809.6 | 628.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.5 | 4,300.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.5 | 5,700.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,290.1 | 3,560.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| eye | 32 × 32 | 994.5 | 342.5 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| diag | 3 elements | 765.0 | 262.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 387.5 | 132.8 | 2.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 815.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 4,000.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| transpose | 1 × 3 | 312.5 | 106.5 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Array method: any | 3 elements | 726.5 | 247.0 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,819.5 | 618.0 | 2.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.7 | 95.0 | 2.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.5 | 900.0 | 2.95× faster |
| normalize | 1,024 elements | 1,903.2 | 645.4 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 4,200.0 | 2.95× faster |
| transpose | 16 × 64 | 313.0 | 106.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| intp | scalar 1,024 | 225.0 | 76.0 | 2.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 1,300.0 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,150.5 | 4,100.0 | 2.96× faster |
| integer power | 1,024 elements, int64 | 1,506.5 | 508.3 | 2.96× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 280.0 | 2.96× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 155.0 | 2.97× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 155.0 | 2.97× faster |
| diagonal | 1 × 3 | 505.5 | 170.0 | 2.97× faster |
| array equiv | 3 elements | 1,038.0 | 349.0 | 2.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,300.0 | 2.98× faster |
| 2D vector subtraction | pre-existing rows | 270.5 | 90.7 | 2.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,523.7 | 509.5 | 2.99× faster |
| all | 1,024 elements | 1,385.2 | 462.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,100.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 4,100.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| int64 | scalar 3 | 230.5 | 76.5 | 3.01× faster |
| arange | 1,024 elements | 625.2 | 207.4 | 3.01× faster |
| Array protocol: iter | 3 int64 elements | 457.6 | 151.8 | 3.01× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 490.0 | 3.02× faster |
| integer pow | 1,024 elements, int64 | 1,509.0 | 499.2 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.5 | 2,100.0 | 3.02× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 155.0 | 3.03× faster |
| diagonal | 32 × 32 | 511.0 | 168.5 | 3.03× faster |
| 3D vector subtraction | pre-existing rows | 286.3 | 94.2 | 3.04× faster |
| int64 | scalar 1,024 | 229.5 | 75.5 | 3.04× faster |
| intp | scalar 3 | 231.5 | 76.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,835.0 | 600.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 5,100.0 | 3.06× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 150.0 | 3.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,883.0 | 613.5 | 3.07× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 620.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.5 | 600.0 | 3.08× faster |
| eye | 2 × 2 | 765.0 | 248.0 | 3.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| take | 1,024 elements | 1,392.5 | 448.5 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,550.5 | 5,000.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 690.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 850.0 | 3.12× faster |
| Output reuse: stack | 8 × 3, float64 | 1,780.0 | 570.0 | 3.12× faster |
| Arguments: interp period | 512 elements | 10,110.1 | 3,235.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| trace | 32 × 32 | 755.5 | 241.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| flip | 3 elements | 349.0 | 111.0 | 3.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 330.0 | 3.15× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 460.0 | 3.15× faster |
| random.randint | 1,024 elements | 8,685.6 | 2,754.5 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| stack | 3 elements | 1,328.5 | 420.8 | 3.16× faster |
| flip | 1,024 elements | 347.5 | 110.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 885.0 | 280.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,900.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| ix  | 3 elements | 1,693.8 | 534.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| count nonzero | 1,024 elements | 509.5 | 160.5 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| positive | 1,024 elements | 625.3 | 196.6 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,642.9 | 515.1 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,170.0 | 680.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,150.0 | 1,300.0 | 3.19× faster |
| random.rand | 3 elements | 412.0 | 129.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.5 | 4,800.0 | 3.20× faster |
| array equal | 3 elements | 860.5 | 269.0 | 3.20× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,393.1 | 435.4 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,060.0 | 330.0 | 3.21× faster |
| matmul | 3 elements | 486.5 | 151.2 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.5 | 2,300.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,000.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,400.0 | 3.23× faster |
| cumprod | 1,024 elements | 4,452.3 | 1,378.7 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,200.0 | 5,000.0 | 3.24× faster |
| isneginf | 1,024 elements | 1,102.0 | 340.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 410.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,900.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 2,400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.5 | 1,000.0 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 670.1 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,900.0 | 1,500.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 18,529.1 | 5,668.6 | 3.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| integer mod | 1,024 elements, int64 | 1,643.7 | 501.5 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 575.0 | 175.0 | 3.29× faster |
| ix  | 1,024 elements | 1,691.8 | 514.5 | 3.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 650.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| linspace: dtype=float64 | 512 samples | 3,530.0 | 1,070.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,290.0 | 690.0 | 3.32× faster |
| Output reuse: round | 512 × 3, float64 | 930.0 | 280.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 498.8 | 149.6 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 518.3 | 155.3 | 3.34× faster |
| integer remainder | 1,024 elements, int64 | 1,665.4 | 498.5 | 3.34× faster |
| argmax | 1,024 elements | 1,065.5 | 318.5 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.4 | 153.2 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 560.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| log10 | 1,024 elements | 5,254.5 | 1,554.0 | 3.38× faster |
| mod | 1,024 elements | 4,913.7 | 1,448.6 | 3.39× faster |
| fliplr | 1,024 elements | 276.5 | 81.5 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.0 | 560.0 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,682.0 | 494.0 | 3.40× faster |
| Array method: sum | 3 elements | 359.2 | 105.4 | 3.41× faster |
| fliplr | 3 elements | 278.0 | 81.5 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 537.2 | 156.9 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 539.0 | 156.9 | 3.44× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as left operand | 521.0 | 151.4 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| squeeze | 1 × 3 | 239.0 | 69.0 | 3.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 300.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,810.0 | 520.1 | 3.48× faster |
| diff | 1,024 elements | 1,604.5 | 461.0 | 3.48× faster |
| frombuffer.offset | 1,024 elements | 414.5 | 119.0 | 3.48× faster |
| Array method: any | 1,024 elements | 859.5 | 246.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| frombuffer.offset | 3 elements | 416.5 | 119.0 | 3.50× faster |
| remainder | 1,024 elements | 5,045.6 | 1,435.0 | 3.52× faster |
| 3D vector addition | indexed row, tuple as left operand | 556.7 | 158.3 | 3.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,445.1 | 2,110.0 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 850.0 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 538.7 | 151.8 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 295.0 | 3.56× faster |
| where | 1,024 elements | 1,062.5 | 298.5 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,100.1 | 590.0 | 3.56× faster |
| where | 3 elements | 500.6 | 140.6 | 3.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 350.0 | 3.57× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 620.0 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 561.3 | 156.3 | 3.59× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,990.1 | 2,220.1 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 537.7 | 149.3 | 3.60× faster |
| integer divide | 3 elements, int64 | 522.6 | 145.1 | 3.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,585.0 | 1,540.1 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 530.2 | 146.2 | 3.63× faster |
| Output reuse: sum | 512 × 3, float64 | 6,205.1 | 1,710.0 | 3.63× faster |
| flatnonzero | 3 elements | 758.5 | 209.0 | 3.63× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,135.1 | 4,720.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 541.7 | 149.2 | 3.63× faster |
| ones like | 1,024 elements | 1,009.0 | 277.5 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 537.1 | 147.7 | 3.64× faster |
| moveaxis | 16 × 64 | 2,015.5 | 552.5 | 3.65× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,225.1 | 4,720.1 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 553.3 | 151.6 | 3.65× faster |
| Arguments: searchsorted right | 8 elements | 730.1 | 200.0 | 3.65× faster |
| Arguments: std correction | 512 × 3, float64 | 17,195.1 | 4,710.1 | 3.65× faster |
| vecdot | 3 elements | 434.5 | 119.0 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 555.0 | 152.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| moveaxis | 1 × 3 | 2,037.5 | 554.0 | 3.68× faster |
| integer true divide | 3 elements, int64 | 543.4 | 147.6 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| meshgrid | two 32-element vectors | 7,846.1 | 2,129.5 | 3.68× faster |
| diff | 3 elements | 1,362.0 | 369.0 | 3.69× faster |
| hstack | 1,024 elements | 1,338.8 | 362.6 | 3.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 440.3 | 119.2 | 3.69× faster |
| Output reuse: std | 512 × 3, float64 | 17,990.1 | 4,870.0 | 3.69× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,775.0 | 480.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: argmax | 8 × 3, float64 | 815.0 | 220.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 850.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| 2D vector addition | existing row, tuple as right operand | 438.9 | 118.0 | 3.72× faster |
| broadcast arrays | 3 elements | 935.5 | 251.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 560.9 | 150.3 | 3.73× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.1 | 1,960.0 | 3.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,270.0 | 3.74× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.9 | 119.8 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 870.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| linspace: dtype=int64 | 512 samples | 4,285.1 | 1,140.0 | 3.76× faster |
| linalg.norm | 1,024 elements | 1,251.9 | 332.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| trace | 1 × 3 | 860.0 | 227.5 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,150.0 | 3.78× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,785.0 | 1,265.0 | 3.78× faster |
| 2D vector addition | existing row, tuple as left operand | 433.7 | 114.6 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 426.3 | 112.6 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 434.0 | 114.6 | 3.79× faster |
| squared distance | 1,024 elements | 1,306.8 | 344.3 | 3.80× faster |
| identity | 32 × 32 | 1,372.5 | 361.5 | 3.80× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.0 | 495.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| fromiter | 1,024 elements | 13,451.1 | 3,539.0 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,865.1 | 1,015.0 | 3.81× faster |
| integer operator.true divide | 3 elements, int64 | 544.3 | 142.9 | 3.81× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| broadcast arrays | 1,024 elements | 949.0 | 249.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 433.2 | 113.6 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.8 | 113.1 | 3.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 449.4 | 116.8 | 3.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| integer operator.matmul | 3 elements, int64 | 511.5 | 132.8 | 3.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,100.0 | 3,400.0 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector addition | existing row, tuple as left operand | 449.2 | 116.4 | 3.86× faster |
| ravel multi index | 3 elements | 621.5 | 161.0 | 3.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 750.0 | 3.87× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 459.5 | 118.6 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,210.0 | 570.0 | 3.88× faster |
| deg2rad | 1,024 elements | 1,196.0 | 308.3 | 3.88× faster |
| matmul | 1,024 elements | 934.5 | 240.4 | 3.89× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,965.0 | 1,790.0 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| broadcast shapes | 3 elements | 894.5 | 229.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| radians | 1,024 elements | 1,195.3 | 306.2 | 3.90× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 210.0 | 3.90× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.5 | 115.1 | 3.91× faster |
| broadcast shapes | 1,024 elements | 907.5 | 232.0 | 3.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| rad2deg | 1,024 elements | 1,249.0 | 315.2 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 436.2 | 109.2 | 3.99× faster |
| Array method: all | 3 elements | 642.2 | 160.7 | 4.00× faster |
| degrees | 1,024 elements | 1,187.0 | 296.9 | 4.00× faster |
| 3D vector addition | existing row, tuple as right operand | 456.2 | 114.1 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 360.0 | 4.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,770.0 | 440.0 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,250.0 | 4.02× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,570.0 | 390.0 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,040.0 | 1,250.0 | 4.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 460.3 | 114.0 | 4.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.5 | 900.0 | 4.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,903.2 | 5,399.0 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,470.0 | 360.0 | 4.08× faster |
| isposinf | 1,024 elements | 1,388.5 | 340.0 | 4.08× faster |
| rollaxis | 1 × 3 | 502.0 | 122.5 | 4.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,470.1 | 2,310.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.5 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,190.1 | 1,010.0 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 200.0 | 4.15× faster |
| rollaxis | 16 × 64 | 502.5 | 121.0 | 4.15× faster |
| identity | 2 × 2 | 1,120.0 | 269.5 | 4.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,125.2 | 6,990.1 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| repeat | 1,024 elements | 1,856.5 | 444.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,280.2 | 6,980.0 | 4.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,950.0 | 700.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| take | 3 elements | 738.5 | 175.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,775.0 | 420.0 | 4.23× faster |
| unique: return index | 512 elements | 8,580.1 | 2,030.1 | 4.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,065.1 | 960.0 | 4.23× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.6 | 109.3 | 4.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,845.1 | 670.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 2,900.0 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 530.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,475.0 | 340.0 | 4.34× faster |
| zeros like: dtype=float | 8 elements | 825.0 | 190.0 | 4.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 190.1 | 4.37× faster |
| Output reuse: mean | 512 × 3, float64 | 7,500.1 | 1,715.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,431.5 | 1,008.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 990.0 | 4.40× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 440.0 | 4.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 1,070.0 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 885.0 | 200.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 2,800.0 | 4.43× faster |
| full like | 3 elements | 614.0 | 138.5 | 4.43× faster |
| expand dims | 1,024 elements | 1,179.5 | 266.0 | 4.43× faster |
| Output reuse: amax | 512 × 3, float64 | 8,930.1 | 2,010.0 | 4.44× faster |
| Array protocol: iter | 1,024 int64 elements | 23,205.2 | 5,219.0 | 4.45× faster |
| ptp | 1,024 elements | 1,576.5 | 354.5 | 4.45× faster |
| clip | 1,024 elements | 1,638.2 | 367.5 | 4.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,955.1 | 6,260.0 | 4.47× faster |
| operator.matmul | 3 elements | 444.5 | 99.5 | 4.47× faster |
| expand dims | 3 elements | 1,184.5 | 265.0 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 570.0 | 4.47× faster |
| round | 1,024 elements | 854.9 | 190.3 | 4.49× faster |
| argwhere | 1,024 elements | 3,486.9 | 776.1 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| dot | 3 elements | 357.3 | 79.3 | 4.51× faster |
| linspace: endpoint=False | 512 samples | 3,040.0 | 670.1 | 4.54× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,830.0 | 840.0 | 4.56× faster |
| vecdot | 1,024 elements | 890.0 | 195.0 | 4.56× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,455.0 | 535.0 | 4.59× faster |
| around | 1,024 elements | 927.5 | 201.5 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,235.2 | 5,915.1 | 4.60× faster |
| zeros like: dtype=int | 512 elements | 1,015.0 | 220.0 | 4.61× faster |
| bincount | 1,024 elements | 1,263.0 | 273.5 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| operator.matmul | 1,024 elements | 866.0 | 186.5 | 4.64× faster |
| broadcast to | 3 elements | 1,611.5 | 343.5 | 4.69× faster |
| broadcast to | 1,024 elements | 1,607.0 | 342.0 | 4.70× faster |
| inner | 1,024 elements | 897.5 | 191.0 | 4.70× faster |
| Output reuse: prod | 512 × 3, float64 | 4,535.1 | 960.0 | 4.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| distance | 1,024 elements | 1,752.7 | 370.1 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,150.0 | 2,350.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 480.0 | 4.75× faster |
| Output reuse: take | 512 × 3, float64 | 1,995.0 | 420.0 | 4.75× faster |
| full | 3 elements | 487.0 | 102.5 | 4.75× faster |
| array split | 1,024 elements | 4,429.0 | 929.5 | 4.76× faster |
| 3D vector dot product | pre-existing rows | 362.3 | 76.0 | 4.77× faster |
| 2D vector dot product | pre-existing rows | 357.3 | 74.9 | 4.77× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 270.0 | 4.78× faster |
| array | 1,024 elements | 18,638.1 | 3,899.4 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,310.0 | 480.0 | 4.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 980.0 | 4.82× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,770.1 | 3,480.0 | 4.82× faster |
| Arguments: var correction | 512 × 3, float64 | 16,705.1 | 3,460.1 | 4.83× faster |
| prod | 1,024 elements | 2,192.0 | 454.0 | 4.83× faster |
| 2D vector cross product | pre-existing rows | 350.6 | 72.6 | 4.83× faster |
| interp | 1,024 elements | 3,311.0 | 685.5 | 4.83× faster |
| Output reuse: var | 512 × 3, float64 | 17,445.1 | 3,610.0 | 4.83× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 210.0 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,300.0 | 4.87× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,620.1 | 3,410.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| repeat | 3 elements | 639.0 | 131.0 | 4.88× faster |
| meshgrid | two 3-element vectors | 7,217.6 | 1,477.5 | 4.89× faster |
| array split | 3 elements | 3,805.5 | 776.5 | 4.90× faster |
| interp.unordered | 3 elements | 572.0 | 116.5 | 4.91× faster |
| split | 1,024 elements | 4,916.5 | 1,000.5 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.1 | 660.0 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| dot | 1,024 elements | 789.6 | 159.6 | 4.95× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 350.0 | 4.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| split | 3 elements | 4,318.0 | 862.5 | 5.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,550.0 | 2,700.0 | 5.02× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 350.0 | 5.03× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,920.1 | 580.0 | 5.03× faster |
| inner | 3 elements | 463.5 | 92.0 | 5.04× faster |
| interp | 3 elements | 574.5 | 114.0 | 5.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 220.0 | 5.05× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 930.0 | 5.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,650.5 | 2,300.0 | 5.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,750.0 | 1,900.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| hstack | 3 elements | 911.9 | 175.0 | 5.21× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,930.0 | 370.0 | 5.22× faster |
| Output reuse: round | 8 × 3, float64 | 785.0 | 150.0 | 5.23× faster |
| amin | 1,024 elements | 1,031.2 | 196.8 | 5.24× faster |
| squared length | 1,024 elements | 817.3 | 155.0 | 5.27× faster |
| Array method: mean | 1,024 elements | 1,568.5 | 297.0 | 5.28× faster |
| amax | 1,024 elements | 1,083.4 | 204.8 | 5.29× faster |
| 2D vector squared length | pre-existing rows | 381.2 | 72.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,400.0 | 5.33× faster |
| 3D vector squared length | pre-existing rows | 378.0 | 70.3 | 5.38× faster |
| nonzero | 1,024 elements | 2,326.5 | 431.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.5 | 800.0 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,720.0 | 500.0 | 5.44× faster |
| flatnonzero | 1,024 elements | 2,651.0 | 486.0 | 5.45× faster |
| determinant | 32 × 32 | 6,788.2 | 1,242.8 | 5.46× faster |
| squared length | 3 elements | 381.7 | 69.8 | 5.47× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,685.0 | 490.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.5 | 5.50× faster |
| Array method: mean | 3 elements | 1,398.5 | 254.0 | 5.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,695.1 | 670.0 | 5.52× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.0 | 360.0 | 5.53× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,510.0 | 1,720.0 | 5.53× faster |
| ones | 3 elements | 541.0 | 97.7 | 5.54× faster |
| linalg.det | 32 × 32 | 6,551.3 | 1,174.4 | 5.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.5 | 800.0 | 5.63× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,580.0 | 280.0 | 5.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,370.0 | 240.1 | 5.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.1 | 220.0 | 5.73× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.1 | 240.0 | 5.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,650.0 | 5.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 490.0 | 5.80× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,040.1 | 2,940.0 | 5.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,187.3 | 204.8 | 5.80× faster |
| zeros like | 1,024 elements | 910.6 | 156.8 | 5.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,395.0 | 240.0 | 5.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,860.1 | 1,850.0 | 5.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| isclose | 1,024 elements | 10,240.1 | 1,737.5 | 5.89× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,100.0 | 5.90× faster |
| ravel multi index | 1,024 elements | 3,748.0 | 632.0 | 5.93× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 450.0 | 5.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,655.1 | 1,790.0 | 5.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,685.0 | 450.0 | 5.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,825.1 | 1,800.0 | 6.01× faster |
| diagflat | 32 elements | 2,560.0 | 424.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 480.0 | 6.06× faster |
| Arguments: unique options | 512 elements | 17,350.1 | 2,855.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 210.0 | 6.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,980.0 | 1,120.0 | 6.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,065.1 | 170.0 | 6.27× faster |
| linspace | 1,024 elements | 3,215.7 | 511.2 | 6.29× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,900.0 | 6.32× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,820.0 | 920.0 | 6.33× faster |
| around | 3 elements | 734.5 | 116.0 | 6.33× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 210.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.1 | 270.0 | 6.33× faster |
| unique: return index | 8 elements | 2,800.0 | 440.1 | 6.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| Output reuse: amin | 512 × 3, float64 | 9,005.1 | 1,410.0 | 6.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| argmin | 3 elements | 771.0 | 120.0 | 6.42× faster |
| argmax | 3 elements | 769.5 | 119.5 | 6.44× faster |
| sum | 1,024 elements | 1,119.4 | 173.5 | 6.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: take | 8 × 3, float64 | 1,175.0 | 180.0 | 6.53× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,495.1 | 2,370.0 | 6.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,430.1 | 830.0 | 6.54× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,340.0 | 1,120.0 | 6.55× faster |
| Output reuse: isneginf | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| random.uniform | 3 elements | 1,089.0 | 165.5 | 6.58× faster |
| round | 3 elements | 660.3 | 99.6 | 6.63× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| linspace: dtype=int64 | 8 samples | 3,520.1 | 530.1 | 6.64× faster |
| linspace: dtype=float64 | 8 samples | 3,080.0 | 460.0 | 6.70× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,465.0 | 1,260.0 | 6.72× faster |
| ones like | 3 elements | 767.0 | 114.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.5 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| tile | 1,024 elements | 2,231.0 | 323.0 | 6.91× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,795.0 | 1,120.0 | 6.96× faster |
| argsort | 3 elements, non-monotonic | 902.5 | 129.5 | 6.97× faster |
| allclose | 1,024 elements | 11,499.1 | 1,643.0 | 7.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,700.0 | 7.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| zeros like | 3 elements | 670.9 | 95.1 | 7.05× faster |
| linspace: retstep=True | 8 samples | 2,830.1 | 400.0 | 7.08× faster |
| searchsorted | 3 elements | 652.5 | 92.0 | 7.09× faster |
| diagflat | 3 elements | 2,274.5 | 320.0 | 7.11× faster |
| outer | 3 elements | 1,079.0 | 151.5 | 7.12× faster |
| linspace: dtype=bool | 8 samples | 3,290.0 | 460.0 | 7.15× faster |
| Arguments: interp period | 8 elements | 5,810.0 | 810.0 | 7.17× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,365.0 | 190.0 | 7.18× faster |
| linspace: endpoint=False | 8 samples | 2,625.0 | 360.0 | 7.29× faster |
| ptp | 3 elements | 1,362.5 | 186.0 | 7.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,925.0 | 260.0 | 7.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.5 | 900.0 | 7.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,110.2 | 3,765.0 | 7.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 440.0 | 7.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.5 | 1,600.0 | 7.53× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,345.2 | 3,465.0 | 7.60× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,400.2 | 3,450.1 | 7.65× faster |
| prod | 3 elements | 934.5 | 121.5 | 7.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| interp.unordered | 1,024 elements | 42,040.3 | 5,431.0 | 7.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,405.0 | 180.0 | 7.81× faster |
| isneginf | 3 elements | 824.0 | 105.5 | 7.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,390.2 | 3,630.1 | 7.82× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,270.2 | 3,600.0 | 7.85× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,890.0 | 240.0 | 7.88× faster |
| any | 3 elements | 1,240.5 | 157.0 | 7.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,225.2 | 3,550.0 | 7.95× faster |
| squared distance | 3 elements | 606.1 | 76.2 | 7.95× faster |
| nansum | 1,024 elements, finite/NaN | 4,387.5 | 548.5 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,030.2 | 3,490.0 | 8.03× faster |
| argmin | 1,024 elements | 1,497.5 | 185.5 | 8.07× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,455.0 | 180.0 | 8.08× faster |
| 2D vector squared distance | pre-existing rows | 600.5 | 74.2 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 850.0 | 8.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 140.0 | 8.14× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,325.2 | 3,470.0 | 8.16× faster |
| amax | 3 elements | 960.4 | 116.1 | 8.27× faster |
| 3D vector squared distance | pre-existing rows | 610.4 | 73.4 | 8.32× faster |
| cumsum | 3 elements | 1,065.5 | 127.5 | 8.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,240.1 | 1,700.0 | 8.38× faster |
| amin | 3 elements | 910.9 | 107.8 | 8.45× faster |
| cumprod | 3 elements | 995.6 | 116.9 | 8.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,880.0 | 220.0 | 8.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,520.1 | 1,110.0 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 850.0 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 220.0 | 8.64× faster |
| any | 1,024 elements | 1,368.5 | 157.0 | 8.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| var | 1,024 elements | 5,545.0 | 632.0 | 8.77× faster |
| mean | 1,024 elements | 1,904.0 | 215.5 | 8.84× faster |
| sum | 3 elements | 967.8 | 109.3 | 8.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,985.1 | 220.0 | 9.02× faster |
| cross | 1,024 × 3 | 16,318.6 | 1,807.5 | 9.03× faster |
| 3D vector length (norm) | pre-existing rows | 746.0 | 82.4 | 9.05× faster |
| clip | 3 elements | 1,323.3 | 145.8 | 9.08× faster |
| 2D vector length (norm) | pre-existing rows | 744.9 | 81.9 | 9.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 650.0 | 9.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| linalg.norm | 3 elements | 754.2 | 81.3 | 9.28× faster |
| fabs | 1,024 elements | 2,147.5 | 231.0 | 9.30× faster |
| std | 1,024 elements | 6,325.0 | 679.5 | 9.31× faster |
| 3D vector distance | pre-existing rows | 1,031.5 | 110.5 | 9.33× faster |
| indices | 2 × 2 | 1,765.0 | 188.0 | 9.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,540.0 | 270.0 | 9.41× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,570.0 | 270.0 | 9.52× faster |
| interp.periodic | 3 elements | 5,683.0 | 593.0 | 9.58× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,735.0 | 180.0 | 9.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| isposinf | 3 elements | 1,023.5 | 106.0 | 9.66× faster |
| 2D vector distance | pre-existing rows | 1,083.0 | 110.8 | 9.77× faster |
| sin | 1,024 elements | 3,959.8 | 404.2 | 9.80× faster |
| distance | 3 elements | 1,032.7 | 105.4 | 9.80× faster |
| all | 3 elements | 1,178.7 | 120.3 | 9.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 8,000.0 | 800.0 | 10.00× faster |
| roll | 1,024 elements | 4,629.5 | 462.0 | 10.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,920.0 | 190.0 | 10.11× faster |
| Output reuse: any | 512 × 3, float64 | 5,170.0 | 510.0 | 10.14× faster |
| tan | 1,024 elements | 4,379.3 | 427.6 | 10.24× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,050.0 | 880.0 | 10.28× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,115.0 | 200.0 | 10.58× faster |
| Output reuse: mean | 8 × 3, float64 | 2,440.0 | 230.0 | 10.61× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,808.1 | 1,862.5 | 10.64× faster |
| cos | 1,024 elements | 4,557.5 | 416.9 | 10.93× faster |
| Output reuse: all | 512 × 3, float64 | 5,280.1 | 480.0 | 11.00× faster |
| mean | 3 elements | 1,664.0 | 151.0 | 11.02× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,681.6 | 1,672.0 | 11.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,750.0 | 600.0 | 11.25× faster |
| nansum | 3 elements, finite/NaN | 2,327.5 | 206.0 | 11.30× faster |
| linalg.det | 3 × 3 | 1,507.2 | 131.8 | 11.44× faster |
| Output reuse: std | 8 × 3, float64 | 5,890.0 | 510.0 | 11.55× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,070.1 | 1,130.0 | 11.57× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 280.0 | 11.61× faster |
| determinant | 3 × 3 | 1,628.7 | 138.0 | 11.80× faster |
| Output reuse: var | 8 × 3, float64 | 5,625.0 | 470.0 | 11.97× faster |
| random.randint | 3 elements | 2,698.0 | 224.0 | 12.04× faster |
| 2D vector normalization | pre-existing rows | 1,187.7 | 96.7 | 12.28× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,810.2 | 2,100.0 | 12.29× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,820.2 | 2,090.0 | 12.35× faster |
| linspace | 3 elements | 2,483.3 | 200.9 | 12.36× faster |
| unique: return counts | 8 elements | 5,085.0 | 410.0 | 12.40× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,730.0 | 220.0 | 12.41× faster |
| normalize | 3 elements | 1,213.9 | 97.5 | 12.45× faster |
| Arguments: unique equal nan | 8 elements | 4,950.0 | 390.0 | 12.69× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,195.1 | 2,060.0 | 12.72× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,775.2 | 2,080.0 | 12.87× faster |
| 3D vector normalization | pre-existing rows | 1,263.2 | 97.7 | 12.93× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,700.2 | 2,290.0 | 12.97× faster |
| argwhere | 3 elements | 1,529.9 | 116.3 | 13.15× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,045.2 | 2,140.0 | 13.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,715.0 | 630.0 | 13.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,430.0 | 600.0 | 14.05× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,635.1 | 540.0 | 14.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,705.2 | 2,170.0 | 14.15× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,220.2 | 2,135.0 | 14.62× faster |
| tile | 3 elements | 1,951.0 | 133.0 | 14.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,755.0 | 390.0 | 14.76× faster |
| roll | 3 elements | 4,226.5 | 286.0 | 14.78× faster |
| Arguments: unique options | 8 elements | 8,875.1 | 595.0 | 14.92× faster |
| Arguments: var correction | 8 × 3, float64 | 5,385.0 | 360.1 | 14.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,555.2 | 1,690.0 | 15.12× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,130.2 | 1,595.0 | 15.13× faster |
| Array protocol: contains | 3 int64 elements | 1,016.7 | 64.8 | 15.69× faster |
| nanmax | 3 elements, finite/NaN | 1,711.5 | 109.0 | 15.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,060.0 | 380.0 | 15.95× faster |
| Arguments: std correction | 8 × 3, float64 | 5,685.1 | 355.0 | 16.01× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,630.1 | 350.0 | 16.09× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,405.2 | 1,640.0 | 16.10× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,280.1 | 1,585.0 | 16.58× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,320.1 | 320.0 | 16.63× faster |
| unique | 1,024 elements | 8,145.2 | 471.7 | 17.27× faster |
| nanmin | 3 elements, finite/NaN | 1,893.0 | 107.5 | 17.61× faster |
| unique | 3 elements | 4,600.0 | 224.2 | 20.52× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,110.1 | 810.0 | 21.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,910.2 | 675.0 | 29.50× faster |
| unique: axis=0, return index | 8 × 2 | 16,020.1 | 520.0 | 30.81× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,680.1 | 750.0 | 31.57× faster |
| unique: axis=0, return counts | 512 × 2 | 142,716.0 | 4,520.0 | 31.57× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,126.1 | 4,765.1 | 32.76× faster |
| std | 3 elements | 5,456.5 | 163.5 | 33.37× faster |
| isclose | 3 elements | 8,388.6 | 245.0 | 34.24× faster |
| unique: axis=0, return counts | 8 × 2 | 20,250.1 | 560.0 | 36.16× faster |
| unique: axis=0, return index | 512 × 2 | 149,011.1 | 4,105.1 | 36.30× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 189,096.3 | 5,070.0 | 37.30× faster |
| var | 3 elements | 4,774.5 | 115.5 | 41.34× faster |
| allclose | 3 elements | 9,502.6 | 144.5 | 65.76× faster |
| 3D vector cross product | pre-existing rows | 10,953.1 | 97.4 | 112.45× faster |
| cross | 3 elements | 11,114.1 | 97.6 | 113.87× faster |
| Array protocol: repr | 3 int64 elements | 12,988.1 | 113.3 | 114.63× faster |
| coplanar | 4 points | 13,529.1 | 51.5 | 262.70× faster |
| coplanar | 1,024 points | 697,346.3 | 979.0 | 712.30× faster |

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
