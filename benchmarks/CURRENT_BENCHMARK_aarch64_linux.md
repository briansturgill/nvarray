# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **4.13× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 70.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 70.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 69.0 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.8 | 54.7 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 68.5 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 53.7 | 53.7 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 1,024 elements | 16,592.5 | 16,362.0 | 1.01× faster |
| Array method: tolist | 3 elements | 130.1 | 127.7 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,331.9 | 84,520.4 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 215.3 | 203.7 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: reshape | 1,024 elements | 168.3 | 153.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 101.8 | 92.1 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,082.9 | 64,980.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 270.0 | 241.8 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,742.9 | 69,537.5 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,233.0 | 51,684.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 223.5 | 198.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,459.1 | 1,291.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,284.5 | 1,128.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: transpose | 3 elements | 190.5 | 166.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 186.5 | 162.5 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 156.5 | 132.0 | 1.19× faster |
| zeros | 1,024 elements | 212.1 | 176.2 | 1.20× faster |
| Array method: ravel | 3 elements | 114.5 | 95.1 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: ravel | 1,024 elements | 114.9 | 92.8 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| nvarray | 3 elements | 131.1 | 103.4 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| Array method: reshape | 3 elements | 177.0 | 136.6 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,500.0 | 1.33× faster |
| empty | 1,024 elements | 149.8 | 112.0 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,090.0 | 9,530.0 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.0 | 9,510.0 | 1.37× faster |
| nvarray | 1,024 elements | 215.6 | 156.5 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 7,100.0 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,275.0 | 9,490.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| zeros | 3 elements | 136.0 | 95.8 | 1.42× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| empty | 3 elements | 125.4 | 87.6 | 1.43× faster |
| multiply | 1,024 elements | 453.7 | 316.7 | 1.43× faster |
| integer less equal | 1,024 elements, int64 | 396.0 | 276.1 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,050.0 | 7,000.0 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,825.0 | 5,420.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| sqrt | 1,024 elements | 575.6 | 396.0 | 1.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 500.0 | 1.46× faster |
| remainder | 3 elements | 252.1 | 172.3 | 1.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 4,220.0 | 1.47× faster |
| random.seed | seed value | 1,478.0 | 1,001.5 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,861.2 | 1,936.3 | 1.48× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| arcsin | 1,024 elements | 4,044.5 | 2,696.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| array | 3 elements | 217.2 | 144.4 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,320.0 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| iterable | 3 elements | 112.0 | 73.5 | 1.52× faster |
| iterable | 1,024 elements | 112.0 | 73.5 | 1.52× faster |
| mod | 3 elements | 250.1 | 164.1 | 1.52× faster |
| Array method: flatten | 1,024 elements | 330.0 | 216.2 | 1.53× faster |
| integer less | 1,024 elements, int64 | 412.9 | 270.4 | 1.53× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 620.0 | 1.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 750.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,655.0 | 1.53× faster |
| bincount | 3 elements | 247.0 | 161.0 | 1.53× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| random.rand | 1,024 elements | 3,782.5 | 2,450.5 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| integer operator.less equal | 1,024 elements, int64 | 421.0 | 272.4 | 1.55× faster |
| float64 | scalar 3 | 124.5 | 80.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,550.0 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 470.4 | 303.5 | 1.55× faster |
| isinf | 1,024 elements | 367.5 | 237.0 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 400.7 | 258.1 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 398.3 | 256.5 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 399.0 | 256.9 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| integer operator.greater | 1,024 elements, int64 | 423.7 | 272.3 | 1.56× faster |
| float64 | scalar 1,024 | 124.5 | 80.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| less | 1,024 elements | 400.7 | 256.5 | 1.56× faster |
| radians | 3 elements | 213.8 | 136.8 | 1.56× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| isnan | 1,024 elements | 375.0 | 239.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 2,200.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.1 | 3,160.0 | 1.57× faster |
| equal | 1,024 elements | 421.2 | 268.3 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| less equal | 1,024 elements | 402.9 | 255.6 | 1.58× faster |
| deg2rad | 3 elements | 228.1 | 144.5 | 1.58× faster |
| greater | 1,024 elements | 402.4 | 254.7 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| Arguments: bincount weights | 8 elements | 420.0 | 265.0 | 1.58× faster |
| integer operator.less | 1,024 elements, int64 | 433.6 | 273.0 | 1.59× faster |
| Array method: copy | 3 elements | 170.7 | 107.2 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,200.0 | 1.59× faster |
| sqrt out | 512 elements | 510.0 | 320.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,450.0 | 1.59× faster |
| floor divide | 1,024 elements | 4,822.4 | 3,016.2 | 1.60× faster |
| indices | 32 × 32 | 2,345.0 | 1,466.5 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| bitwise or | 1,024 elements | 471.9 | 293.5 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 3,200.0 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 790.0 | 490.0 | 1.61× faster |
| fmin | 1,024 elements | 452.5 | 280.5 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 285.0 | 1.61× faster |
| bitwise xor | 1,024 elements | 471.4 | 291.8 | 1.62× faster |
| Array method: copy | 1,024 elements | 321.0 | 198.7 | 1.62× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,610.0 | 1.62× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,110.0 | 3,770.0 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| fmax | 1,024 elements | 454.0 | 280.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,727.7 | 1,679.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 9,700.0 | 1.63× faster |
| integer operator.subtract | 1,024 elements, int64 | 510.3 | 312.9 | 1.63× faster |
| Array method: all | 1,024 elements | 799.9 | 489.3 | 1.63× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.7 | 273.6 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 449.8 | 273.3 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 648.1 | 393.2 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| trunc | 3 elements | 252.5 | 152.5 | 1.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| greater equal | 1,024 elements | 423.8 | 255.3 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 450.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,330.0 | 4,390.0 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 6,280.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 641.9 | 381.8 | 1.68× faster |
| operator.xor | 1,024 elements | 488.1 | 290.1 | 1.68× faster |
| floor divide | 3 elements | 249.0 | 147.7 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 765.0 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,950.0 | 5,900.0 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.5 | 136.5 | 1.70× faster |
| divide | 3 elements | 237.5 | 139.8 | 1.70× faster |
| integer operator.not equal | 1,024 elements, int64 | 461.5 | 271.6 | 1.70× faster |
| take | 1,024 elements | 1,407.5 | 828.0 | 1.70× faster |
| Arguments: astype dtype | 8 × 3, float64 | 255.0 | 150.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,947.5 | 4,078.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| true divide | 3 elements | 249.8 | 146.4 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,405.0 | 1.71× faster |
| integer not equal | 1,024 elements, int64 | 463.8 | 271.8 | 1.71× faster |
| fmin | 3 elements | 267.0 | 156.0 | 1.71× faster |
| arctan | 1,024 elements | 4,436.0 | 2,588.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,130.0 | 1.72× faster |
| fmin.different | 1,024 elements | 422.0 | 245.5 | 1.72× faster |
| not equal | 1,024 elements | 442.2 | 256.9 | 1.72× faster |
| trunc | 1,024 elements | 402.0 | 233.5 | 1.72× faster |
| bitwise and | 1,024 elements | 501.1 | 291.0 | 1.72× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 760.0 | 1.72× faster |
| fmax | 3 elements | 270.5 | 156.5 | 1.73× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,080.0 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 485.0 | 280.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.5 | 294.2 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 4,600.0 | 2,650.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,565.5 | 2,626.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Array method: flatten | 3 elements | 186.4 | 106.9 | 1.74× faster |
| rint | 1,024 elements | 378.5 | 217.0 | 1.74× faster |
| logical and | 1,024 elements | 748.9 | 429.2 | 1.74× faster |
| integer add | 3 elements, int64 | 242.7 | 138.7 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| logical or | 1,024 elements | 745.5 | 425.2 | 1.75× faster |
| isfinite | 1,024 elements | 359.5 | 205.0 | 1.75× faster |
| concatenate | 1,024 elements | 726.0 | 413.5 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 1,030.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,500.0 | 1.76× faster |
| fabs | 3 elements | 242.5 | 137.5 | 1.76× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 510.0 | 1.76× faster |
| rad2deg | 3 elements | 217.9 | 123.4 | 1.77× faster |
| degrees | 3 elements | 231.6 | 130.6 | 1.77× faster |
| integer true divide | 1,024 elements, int64 | 1,207.8 | 680.3 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 517.4 | 290.6 | 1.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,500.0 | 1.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 1,242.3 | 695.1 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| integer divmod | 3 elements, int64 | 538.3 | 299.6 | 1.80× faster |
| Array protocol: pickle | 3 int64 elements | 3,943.4 | 2,192.4 | 1.80× faster |
| sinh | 3 elements | 260.0 | 144.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.1 | 465.0 | 1.81× faster |
| arcsinh | 3 elements | 253.0 | 140.0 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 260.0 | 1.81× faster |
| empty like | 3 elements | 207.0 | 114.5 | 1.81× faster |
| signbit | 1,024 elements | 340.0 | 188.0 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 448.9 | 248.0 | 1.81× faster |
| integer multiply | 3 elements, int64 | 239.5 | 132.3 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 453.2 | 250.3 | 1.81× faster |
| logical xor | 3 elements | 243.7 | 134.5 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| abs | 1,024 elements | 367.8 | 202.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 330.0 | 1.82× faster |
| arctan2 | 3 elements | 257.8 | 141.7 | 1.82× faster |
| right shift | 3 elements | 245.0 | 134.4 | 1.82× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,350.0 | 4,580.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| divide | 1,024 elements | 476.3 | 260.1 | 1.83× faster |
| integer subtract | 3 elements, int64 | 242.0 | 132.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 330.0 | 180.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| log10 | 3 elements | 240.5 | 131.0 | 1.84× faster |
| fromiter | 3 elements | 448.5 | 244.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 405.0 | 220.0 | 1.84× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| concatenate | 3 elements | 411.0 | 223.0 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| arctan | 3 elements | 240.0 | 130.0 | 1.85× faster |
| left shift | 3 elements | 243.6 | 131.8 | 1.85× faster |
| ndim | 1,024 elements | 160.0 | 86.5 | 1.85× faster |
| rint | 3 elements | 234.0 | 126.5 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| Output reuse: logical not | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,500.0 | 1.85× faster |
| ndim | 3 elements | 159.5 | 86.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 445.0 | 1.87× faster |
| Array method: astype | 3 elements | 233.0 | 124.7 | 1.87× faster |
| random.uniform | 1,024 elements | 4,707.0 | 2,519.0 | 1.87× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,400.0 | 1.87× faster |
| operator.divmod | 3 elements | 576.0 | 307.5 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| copy | 1,024 elements | 468.0 | 249.5 | 1.88× faster |
| arcsin | 3 elements | 239.5 | 127.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,650.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| log1p | 3 elements | 240.5 | 128.0 | 1.88× faster |
| exp | 3 elements | 240.5 | 128.0 | 1.88× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,325.0 | 3,895.0 | 1.88× faster |
| Array method: min | 1,024 elements | 470.2 | 249.9 | 1.88× faster |
| exp | 1,024 elements | 3,147.5 | 1,672.5 | 1.88× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| logical or | 3 elements | 244.9 | 129.2 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 950.0 | 500.0 | 1.90× faster |
| unique: return counts | 512 elements | 7,640.0 | 4,020.0 | 1.90× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 96.5 | 1.91× faster |
| expm1 | 3 elements | 240.5 | 126.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: sign | 8 × 3, float64 | 325.0 | 170.0 | 1.91× faster |
| minimum | 1,024 elements | 436.2 | 228.1 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 358.3 | 187.3 | 1.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| subtract | 1,024 elements | 460.6 | 240.3 | 1.92× faster |
| Array method: max | 1,024 elements | 475.5 | 248.0 | 1.92× faster |
| integer pow | 3 elements, int64 | 253.1 | 131.9 | 1.92× faster |
| true divide | 1,024 elements | 493.2 | 256.7 | 1.92× faster |
| frombuffer.writable | 3 elements | 184.5 | 96.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| absolute | 1,024 elements | 368.2 | 191.4 | 1.92× faster |
| integer power | 3 elements, int64 | 242.6 | 125.6 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 425.0 | 220.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 244.5 | 126.5 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 630.0 | 1.94× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| log1p | 1,024 elements | 4,963.5 | 2,546.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 610.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,200.0 | 1.95× faster |
| log2 | 3 elements | 240.0 | 123.0 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,256.7 | 639.9 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.5 | 191.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| maximum | 1,024 elements | 438.7 | 222.7 | 1.97× faster |
| log | 3 elements | 242.5 | 123.0 | 1.97× faster |
| logical not | 1,024 elements | 694.6 | 352.0 | 1.97× faster |
| expm1 | 1,024 elements | 3,805.5 | 1,928.0 | 1.97× faster |
| sign | 1,024 elements | 692.3 | 350.3 | 1.98× faster |
| hypot | 3 elements | 245.7 | 124.3 | 1.98× faster |
| Output reuse: sinh | 8 × 3, float64 | 435.0 | 220.0 | 1.98× faster |
| less | 3 elements | 248.8 | 125.7 | 1.98× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,940.0 | 1.98× faster |
| fmin.different | 3 elements | 240.0 | 121.0 | 1.98× faster |
| empty like | 1,024 elements | 230.5 | 116.0 | 1.99× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 820.0 | 1.99× faster |
| square | 1,024 elements | 399.5 | 200.5 | 1.99× faster |
| copy | 3 elements | 302.0 | 151.5 | 1.99× faster |
| tan | 3 elements | 219.4 | 110.0 | 1.99× faster |
| add | 1,024 elements | 447.2 | 223.8 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 410.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 420.0 | 2.00× faster |
| bitwise xor | 3 elements | 258.1 | 128.8 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 252.1 | 125.8 | 2.00× faster |
| integer remainder | 3 elements, int64 | 243.8 | 121.6 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,430.0 | 1,210.0 | 2.01× faster |
| integer maximum | 3 elements, int64 | 252.0 | 124.9 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.5 | 10,800.0 | 2.02× faster |
| logical and | 3 elements | 245.2 | 121.3 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 265.7 | 131.2 | 2.03× faster |
| integer minimum | 3 elements, int64 | 240.3 | 118.6 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: rint | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Output reuse: signbit | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 540.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| cos | 3 elements | 218.6 | 107.3 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 278.6 | 136.7 | 2.04× faster |
| floor | 1,024 elements | 364.0 | 178.5 | 2.04× faster |
| Output reuse: power | 512 × 3, float64 | 10,135.0 | 4,970.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,550.0 | 1,250.0 | 2.04× faster |
| bitwise or | 3 elements | 246.4 | 120.7 | 2.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,070.0 | 2.06× faster |
| sin | 3 elements | 228.1 | 110.7 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 770.0 | 2.06× faster |
| integer less equal | 3 elements, int64 | 243.5 | 117.9 | 2.07× faster |
| integer mod | 3 elements, int64 | 242.2 | 117.2 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| negative | 1,024 elements | 395.5 | 191.3 | 2.07× faster |
| arccos | 3 elements | 219.8 | 106.3 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 290.0 | 2.07× faster |
| integer add | 1,024 elements, int64 | 471.5 | 227.4 | 2.07× faster |
| column stack | 1,024 elements | 1,742.5 | 839.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| integer positive | 3 elements, int64 | 213.4 | 102.6 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 389.2 | 186.7 | 2.08× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,400.0 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 274.1 | 131.4 | 2.09× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 835.0 | 400.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,800.0 | 2.09× faster |
| Array method: astype | 1,024 elements | 459.1 | 219.8 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| ceil | 1,024 elements | 371.0 | 177.4 | 2.09× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 195.0 | 2.10× faster |
| integer greater | 3 elements, int64 | 255.6 | 121.5 | 2.10× faster |
| positive | 3 elements | 216.1 | 102.6 | 2.11× faster |
| minimum | 3 elements | 245.3 | 116.2 | 2.11× faster |
| integer less | 3 elements, int64 | 252.7 | 119.7 | 2.11× faster |
| integer not equal | 3 elements, int64 | 251.4 | 118.5 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| isscalar | 3 elements | 530.0 | 249.0 | 2.13× faster |
| not equal | 3 elements | 248.2 | 116.6 | 2.13× faster |
| Output reuse: abs | 8 × 3, float64 | 330.0 | 155.0 | 2.13× faster |
| bitwise not | 3 elements | 214.0 | 100.5 | 2.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,000.0 | 6,100.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| greater equal | 3 elements | 261.4 | 122.6 | 2.13× faster |
| equal | 3 elements | 261.3 | 122.5 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| less equal | 3 elements | 249.2 | 116.8 | 2.13× faster |
| integer equal | 3 elements, int64 | 253.9 | 118.8 | 2.14× faster |
| operator.floordiv | 3 elements | 264.4 | 123.7 | 2.14× faster |
| isscalar | 1,024 elements | 534.5 | 250.0 | 2.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 720.0 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 264.6 | 123.7 | 2.14× faster |
| size | 3 elements | 196.0 | 91.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,115.0 | 520.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 260.0 | 121.2 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| size | 1,024 elements | 196.0 | 91.0 | 2.15× faster |
| greater | 3 elements | 248.4 | 115.3 | 2.15× faster |
| square | 3 elements | 240.5 | 111.5 | 2.16× faster |
| bitwise and | 3 elements | 274.2 | 127.1 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| isnan | 3 elements | 246.0 | 114.0 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 251.3 | 116.4 | 2.16× faster |
| integer negative | 3 elements, int64 | 215.5 | 99.8 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,250.0 | 2.16× faster |
| right shift | 1,024 elements | 583.4 | 269.4 | 2.17× faster |
| invert | 3 elements | 216.0 | 99.7 | 2.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| integer positive | 1,024 elements, int64 | 428.8 | 197.9 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 282.9 | 130.5 | 2.17× faster |
| sign | 3 elements | 232.0 | 106.8 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 490.1 | 225.3 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 5,100.0 | 2.18× faster |
| bitwise invert | 3 elements | 219.2 | 100.6 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| vstack | 1,024 elements | 1,578.5 | 723.0 | 2.18× faster |
| left shift | 1,024 elements | 515.4 | 235.9 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| operator.right shift | 3 elements | 268.5 | 122.0 | 2.20× faster |
| isinf | 3 elements | 245.5 | 111.5 | 2.20× faster |
| integer operator.subtract | 3 elements, int64 | 281.8 | 127.7 | 2.21× faster |
| operator.left shift | 3 elements | 272.4 | 123.4 | 2.21× faster |
| copysign | 1,024 elements | 707.5 | 320.5 | 2.21× faster |
| maximum | 3 elements | 259.9 | 117.4 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,490.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 214.8 | 96.9 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 10,000.0 | 2.22× faster |
| operator.right shift | 1,024 elements | 560.2 | 252.3 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| integer absolute | 3 elements, int64 | 215.5 | 96.7 | 2.23× faster |
| sqrt | 3 elements | 213.1 | 95.6 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,150.0 | 5,000.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| signbit | 3 elements | 241.0 | 108.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 261.6 | 116.8 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| interp.periodic | 1,024 elements | 24,850.0 | 11,072.5 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 270.7 | 120.6 | 2.24× faster |
| isfinite | 3 elements | 247.0 | 110.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 4,800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 360.0 | 2.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.0 | 470.0 | 2.26× faster |
| column stack | 3 elements | 1,192.0 | 528.0 | 2.26× faster |
| logical not | 3 elements | 218.6 | 96.8 | 2.26× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,840.0 | 2.26× faster |
| operator.left shift | 1,024 elements | 530.2 | 234.1 | 2.26× faster |
| arccos | 1,024 elements | 4,310.2 | 1,900.5 | 2.27× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,545.0 | 680.0 | 2.27× faster |
| copysign | 3 elements | 261.5 | 115.0 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 281.8 | 123.9 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,070.1 | 470.0 | 2.28× faster |
| operator.divmod | 1,024 elements | 1,921.6 | 842.9 | 2.28× faster |
| integer operator.positive | 1,024 elements, int64 | 475.0 | 208.2 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,050.0 | 2.29× faster |
| in-place bitwise or | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 270.2 | 118.1 | 2.29× faster |
| negative | 3 elements | 218.7 | 95.3 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| result type | 3 elements | 174.6 | 75.9 | 2.30× faster |
| atleast 2d | 3 elements | 398.0 | 173.0 | 2.30× faster |
| atleast 2d | 1,024 elements | 398.5 | 173.0 | 2.30× faster |
| atleast 1d | 3 elements | 218.0 | 94.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 580.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 4,800.0 | 2.31× faster |
| 2D vector absolute value | pre-existing rows | 216.8 | 93.6 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| atleast 1d | 1,024 elements | 218.0 | 94.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 271.8 | 117.1 | 2.32× faster |
| arange | 3 elements | 287.2 | 123.4 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,450.0 | 3,200.0 | 2.33× faster |
| reshape | 1,024 elements | 506.5 | 217.5 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| abs | 3 elements | 222.0 | 95.0 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 4,720.0 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 438.5 | 187.4 | 2.34× faster |
| integer divmod | 1,024 elements, int64 | 1,906.5 | 813.8 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 216.6 | 92.4 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 437.5 | 186.5 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,900.0 | 2.35× faster |
| operator.xor | 3 elements | 284.9 | 121.2 | 2.35× faster |
| pow | 3 elements | 257.2 | 109.4 | 2.35× faster |
| integer floor divide | 1,024 elements, int64 | 1,196.7 | 508.8 | 2.35× faster |
| power | 3 elements | 260.0 | 110.5 | 2.35× faster |
| integer operator.bitwise or | 3 elements, int64 | 287.8 | 122.3 | 2.35× faster |
| power | 1,024 elements | 7,063.7 | 2,992.9 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 330.0 | 2.36× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.less equal | 3 elements, int64 | 277.4 | 117.1 | 2.37× faster |
| pow | 1,024 elements | 6,798.7 | 2,866.4 | 2.37× faster |
| divmod | 1,024 elements | 5,485.3 | 2,312.3 | 2.37× faster |
| 3D vector unary plus | pre-existing rows | 234.3 | 98.7 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| integer operator.negative | 3 elements, int64 | 233.5 | 98.3 | 2.38× faster |
| hypot | 1,024 elements | 4,175.4 | 1,756.6 | 2.38× faster |
| floor | 3 elements | 217.6 | 91.5 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.positive | 3 elements, int64 | 234.2 | 98.2 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,400.0 | 2.39× faster |
| ceil | 3 elements | 217.8 | 91.2 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| unravel index | 3 elements | 514.0 | 215.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,350.0 | 2.39× faster |
| result type | 1,024 elements | 180.4 | 75.3 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 286.6 | 119.6 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 236.9 | 98.8 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| Array method: min | 3 elements | 362.2 | 150.8 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 195.0 | 2.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.0 | 1,170.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 480.0 | 2.42× faster |
| Array method: max | 3 elements | 359.1 | 148.5 | 2.42× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 310.0 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| absolute | 3 elements | 229.8 | 94.8 | 2.42× faster |
| searchsorted | 1,024 elements | 9,192.5 | 3,787.0 | 2.43× faster |
| Array method: prod | 3 elements | 448.0 | 184.5 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| operator.floordiv | 1,024 elements | 1,262.7 | 519.6 | 2.43× faster |
| bitwise not | 1,024 elements | 445.5 | 183.3 | 2.43× faster |
| invert | 1,024 elements | 447.4 | 183.6 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,800.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,200.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,600.0 | 2.46× faster |
| nonzero | 3 elements | 413.0 | 168.0 | 2.46× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,150.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,100.0 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 487.6 | 197.9 | 2.46× faster |
| diag | 32 elements | 990.0 | 401.5 | 2.47× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,140.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 950.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,200.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 4,200.0 | 2.48× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| array equiv | 1,024 elements | 1,245.5 | 501.5 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,700.0 | 3,100.0 | 2.48× faster |
| integer operator.absolute | 3 elements, int64 | 248.4 | 99.9 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,500.0 | 2.49× faster |
| vstack | 3 elements | 1,257.0 | 504.0 | 2.49× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,450.0 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 453.1 | 181.6 | 2.50× faster |
| 2D vector negation | pre-existing rows | 239.3 | 95.9 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,250.0 | 4,100.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,710.0 | 680.0 | 2.51× faster |
| unravel index | 1,024 elements | 1,795.5 | 713.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| bitwise invert | 1,024 elements | 460.7 | 182.2 | 2.53× faster |
| frombuffer | 1,024 elements | 220.0 | 87.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: index range | 512 × 3, float64 | 17,035.1 | 6,700.0 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 4,300.0 | 1,690.0 | 2.54× faster |
| full | 1,024 elements | 752.0 | 295.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| log | 1,024 elements | 3,652.0 | 1,432.5 | 2.55× faster |
| frombuffer | 3 elements | 222.0 | 87.0 | 2.55× faster |
| log2 | 1,024 elements | 3,632.0 | 1,421.5 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| add | 3 elements | 261.6 | 102.1 | 2.56× faster |
| multiply | 3 elements | 243.3 | 94.7 | 2.57× faster |
| round.decimals | 3 elements | 1,605.0 | 624.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| around.decimals | 3 elements | 1,605.0 | 622.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,300.0 | 2.58× faster |
| shape | 1,024 elements | 182.0 | 70.5 | 2.58× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 460.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,900.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 7,355.0 | 2,840.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| diag | 3 elements | 758.5 | 292.5 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 252.3 | 97.1 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| shape | 3 elements | 182.0 | 70.0 | 2.60× faster |
| around.decimals | 1,024 elements | 2,232.0 | 858.0 | 2.60× faster |
| subtract | 3 elements | 244.2 | 93.8 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,330.0 | 510.0 | 2.61× faster |
| bool | scalar 1,024 | 186.5 | 71.5 | 2.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,150.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| Output reuse: subtract | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| array equal | 1,024 elements | 1,070.0 | 409.0 | 2.62× faster |
| Output reuse: equal | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| Output reuse: sum | 512 × 3, float64 | 4,740.1 | 1,810.0 | 2.62× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,720.0 | 1,420.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 4,500.0 | 2.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,060.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 690.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| bool | scalar 3 | 189.0 | 72.0 | 2.62× faster |
| 3D vector negation | pre-existing rows | 241.7 | 92.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,100.0 | 4,600.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 4,400.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,220.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,250.0 | 2.64× faster |
| arctan2 | 1,024 elements | 8,634.7 | 3,270.2 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,150.0 | 4,600.0 | 2.64× faster |
| round.decimals | 1,024 elements | 2,254.5 | 853.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 820.0 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 850.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,650.0 | 4,400.0 | 2.65× faster |
| sinh | 1,024 elements | 6,767.0 | 2,551.0 | 2.65× faster |
| reshape | 3 elements | 524.0 | 197.5 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 4,400.0 | 2.66× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 4,300.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 690.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,750.0 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 800.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,350.0 | 4,950.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 285.5 | 105.5 | 2.71× faster |
| eye | 32 × 32 | 1,085.5 | 401.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 890.0 | 2.71× faster |
| transpose | 1 × 3 | 329.5 | 121.5 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,150.0 | 1,530.0 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| ones | 1,024 elements | 772.4 | 284.7 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| divmod | 3 elements | 552.0 | 202.5 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,650.0 | 2.73× faster |
| transpose | 16 × 64 | 330.5 | 121.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,850.0 | 4,700.0 | 2.73× faster |
| diagonal | 1 × 3 | 519.5 | 190.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,560.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 4,700.0 | 2.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| diagonal | 32 × 32 | 524.0 | 190.0 | 2.76× faster |
| full like | 1,024 elements | 895.0 | 324.5 | 2.76× faster |
| normalize | 1,024 elements | 1,867.6 | 674.5 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,750.0 | 4,600.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 4,600.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,010.0 | 720.0 | 2.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 393.2 | 140.8 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.0 | 4,600.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,450.5 | 2,300.0 | 2.80× faster |
| count nonzero | 3 elements | 220.5 | 78.5 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,050.0 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.7 | 94.5 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| eye | 2 × 2 | 820.0 | 290.0 | 2.83× faster |
| Array method: any | 3 elements | 730.0 | 258.0 | 2.83× faster |
| array equiv | 3 elements | 1,017.5 | 359.5 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,450.0 | 2.83× faster |
| outer | 1,024 elements | 6,479.5 | 2,287.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| logical xor | 1,024 elements | 898.5 | 317.1 | 2.83× faster |
| 3D vector addition | pre-existing rows | 281.2 | 99.2 | 2.83× faster |
| Arguments: interp period | 512 elements | 9,555.0 | 3,370.0 | 2.84× faster |
| stack | 1,024 elements | 1,879.6 | 662.7 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| sort | 3 elements, non-monotonic | 560.5 | 197.5 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.5 | 950.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D vector addition | pre-existing rows | 265.2 | 92.8 | 2.86× faster |
| Array method: sum | 1,024 elements | 505.6 | 176.8 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 4,450.5 | 2.86× faster |
| nanmax | 1,024 elements, finite/NaN | 1,759.0 | 613.5 | 2.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 170.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,000.0 | 2.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,762.5 | 610.5 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 450.0 | 2.89× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 325.0 | 2.89× faster |
| flip | 1,024 elements | 345.0 | 119.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: std | 512 × 3, float64 | 14,990.0 | 5,160.0 | 2.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,425.0 | 490.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 580.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 490.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,600.0 | 2.92× faster |
| flip | 3 elements | 348.0 | 119.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.0 | 280.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 4,300.0 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 730.0 | 2.93× faster |
| all | 1,024 elements | 1,311.9 | 446.6 | 2.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 350.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 760.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.4 | 94.0 | 2.96× faster |
| 3D vector subtraction | pre-existing rows | 274.8 | 91.8 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| integer power | 1,024 elements, int64 | 1,488.3 | 494.3 | 3.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,550.0 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,300.0 | 3.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 605.0 | 3.02× faster |
| arange | 1,024 elements | 626.8 | 207.2 | 3.03× faster |
| Arguments: std correction | 512 × 3, float64 | 15,000.1 | 4,950.0 | 3.03× faster |
| Array protocol: iter | 3 int64 elements | 476.0 | 156.9 | 3.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,105.0 | 4,975.0 | 3.04× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 270.0 | 3.04× faster |
| fliplr | 3 elements | 273.5 | 90.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| intp | scalar 1,024 | 214.5 | 70.5 | 3.04× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,035.0 | 340.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,450.0 | 5,400.0 | 3.05× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,300.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| isneginf | 1,024 elements | 1,074.5 | 349.5 | 3.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,200.0 | 3.08× faster |
| 2D vector subtraction | pre-existing rows | 278.2 | 90.3 | 3.08× faster |
| integer pow | 1,024 elements, int64 | 1,495.4 | 485.1 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,350.0 | 5,300.0 | 3.08× faster |
| frombuffer.offset | 3 elements | 411.0 | 133.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,750.0 | 2,500.0 | 3.10× faster |
| squeeze | 1 × 3 | 248.0 | 80.0 | 3.10× faster |
| fliplr | 1,024 elements | 278.0 | 89.5 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 280.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,350.5 | 1,400.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 414.0 | 133.0 | 3.11× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.6 | 432.2 | 3.11× faster |
| random.randint | 1,024 elements | 9,177.0 | 2,944.0 | 3.12× faster |
| integer operator.power | 1,024 elements, int64 | 1,512.5 | 484.9 | 3.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 570.0 | 3.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,000.0 | 640.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| trace | 32 × 32 | 792.5 | 253.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 5,100.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| intp | scalar 3 | 222.0 | 70.5 | 3.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| trace | 1 × 3 | 768.0 | 243.5 | 3.15× faster |
| int64 | scalar 3 | 221.0 | 70.0 | 3.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 950.0 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,100.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,150.0 | 5,100.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,795.1 | 4,955.0 | 3.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 310.0 | 3.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,370.0 | 3.19× faster |
| int64 | scalar 1,024 | 222.0 | 69.5 | 3.19× faster |
| positive | 1,024 elements | 631.8 | 197.7 | 3.20× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 512.2 | 160.2 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,240.0 | 700.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,900.0 | 3.20× faster |
| count nonzero | 1,024 elements | 510.0 | 159.0 | 3.21× faster |
| array equal | 3 elements | 879.0 | 274.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 635.0 | 3.21× faster |
| ix  | 1,024 elements | 1,659.3 | 515.8 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,255.0 | 390.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| broadcast arrays | 1,024 elements | 930.0 | 288.5 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,900.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.7 | 157.4 | 3.24× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 502.1 | 155.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,633.0 | 5,428.6 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| flatnonzero | 3 elements | 752.5 | 231.5 | 3.25× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,205.0 | 370.0 | 3.26× faster |
| argmax | 1,024 elements | 1,068.5 | 327.0 | 3.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| stack | 3 elements | 1,425.7 | 434.7 | 3.28× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 536.7 | 163.5 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 3,480.0 | 1,060.0 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 650.0 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,665.5 | 505.5 | 3.29× faster |
| Output reuse: round | 512 × 3, float64 | 990.0 | 300.0 | 3.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,150.0 | 650.0 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| ix  | 3 elements | 1,668.1 | 504.3 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.6 | 159.4 | 3.31× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.1 | 540.0 | 3.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 534.3 | 160.1 | 3.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 2,120.0 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 8,350.0 | 2,500.0 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| integer mod | 1,024 elements, int64 | 1,637.1 | 489.7 | 3.34× faster |
| Output reuse: mean | 512 × 3, float64 | 6,020.0 | 1,800.0 | 3.34× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 230.0 | 3.35× faster |
| broadcast arrays | 3 elements | 929.0 | 276.5 | 3.36× faster |
| Array method: any | 1,024 elements | 879.0 | 261.5 | 3.36× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 2,070.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| random.rand | 3 elements | 439.0 | 130.5 | 3.36× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.3 | 157.5 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| matmul | 3 elements | 477.1 | 141.4 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.3 | 150.9 | 3.38× faster |
| moveaxis | 16 × 64 | 2,117.0 | 626.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 600.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,640.0 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 511.5 | 150.0 | 3.41× faster |
| diff | 1,024 elements | 1,612.0 | 472.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.9 | 149.9 | 3.43× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.3 | 154.3 | 3.43× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 530.6 | 154.5 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| identity | 32 × 32 | 1,471.0 | 425.0 | 3.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,805.0 | 520.1 | 3.47× faster |
| ones like | 1,024 elements | 1,046.5 | 301.5 | 3.47× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.8 | 152.2 | 3.48× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 620.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,183.5 | 626.5 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 529.9 | 152.0 | 3.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| log10 | 1,024 elements | 5,266.5 | 1,502.0 | 3.51× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,725.0 | 491.9 | 3.51× faster |
| cumprod | 1,024 elements | 4,599.8 | 1,308.1 | 3.52× faster |
| 3D vector addition | indexed row, tuple as right operand | 555.2 | 157.4 | 3.53× faster |
| integer remainder | 1,024 elements, int64 | 1,704.5 | 483.1 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 850.0 | 3.53× faster |
| where | 3 elements | 508.5 | 143.9 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,940.5 | 2,243.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.5 | 900.0 | 3.56× faster |
| remainder | 1,024 elements | 4,942.4 | 1,389.4 | 3.56× faster |
| mod | 1,024 elements | 4,915.2 | 1,377.6 | 3.57× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 350.0 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,330.0 | 3.57× faster |
| integer operator.matmul | 3 elements, int64 | 454.4 | 127.1 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Array method: sum | 3 elements | 386.2 | 107.7 | 3.59× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| radians | 1,024 elements | 1,180.4 | 328.2 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,770.0 | 1,320.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,700.0 | 470.0 | 3.62× faster |
| ravel multi index | 3 elements | 619.0 | 171.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 4,700.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| integer divide | 3 elements, int64 | 539.7 | 146.7 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 562.4 | 152.8 | 3.68× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,400.0 | 380.0 | 3.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.1 | 2,440.0 | 3.69× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,020.0 | 1,900.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| vecdot | 3 elements | 410.0 | 110.5 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,790.0 | 1,020.0 | 3.72× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.6 | 118.0 | 3.72× faster |
| hstack | 1,024 elements | 1,334.9 | 359.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,245.0 | 870.0 | 3.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 750.0 | 3.73× faster |
| take | 3 elements | 669.0 | 179.0 | 3.74× faster |
| linspace: dtype=int64 | 512 samples | 4,230.0 | 1,130.0 | 3.74× faster |
| diff | 3 elements | 1,493.5 | 398.5 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 938.0 | 250.0 | 3.75× faster |
| where | 1,024 elements | 1,126.0 | 300.1 | 3.75× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.5 | 111.6 | 3.77× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,395.0 | 370.0 | 3.77× faster |
| fromiter | 1,024 elements | 13,549.5 | 3,590.0 | 3.77× faster |
| 3D vector addition | existing row, tuple as left operand | 448.0 | 118.6 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| rollaxis | 16 × 64 | 526.0 | 139.0 | 3.78× faster |
| integer true divide | 3 elements, int64 | 560.7 | 148.1 | 3.79× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,460.0 | 385.0 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 434.4 | 114.3 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 438.6 | 115.4 | 3.80× faster |
| 2D vector addition | existing row, tuple as left operand | 430.9 | 113.0 | 3.81× faster |
| identity | 2 × 2 | 1,194.0 | 313.0 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 431.9 | 113.2 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.3 | 117.8 | 3.82× faster |
| matmul | 1,024 elements | 884.1 | 231.1 | 3.83× faster |
| broadcast shapes | 3 elements | 950.0 | 248.0 | 3.83× faster |
| rollaxis | 1 × 3 | 531.0 | 138.5 | 3.83× faster |
| split | 1,024 elements | 5,074.5 | 1,322.0 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| squared distance | 1,024 elements | 1,273.2 | 330.9 | 3.85× faster |
| 2D vector addition | existing row, tuple as right operand | 432.9 | 112.1 | 3.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,250.0 | 1,100.0 | 3.86× faster |
| Output reuse: var | 512 × 3, float64 | 14,450.0 | 3,720.0 | 3.88× faster |
| linalg.norm | 1,024 elements | 1,238.7 | 317.8 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.5 | 114.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,950.0 | 500.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 458.5 | 117.4 | 3.91× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 446.8 | 114.2 | 3.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,850.0 | 470.0 | 3.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 900.0 | 3.94× faster |
| isposinf | 1,024 elements | 1,370.5 | 347.0 | 3.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 425.0 | 3.95× faster |
| Array method: all | 3 elements | 605.4 | 153.0 | 3.96× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.0 | 1,000.0 | 3.98× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,340.0 | 3.99× faster |
| expand dims | 1,024 elements | 1,225.0 | 306.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 1,400.0 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,320.0 | 1,330.0 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 559.8 | 139.8 | 4.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,425.0 | 605.0 | 4.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,765.0 | 440.0 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 461.2 | 114.8 | 4.02× faster |
| deg2rad | 1,024 elements | 1,244.1 | 309.2 | 4.02× faster |
| rad2deg | 1,024 elements | 1,183.3 | 293.4 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 1,050.0 | 4.05× faster |
| 3D vector addition | existing row, tuple as right operand | 454.6 | 112.1 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 457.7 | 112.5 | 4.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,850.0 | 700.0 | 4.07× faster |
| repeat | 1,024 elements | 1,855.0 | 455.5 | 4.07× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,610.1 | 3,585.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| expand dims | 3 elements | 1,246.0 | 305.5 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| Arguments: var correction | 512 × 3, float64 | 14,550.0 | 3,560.1 | 4.09× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 890.0 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.5 | 3,000.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| broadcast to | 3 elements | 1,592.5 | 385.5 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,625.0 | 7,380.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 465.2 | 111.8 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| full like | 3 elements | 633.0 | 151.5 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| in-place mod | 1,024 elements | 2,300.0 | 550.0 | 4.18× faster |
| broadcast to | 1,024 elements | 1,592.5 | 380.0 | 4.19× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,955.0 | 7,360.0 | 4.21× faster |
| degrees | 1,024 elements | 1,255.8 | 298.5 | 4.21× faster |
| ptp | 1,024 elements | 1,592.5 | 378.0 | 4.21× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,475.0 | 350.0 | 4.21× faster |
| Output reuse: amax | 512 × 3, float64 | 8,940.0 | 2,120.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 450.0 | 4.22× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 1,015.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 195.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,050.0 | 480.0 | 4.27× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,035.0 | 710.0 | 4.27× faster |
| unique: return index | 512 elements | 9,090.0 | 2,125.0 | 4.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 22,470.0 | 5,210.6 | 4.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,415.0 | 560.0 | 4.31× faster |
| bincount | 1,024 elements | 1,255.5 | 291.0 | 4.31× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,301.0 | 5,151.2 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 900.0 | 4.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| round | 1,024 elements | 821.1 | 188.7 | 4.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,335.0 | 3,520.0 | 4.36× faster |
| clip | 1,024 elements | 1,599.2 | 365.8 | 4.37× faster |
| cumsum | 1,024 elements | 4,440.0 | 1,015.5 | 4.37× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,180.0 | 955.0 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,505.1 | 6,280.0 | 4.38× faster |
| array split | 3 elements | 4,198.5 | 954.5 | 4.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| operator.matmul | 3 elements | 438.0 | 99.5 | 4.40× faster |
| full | 3 elements | 516.5 | 117.0 | 4.41× faster |
| array split | 1,024 elements | 4,748.0 | 1,075.0 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| around | 1,024 elements | 910.0 | 205.5 | 4.43× faster |
| meshgrid | two 3-element vectors | 7,210.0 | 1,627.5 | 4.43× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,620.0 | 1,040.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,450.0 | 1,000.0 | 4.45× faster |
| repeat | 3 elements | 637.5 | 143.0 | 4.46× faster |
| linspace: endpoint=False | 512 samples | 3,040.0 | 680.0 | 4.47× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 190.0 | 4.47× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 290.0 | 4.48× faster |
| zeros like: dtype=bool | 512 elements | 910.0 | 200.0 | 4.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,030.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,630.0 | 6,250.1 | 4.58× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 385.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,550.0 | 2,500.0 | 4.62× faster |
| vecdot | 1,024 elements | 846.0 | 183.0 | 4.62× faster |
| interp.unordered | 3 elements | 562.0 | 121.5 | 4.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,500.0 | 4.64× faster |
| argwhere | 1,024 elements | 3,438.7 | 738.4 | 4.66× faster |
| split | 3 elements | 4,397.5 | 942.0 | 4.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 370.0 | 4.70× faster |
| array | 1,024 elements | 18,609.0 | 3,954.1 | 4.71× faster |
| interp | 3 elements | 560.5 | 119.0 | 4.71× faster |
| dot | 3 elements | 348.6 | 73.9 | 4.72× faster |
| 2D vector cross product | pre-existing rows | 344.5 | 73.0 | 4.72× faster |
| 3D vector dot product | pre-existing rows | 349.0 | 73.9 | 4.72× faster |
| 2D vector dot product | pre-existing rows | 350.6 | 74.1 | 4.73× faster |
| interp | 1,024 elements | 3,281.0 | 691.5 | 4.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: stack | 512 × 3, float64 | 5,000.0 | 1,050.0 | 4.76× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,435.0 | 510.0 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 980.0 | 4.81× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 610.0 | 4.85× faster |
| prod | 1,024 elements | 2,209.0 | 454.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 360.0 | 4.89× faster |
| distance | 1,024 elements | 1,819.1 | 371.3 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 370.0 | 4.92× faster |
| dot | 1,024 elements | 785.1 | 159.0 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.0 | 500.0 | 4.94× faster |
| operator.matmul | 1,024 elements | 886.0 | 179.0 | 4.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 690.0 | 4.96× faster |
| inner | 3 elements | 458.5 | 92.5 | 4.96× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,810.0 | 4.98× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| inner | 1,024 elements | 898.5 | 178.5 | 5.03× faster |
| Array method: mean | 1,024 elements | 1,599.5 | 317.0 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 1,010.0 | 200.0 | 5.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 950.0 | 5.05× faster |
| Output reuse: round | 8 × 3, float64 | 760.0 | 150.0 | 5.07× faster |
| squared length | 1,024 elements | 830.1 | 163.7 | 5.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,500.0 | 5.08× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 720.0 | 5.08× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,250.0 | 2,400.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 390.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: take | 512 × 3, float64 | 2,175.0 | 420.0 | 5.18× faster |
| nonzero | 1,024 elements | 2,289.5 | 442.0 | 5.18× faster |
| Output reuse: sum | 8 × 3, float64 | 1,295.0 | 250.0 | 5.18× faster |
| argmin | 1,024 elements | 1,070.0 | 206.0 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 1,900.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| amax | 1,024 elements | 1,042.8 | 198.8 | 5.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,995.0 | 1,330.0 | 5.26× faster |
| amin | 1,024 elements | 1,034.4 | 196.2 | 5.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 900.0 | 5.28× faster |
| flatnonzero | 1,024 elements | 2,676.0 | 506.0 | 5.29× faster |
| hstack | 3 elements | 896.2 | 169.2 | 5.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,840.0 | 535.0 | 5.31× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,685.0 | 500.0 | 5.37× faster |
| Output reuse: amax | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| Array method: mean | 3 elements | 1,424.0 | 261.5 | 5.45× faster |
| squared length | 3 elements | 383.8 | 69.9 | 5.49× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| determinant | 32 × 32 | 6,573.4 | 1,187.8 | 5.53× faster |
| Arguments: unique options | 512 elements | 16,610.0 | 3,000.0 | 5.54× faster |
| diagflat | 32 elements | 2,553.5 | 461.0 | 5.54× faster |
| linalg.det | 32 × 32 | 6,634.4 | 1,196.1 | 5.55× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,110.1 | 920.0 | 5.55× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 230.0 | 5.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 290.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 3D vector squared length | pre-existing rows | 398.0 | 70.5 | 5.65× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 240.0 | 5.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 340.0 | 5.68× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,085.0 | 190.0 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,970.0 | 515.0 | 5.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| isclose | 1,024 elements | 10,268.0 | 1,772.5 | 5.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,189.8 | 204.8 | 5.81× faster |
| Output reuse: amin | 512 × 3, float64 | 8,725.0 | 1,500.0 | 5.82× faster |
| ravel multi index | 1,024 elements | 3,746.5 | 644.0 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| ones | 3 elements | 569.6 | 97.8 | 5.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,080.0 | 185.0 | 5.84× faster |
| 2D vector squared length | pre-existing rows | 405.6 | 69.2 | 5.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.0 | 880.0 | 5.88× faster |
| argmax | 3 elements | 776.0 | 131.5 | 5.90× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,100.0 | 5.90× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,160.1 | 3,060.0 | 5.93× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 475.0 | 5.96× faster |
| around | 3 elements | 733.5 | 123.0 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 800.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,245.0 | 1,700.0 | 6.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,120.0 | 1,670.0 | 6.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,060.0 | 500.0 | 6.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,880.0 | 470.0 | 6.13× faster |
| zeros like | 1,024 elements | 967.1 | 157.8 | 6.13× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,375.0 | 2,500.1 | 6.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 180.0 | 6.17× faster |
| sum | 1,024 elements | 1,123.6 | 182.1 | 6.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,805.0 | 1,750.0 | 6.17× faster |
| unique: return index | 8 elements | 2,970.0 | 480.0 | 6.19× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,900.0 | 6.32× faster |
| ones like | 3 elements | 794.5 | 125.0 | 6.36× faster |
| argmin | 3 elements | 792.5 | 124.5 | 6.37× faster |
| outer | 3 elements | 1,083.0 | 169.5 | 6.39× faster |
| linspace: dtype=int64 | 8 samples | 3,470.0 | 540.0 | 6.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| diagflat | 3 elements | 2,322.5 | 358.5 | 6.48× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,665.0 | 1,180.0 | 6.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,150.0 | 1,100.0 | 6.50× faster |
| tile | 1,024 elements | 2,221.0 | 340.5 | 6.52× faster |
| random.uniform | 3 elements | 1,131.5 | 173.0 | 6.54× faster |
| linspace: dtype=float64 | 8 samples | 3,010.0 | 460.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 200.0 | 6.55× faster |
| linspace | 1,024 elements | 3,130.9 | 474.7 | 6.60× faster |
| searchsorted | 3 elements | 644.0 | 97.0 | 6.64× faster |
| argsort | 3 elements, non-monotonic | 890.0 | 134.0 | 6.64× faster |
| round | 3 elements | 675.2 | 101.6 | 6.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 260.0 | 6.77× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,850.0 | 6.81× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 1,800.5 | 6.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| ptp | 3 elements | 1,385.5 | 200.0 | 6.93× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,550.0 | 1,800.0 | 6.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,700.0 | 1,100.0 | 7.00× faster |
| allclose | 1,024 elements | 11,534.5 | 1,645.5 | 7.01× faster |
| linspace: retstep=True | 8 samples | 2,770.0 | 395.0 | 7.01× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| linspace: dtype=bool | 8 samples | 3,270.0 | 460.0 | 7.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,785.0 | 250.0 | 7.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| zeros like | 3 elements | 736.6 | 102.7 | 7.17× faster |
| linspace: endpoint=False | 8 samples | 2,605.0 | 360.0 | 7.24× faster |
| any | 3 elements | 1,194.0 | 163.0 | 7.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,520.0 | 480.0 | 7.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,330.0 | 180.0 | 7.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,075.1 | 3,650.0 | 7.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,060.1 | 3,640.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,700.0 | 1,700.0 | 7.47× faster |
| Arguments: interp period | 8 elements | 6,060.1 | 810.0 | 7.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| cumsum | 3 elements | 1,026.5 | 135.5 | 7.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 900.0 | 7.61× faster |
| nansum | 1,024 elements, finite/NaN | 4,397.5 | 575.5 | 7.64× faster |
| isneginf | 3 elements | 826.5 | 107.5 | 7.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,480.1 | 3,440.0 | 7.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,690.0 | 3,690.0 | 7.78× faster |
| prod | 3 elements | 971.0 | 124.5 | 7.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,695.0 | 3,670.0 | 7.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,065.0 | 3,660.0 | 7.94× faster |
| mean | 1,024 elements | 1,874.0 | 234.5 | 7.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| indices | 2 × 2 | 1,666.5 | 208.0 | 8.01× faster |
| cumprod | 3 elements | 998.9 | 124.1 | 8.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 900.0 | 8.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,330.0 | 3,630.0 | 8.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 850.0 | 8.12× faster |
| interp.unordered | 1,024 elements | 42,055.0 | 5,177.5 | 8.12× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,820.0 | 3,420.0 | 8.13× faster |
| sum | 3 elements | 940.4 | 115.2 | 8.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 900.0 | 8.17× faster |
| amax | 3 elements | 948.7 | 115.8 | 8.19× faster |
| 2D vector squared distance | pre-existing rows | 605.8 | 73.4 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 607.3 | 73.0 | 8.32× faster |
| amin | 3 elements | 907.0 | 107.8 | 8.41× faster |
| any | 1,024 elements | 1,398.0 | 164.5 | 8.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,800.0 | 800.0 | 8.50× faster |
| interp.periodic | 3 elements | 5,602.0 | 655.5 | 8.55× faster |
| squared distance | 3 elements | 649.9 | 75.8 | 8.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,750.0 | 900.0 | 8.61× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| var | 1,024 elements | 5,581.0 | 634.5 | 8.80× faster |
| std | 1,024 elements | 5,966.0 | 675.5 | 8.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 260.0 | 8.92× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 545.0 | 8.95× faster |
| cross | 1,024 × 3 | 16,094.0 | 1,791.3 | 8.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| roll | 1,024 elements | 4,598.5 | 508.0 | 9.05× faster |
| sin | 1,024 elements | 3,930.4 | 431.5 | 9.11× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| fabs | 1,024 elements | 2,120.5 | 231.5 | 9.16× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector length (norm) | pre-existing rows | 747.6 | 80.2 | 9.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,335.0 | 250.0 | 9.34× faster |
| 2D vector length (norm) | pre-existing rows | 745.6 | 79.8 | 9.34× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 250.0 | 9.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 16,135.0 | 1,720.0 | 9.38× faster |
| linalg.norm | 3 elements | 748.2 | 79.5 | 9.41× faster |
| clip | 3 elements | 1,379.8 | 145.9 | 9.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,900.0 | 940.0 | 9.47× faster |
| isposinf | 3 elements | 1,051.5 | 110.5 | 9.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| distance | 3 elements | 1,061.1 | 109.3 | 9.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 170.0 | 9.76× faster |
| all | 3 elements | 1,126.7 | 113.8 | 9.90× faster |
| Output reuse: all | 512 × 3, float64 | 5,015.0 | 505.0 | 9.93× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,550.0 | 650.0 | 10.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 700.0 | 10.14× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,622.0 | 1,888.0 | 10.39× faster |
| tan | 1,024 elements | 4,629.2 | 444.3 | 10.42× faster |
| nansum | 3 elements, finite/NaN | 2,320.5 | 220.5 | 10.52× faster |
| cos | 1,024 elements | 4,325.0 | 409.9 | 10.55× faster |
| 2D vector distance | pre-existing rows | 1,110.1 | 104.1 | 10.66× faster |
| 3D vector distance | pre-existing rows | 1,112.5 | 104.1 | 10.69× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 480.0 | 10.92× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 280.0 | 10.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,035.0 | 185.0 | 11.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,505.0 | 500.0 | 11.01× faster |
| mean | 3 elements | 1,724.5 | 156.5 | 11.02× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,752.0 | 1,675.5 | 11.19× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,745.0 | 240.0 | 11.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,070.0 | 1,125.0 | 11.62× faster |
| linalg.det | 3 × 3 | 1,610.5 | 137.6 | 11.70× faster |
| random.randint | 3 elements | 2,768.0 | 233.5 | 11.85× faster |
| determinant | 3 × 3 | 1,546.2 | 130.1 | 11.88× faster |
| linspace | 3 elements | 2,423.9 | 200.6 | 12.08× faster |
| Arguments: unique equal nan | 8 elements | 5,050.0 | 400.0 | 12.62× faster |
| 3D vector normalization | pre-existing rows | 1,184.8 | 91.8 | 12.91× faster |
| normalize | 3 elements | 1,221.7 | 94.5 | 12.93× faster |
| unique: return counts | 8 elements | 5,440.0 | 420.0 | 12.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,650.0 | 2,280.0 | 13.00× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,690.0 | 590.0 | 13.03× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,050.1 | 2,220.0 | 13.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,995.0 | 2,210.0 | 13.12× faster |
| roll | 3 elements | 4,238.0 | 322.0 | 13.16× faster |
| argwhere | 3 elements | 1,535.7 | 115.9 | 13.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,400.0 | 2,200.0 | 13.36× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,075.1 | 2,250.0 | 13.37× faster |
| tile | 3 elements | 2,063.5 | 153.0 | 13.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,685.0 | 2,190.0 | 13.55× faster |
| 2D vector normalization | pre-existing rows | 1,261.5 | 91.3 | 13.82× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,210.1 | 660.0 | 13.95× faster |
| Arguments: var correction | 8 × 3, float64 | 5,330.0 | 380.0 | 14.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,125.0 | 2,280.0 | 14.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,315.0 | 590.0 | 14.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,750.0 | 2,250.0 | 14.56× faster |
| nanmax | 3 elements, finite/NaN | 1,680.5 | 112.5 | 14.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,685.0 | 380.0 | 14.96× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 375.0 | 14.99× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 350.0 | 15.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 360.0 | 15.50× faster |
| Array protocol: contains | 3 int64 elements | 1,017.0 | 65.3 | 15.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,980.0 | 380.0 | 15.74× faster |
| nanmin | 3 elements, finite/NaN | 1,698.5 | 107.0 | 15.87× faster |
| Arguments: unique options | 8 elements | 9,385.0 | 590.0 | 15.91× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,725.1 | 1,590.0 | 16.18× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,195.0 | 1,680.0 | 16.19× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,785.1 | 1,640.0 | 16.94× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,975.0 | 1,650.0 | 16.95× faster |
| unique | 1,024 elements | 8,626.3 | 481.2 | 17.93× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,205.0 | 860.0 | 18.84× faster |
| unique | 3 elements | 4,900.0 | 235.9 | 20.77× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,625.0 | 710.0 | 27.64× faster |
| isclose | 3 elements | 8,439.5 | 287.5 | 29.35× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,030.0 | 745.0 | 30.91× faster |
| unique: axis=0, return counts | 512 × 2 | 141,415.1 | 4,520.1 | 31.29× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,095.1 | 4,810.0 | 32.24× faster |
| std | 3 elements | 5,168.5 | 157.0 | 32.92× faster |
| unique: axis=0, return counts | 8 × 2 | 19,255.1 | 560.0 | 34.38× faster |
| unique: axis=0, return index | 8 × 2 | 18,975.0 | 550.0 | 34.50× faster |
| unique: axis=0, return index | 512 × 2 | 147,825.1 | 4,080.0 | 36.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 197,905.3 | 5,340.0 | 37.06× faster |
| var | 3 elements | 4,797.0 | 116.0 | 41.35× faster |
| allclose | 3 elements | 9,613.5 | 149.5 | 64.30× faster |
| cross | 3 elements | 10,996.0 | 95.6 | 115.02× faster |
| Array protocol: repr | 3 int64 elements | 12,993.0 | 107.6 | 120.75× faster |
| 3D vector cross product | pre-existing rows | 11,576.0 | 95.2 | 121.60× faster |
| coplanar | 4 points | 14,214.0 | 54.0 | 263.22× faster |
| coplanar | 1,024 points | 699,108.0 | 1,028.5 | 679.74× faster |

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
