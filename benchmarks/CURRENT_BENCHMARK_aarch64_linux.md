# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:58 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.13× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 66.5 | 70.0 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 55.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 69.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 70.5 | 71.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Array method: tolist | 1,024 elements | 16,357.0 | 16,275.0 | 1.01× faster |
| Array method: tolist | 3 elements | 127.8 | 126.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 214.2 | 206.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 94,416.5 | 90,617.0 | 1.04× faster |
| Array method: transpose | 1,024 elements | 187.0 | 175.5 | 1.07× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.5 | 216.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,648.0 | 70,166.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.4 | 1.11× faster |
| Array method: reshape | 1,024 elements | 167.8 | 150.9 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,802.5 | 53,725.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 266.1 | 237.8 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,391.3 | 1,234.3 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,221.8 | 1,075.6 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,565.0 | 66,363.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 153.5 | 131.5 | 1.17× faster |
| Array method: transpose | 3 elements | 193.0 | 165.0 | 1.17× faster |
| zeros | 1,024 elements | 211.6 | 174.9 | 1.21× faster |
| empty | 1,024 elements | 140.8 | 114.5 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.0 | 10,500.0 | 1.25× faster |
| Array method: ravel | 3 elements | 113.8 | 91.3 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,120.0 | 10,470.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 113.9 | 90.5 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,340.0 | 10,505.0 | 1.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| nvarray | 3 elements | 129.6 | 98.8 | 1.31× faster |
| Array method: reshape | 3 elements | 168.2 | 127.3 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| nvarray | 1,024 elements | 202.0 | 147.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| multiply | 1,024 elements | 434.9 | 315.8 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 520.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,600.0 | 1.41× faster |
| zeros | 3 elements | 134.3 | 94.7 | 1.42× faster |
| maximum | 1,024 elements | 438.4 | 308.9 | 1.42× faster |
| add | 1,024 elements | 459.1 | 323.1 | 1.42× faster |
| empty | 3 elements | 124.4 | 87.4 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 475.1 | 1.43× faster |
| sqrt | 1,024 elements | 579.7 | 403.5 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.0 | 5,150.0 | 1.44× faster |
| random.seed | seed value | 1,377.5 | 951.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,701.0 | 1,854.1 | 1.46× faster |
| var | 1,024 elements | 5,558.0 | 3,806.0 | 1.46× faster |
| isinf | 1,024 elements | 366.0 | 250.5 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| array | 3 elements | 215.0 | 145.9 | 1.47× faster |
| minimum | 1,024 elements | 452.0 | 304.2 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 405.0 | 270.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,320.0 | 1.50× faster |
| bincount | 3 elements | 239.0 | 159.0 | 1.50× faster |
| var | 3 elements | 4,797.5 | 3,170.5 | 1.51× faster |
| float64 | scalar 1,024 | 123.5 | 81.5 | 1.52× faster |
| integer less | 1,024 elements, int64 | 395.4 | 260.8 | 1.52× faster |
| Array method: copy | 1,024 elements | 315.9 | 207.9 | 1.52× faster |
| arcsin | 1,024 elements | 4,091.5 | 2,692.5 | 1.52× faster |
| arctan | 1,024 elements | 3,381.0 | 2,223.5 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 396.6 | 260.2 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 305.0 | 200.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 398.7 | 261.1 | 1.53× faster |
| integer operator.greater | 1,024 elements, int64 | 420.5 | 274.7 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 417.4 | 271.8 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 665.0 | 430.0 | 1.55× faster |
| greater | 1,024 elements | 407.1 | 262.6 | 1.55× faster |
| mod | 3 elements | 254.0 | 163.8 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| greater equal | 1,024 elements | 410.5 | 264.5 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 3,750.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 3,985.0 | 1.56× faster |
| random.rand | 1,024 elements | 3,882.0 | 2,488.0 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 484.0 | 309.6 | 1.56× faster |
| radians | 3 elements | 224.4 | 143.5 | 1.56× faster |
| integer operator.less | 1,024 elements, int64 | 427.1 | 272.6 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 675.1 | 430.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| remainder | 3 elements | 254.9 | 162.2 | 1.57× faster |
| deg2rad | 3 elements | 218.6 | 139.1 | 1.57× faster |
| bitwise and | 1,024 elements | 493.2 | 313.8 | 1.57× faster |
| equal | 1,024 elements | 414.8 | 263.2 | 1.58× faster |
| take | 1,024 elements | 1,312.5 | 831.5 | 1.58× faster |
| Array method: copy | 3 elements | 173.2 | 109.7 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 418.9 | 265.1 | 1.58× faster |
| iterable | 1,024 elements | 111.5 | 70.5 | 1.58× faster |
| integer multiply | 1,024 elements, int64 | 612.1 | 386.6 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.4 | 265.1 | 1.59× faster |
| iterable | 3 elements | 112.0 | 70.5 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 419.8 | 263.8 | 1.59× faster |
| Array method: all | 1,024 elements | 773.0 | 485.1 | 1.59× faster |
| indices | 32 × 32 | 2,346.5 | 1,471.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| floor divide | 1,024 elements | 4,886.3 | 3,044.2 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| fabs | 3 elements | 247.0 | 153.5 | 1.61× faster |
| less | 1,024 elements | 422.4 | 262.4 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,815.0 | 3,610.0 | 1.61× faster |
| fmax | 1,024 elements | 455.0 | 281.5 | 1.62× faster |
| fmin | 1,024 elements | 454.0 | 280.5 | 1.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,530.0 | 4,650.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,494.8 | 1,539.6 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 424.0 | 261.4 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 9,200.0 | 1.63× faster |
| less equal | 1,024 elements | 431.3 | 264.5 | 1.63× faster |
| degrees | 3 elements | 227.4 | 139.4 | 1.63× faster |
| not equal | 1,024 elements | 446.5 | 273.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| trunc | 3 elements | 236.5 | 144.5 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| isnan | 1,024 elements | 415.0 | 252.5 | 1.64× faster |
| Array method: flatten | 1,024 elements | 334.4 | 203.4 | 1.64× faster |
| integer not equal | 1,024 elements, int64 | 450.6 | 274.0 | 1.64× faster |
| Output reuse: degrees | 8 × 3, float64 | 305.0 | 185.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| signbit | 1,024 elements | 328.0 | 198.0 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.5 | 293.1 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,235.0 | 3,150.0 | 1.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.1 | 132.4 | 1.66× faster |
| integer operator.multiply | 1,024 elements, int64 | 634.9 | 381.7 | 1.66× faster |
| operator.xor | 1,024 elements | 483.2 | 290.2 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 450.0 | 1.67× faster |
| in-place power | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 480.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| rad2deg | 3 elements | 218.0 | 129.6 | 1.68× faster |
| concatenate | 1,024 elements | 674.5 | 400.5 | 1.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Array method: flatten | 3 elements | 186.2 | 110.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 830.0 | 490.0 | 1.69× faster |
| Output reuse: isinf | 512 × 3, float64 | 475.0 | 280.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| isfinite | 1,024 elements | 359.0 | 211.5 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 580.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 845.0 | 495.0 | 1.71× faster |
| fmin.different | 1,024 elements | 420.0 | 246.0 | 1.71× faster |
| trunc | 1,024 elements | 383.0 | 224.0 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 730.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 511.7 | 298.8 | 1.71× faster |
| bitwise xor | 1,024 elements | 502.4 | 293.3 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| divide | 3 elements | 238.7 | 139.1 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,130.0 | 1.72× faster |
| bitwise or | 1,024 elements | 522.9 | 304.3 | 1.72× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| true divide | 3 elements | 238.7 | 138.7 | 1.72× faster |
| integer add | 3 elements, int64 | 255.5 | 148.2 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 519.4 | 300.9 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| fmin | 3 elements | 271.0 | 156.0 | 1.74× faster |
| logical or | 1,024 elements | 749.4 | 430.3 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 421.3 | 240.7 | 1.75× faster |
| integer multiply | 3 elements, int64 | 239.9 | 136.8 | 1.75× faster |
| arcsinh | 1,024 elements | 7,122.0 | 4,059.5 | 1.75× faster |
| integer add | 1,024 elements, int64 | 478.2 | 272.3 | 1.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,290.0 | 4,150.0 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 444.1 | 252.5 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,150.0 | 5,200.0 | 1.76× faster |
| divide | 1,024 elements | 462.9 | 263.0 | 1.76× faster |
| floor divide | 3 elements | 270.5 | 153.6 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,900.0 | 1.76× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| logical and | 1,024 elements | 788.8 | 445.9 | 1.77× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,055.0 | 1.77× faster |
| empty like | 3 elements | 203.5 | 114.5 | 1.78× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| fromiter | 3 elements | 432.0 | 243.0 | 1.78× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 275.0 | 1.78× faster |
| integer operator.not equal | 1,024 elements, int64 | 465.3 | 261.0 | 1.78× faster |
| true divide | 1,024 elements | 462.8 | 258.9 | 1.79× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 465.0 | 260.0 | 1.79× faster |
| rint | 1,024 elements | 381.0 | 213.0 | 1.79× faster |
| exp | 1,024 elements | 3,172.5 | 1,772.0 | 1.79× faster |
| ndim | 1,024 elements | 159.5 | 89.0 | 1.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 730.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| arctan2 | 3 elements | 257.7 | 143.0 | 1.80× faster |
| integer negative | 1,024 elements, int64 | 354.8 | 196.7 | 1.80× faster |
| subtract | 1,024 elements | 434.2 | 240.3 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,220.0 | 1.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,356.7 | 2,407.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 330.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| sinh | 3 elements | 250.0 | 137.5 | 1.82× faster |
| ndim | 3 elements | 160.0 | 88.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| integer divmod | 3 elements, int64 | 536.8 | 294.2 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,510.0 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 985.0 | 1.84× faster |
| operator.divmod | 3 elements | 569.8 | 310.0 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,150.0 | 1.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 905.0 | 490.0 | 1.85× faster |
| log10 | 3 elements | 254.0 | 137.5 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 265.0 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| 3D vector component-wise division | pre-existing rows | 263.2 | 142.2 | 1.85× faster |
| Output reuse: divide | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| negative | 1,024 elements | 375.1 | 202.2 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 5,970.0 | 1.86× faster |
| integer divide | 1,024 elements, int64 | 1,212.2 | 651.8 | 1.86× faster |
| integer operator.add | 1,024 elements, int64 | 481.5 | 258.5 | 1.86× faster |
| logical not | 1,024 elements | 671.5 | 360.5 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,880.0 | 4,230.0 | 1.86× faster |
| integer true divide | 1,024 elements, int64 | 1,211.9 | 650.3 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| square | 1,024 elements | 416.5 | 223.0 | 1.87× faster |
| fmax | 3 elements | 286.0 | 153.0 | 1.87× faster |
| arcsinh | 3 elements | 262.0 | 140.0 | 1.87× faster |
| rint | 3 elements | 237.0 | 126.5 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,150.0 | 1.87× faster |
| concatenate | 3 elements | 394.5 | 210.5 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,170.0 | 3,820.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 820.0 | 1.88× faster |
| arcsin | 3 elements | 241.0 | 128.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| absolute | 1,024 elements | 367.3 | 194.4 | 1.89× faster |
| expm1 | 3 elements | 242.0 | 128.0 | 1.89× faster |
| logical xor | 3 elements | 247.5 | 130.9 | 1.89× faster |
| ceil | 1,024 elements | 364.1 | 192.5 | 1.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 295.0 | 1.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D vector component-wise division | pre-existing rows | 265.5 | 139.6 | 1.90× faster |
| logical or | 3 elements | 246.7 | 129.6 | 1.90× faster |
| integer floor divide | 3 elements, int64 | 239.8 | 125.9 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| signbit | 3 elements | 236.0 | 123.5 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,304.0 | 679.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| square | 3 elements | 250.0 | 130.0 | 1.92× faster |
| integer power | 3 elements, int64 | 240.0 | 124.7 | 1.92× faster |
| log2 | 3 elements | 249.5 | 129.5 | 1.93× faster |
| abs | 1,024 elements | 371.0 | 192.5 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| integer pow | 3 elements, int64 | 239.6 | 124.2 | 1.93× faster |
| Array method: astype | 3 elements | 226.3 | 117.3 | 1.93× faster |
| log1p | 3 elements | 262.5 | 136.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 435.0 | 1.93× faster |
| arctan | 3 elements | 240.5 | 124.5 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 150.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 120.5 | 1.93× faster |
| isinf | 3 elements | 240.0 | 124.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,800.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 630.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| random.uniform | 1,024 elements | 4,880.0 | 2,518.0 | 1.94× faster |
| left shift | 3 elements | 248.8 | 128.3 | 1.94× faster |
| integer subtract | 3 elements, int64 | 256.8 | 132.4 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,750.0 | 900.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 5,700.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| log | 3 elements | 253.5 | 130.0 | 1.95× faster |
| hypot | 3 elements | 245.7 | 125.9 | 1.95× faster |
| frombuffer.writable | 1,024 elements | 187.5 | 96.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 215.0 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 435.0 | 1.95× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 265.0 | 1.96× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 785.0 | 400.0 | 1.96× faster |
| exp | 3 elements | 241.5 | 123.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 610.0 | 1.97× faster |
| expm1 | 1,024 elements | 3,781.0 | 1,922.0 | 1.97× faster |
| isfinite | 3 elements | 244.0 | 124.0 | 1.97× faster |
| fmin.different | 3 elements | 238.5 | 121.0 | 1.97× faster |
| copy | 1,024 elements | 518.0 | 262.5 | 1.97× faster |
| frombuffer.writable | 3 elements | 187.5 | 95.0 | 1.97× faster |
| isnan | 3 elements | 247.0 | 125.0 | 1.98× faster |
| integer greater | 3 elements, int64 | 241.6 | 122.2 | 1.98× faster |
| operator.floordiv | 3 elements | 263.1 | 132.8 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,335.0 | 3,700.0 | 1.98× faster |
| integer operator.negative | 1,024 elements, int64 | 380.1 | 191.6 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,300.0 | 1.98× faster |
| column stack | 1,024 elements | 1,692.5 | 852.5 | 1.99× faster |
| Array method: max | 1,024 elements | 464.8 | 234.1 | 1.99× faster |
| integer mod | 3 elements, int64 | 258.1 | 129.9 | 1.99× faster |
| integer operator.add | 3 elements, int64 | 266.4 | 134.0 | 1.99× faster |
| bitwise xor | 3 elements | 242.6 | 121.8 | 1.99× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 250.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 377.0 | 188.0 | 2.01× faster |
| bitwise or | 3 elements | 242.4 | 120.6 | 2.01× faster |
| sign | 1,024 elements | 705.2 | 350.2 | 2.01× faster |
| floor | 1,024 elements | 369.7 | 183.2 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 5,400.0 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 500.0 | 2.02× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| empty like | 1,024 elements | 232.5 | 114.5 | 2.03× faster |
| integer operator.multiply | 3 elements, int64 | 263.9 | 129.9 | 2.03× faster |
| logical and | 3 elements | 248.7 | 122.3 | 2.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 780.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| integer minimum | 3 elements, int64 | 241.4 | 118.2 | 2.04× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer equal | 3 elements, int64 | 242.3 | 117.9 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| sin | 3 elements | 220.9 | 107.1 | 2.06× faster |
| Array method: min | 1,024 elements | 479.6 | 232.5 | 2.06× faster |
| minimum | 3 elements | 249.8 | 121.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,055.0 | 510.0 | 2.07× faster |
| integer greater equal | 3 elements, int64 | 244.8 | 118.3 | 2.07× faster |
| integer operator.subtract | 3 elements, int64 | 281.0 | 135.7 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 275.0 | 2.07× faster |
| integer not equal | 3 elements, int64 | 253.5 | 122.3 | 2.07× faster |
| right shift | 3 elements | 255.6 | 123.2 | 2.07× faster |
| Array method: astype | 1,024 elements | 477.8 | 230.3 | 2.07× faster |
| bitwise and | 3 elements | 254.8 | 122.8 | 2.07× faster |
| integer less equal | 3 elements, int64 | 242.1 | 116.6 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| less | 3 elements | 252.6 | 121.6 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer less | 3 elements, int64 | 241.6 | 115.9 | 2.08× faster |
| arccos | 3 elements | 221.7 | 106.3 | 2.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,800.0 | 2.09× faster |
| log1p | 1,024 elements | 5,245.5 | 2,513.0 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,700.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| integer positive | 3 elements, int64 | 212.5 | 101.6 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 4,835.0 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,850.0 | 2,790.0 | 2.10× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| right shift | 1,024 elements | 541.8 | 258.2 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,420.0 | 1,150.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| cos | 3 elements | 230.5 | 109.0 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 690.0 | 2.12× faster |
| copy | 3 elements | 354.5 | 167.5 | 2.12× faster |
| integer absolute | 3 elements, int64 | 219.7 | 103.7 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 438.4 | 206.8 | 2.12× faster |
| greater equal | 3 elements | 250.4 | 118.0 | 2.12× faster |
| left shift | 1,024 elements | 511.7 | 241.0 | 2.12× faster |
| logical not | 3 elements | 224.7 | 105.8 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| in-place left shift | 3 elements | 850.0 | 400.0 | 2.12× faster |
| not equal | 3 elements | 261.1 | 122.7 | 2.13× faster |
| equal | 3 elements | 249.3 | 116.9 | 2.13× faster |
| maximum | 3 elements | 250.2 | 117.3 | 2.13× faster |
| integer maximum | 3 elements, int64 | 251.9 | 118.0 | 2.13× faster |
| less equal | 3 elements | 262.2 | 122.8 | 2.14× faster |
| tan | 3 elements | 232.0 | 108.6 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| positive | 3 elements | 229.4 | 107.1 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,600.0 | 2.14× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| isscalar | 1,024 elements | 528.5 | 246.5 | 2.14× faster |
| integer negative | 3 elements, int64 | 213.3 | 99.4 | 2.15× faster |
| bitwise invert | 3 elements | 213.3 | 99.3 | 2.15× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| invert | 3 elements | 225.2 | 104.6 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 5,400.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,650.0 | 5,400.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| sign | 3 elements | 220.0 | 101.8 | 2.16× faster |
| isscalar | 3 elements | 529.5 | 245.0 | 2.16× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 490.0 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 274.1 | 126.7 | 2.16× faster |
| size | 3 elements | 197.0 | 91.0 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,950.0 | 3,200.0 | 2.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.2 | 123.9 | 2.17× faster |
| greater | 3 elements | 255.3 | 117.3 | 2.18× faster |
| integer abs | 3 elements, int64 | 214.4 | 98.5 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 254.4 | 116.5 | 2.18× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.1 | 122.2 | 2.19× faster |
| copysign | 1,024 elements | 706.5 | 323.0 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 4,270.0 | 1,950.3 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 276.2 | 126.0 | 2.19× faster |
| interp.periodic | 1,024 elements | 24,601.5 | 11,208.5 | 2.19× faster |
| arange | 3 elements | 270.6 | 123.2 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 438.6 | 199.5 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| operator.right shift | 1,024 elements | 564.2 | 255.2 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 6,000.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| size | 1,024 elements | 200.0 | 90.0 | 2.22× faster |
| operator.right shift | 3 elements | 267.1 | 120.1 | 2.22× faster |
| operator.xor | 3 elements | 266.9 | 119.9 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,100.0 | 2.23× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| operator.left shift | 1,024 elements | 527.4 | 236.7 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 3D vector absolute value | pre-existing rows | 217.6 | 97.5 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 4,500.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,400.0 | 2.23× faster |
| vstack | 1,024 elements | 1,618.0 | 723.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| reshape | 1,024 elements | 544.5 | 243.0 | 2.24× faster |
| operator.left shift | 3 elements | 272.3 | 121.5 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,700.0 | 2.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,015.0 | 450.0 | 2.26× faster |
| sqrt | 3 elements | 213.9 | 94.8 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 461.3 | 204.3 | 2.26× faster |
| bitwise not | 3 elements | 225.4 | 99.7 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| atleast 1d | 3 elements | 205.5 | 90.5 | 2.27× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,020.0 | 2.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,350.0 | 8,500.0 | 2.28× faster |
| integer operator.equal | 3 elements, int64 | 267.1 | 117.3 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,250.0 | 2.28× faster |
| abs | 3 elements | 218.0 | 95.6 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 265.6 | 116.3 | 2.28× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| column stack | 3 elements | 1,122.0 | 490.5 | 2.29× faster |
| bitwise invert | 1,024 elements | 447.8 | 195.6 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 265.8 | 115.9 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 265.6 | 115.7 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 218.1 | 95.0 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 268.7 | 116.9 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| absolute | 3 elements | 217.5 | 94.4 | 2.30× faster |
| floor | 3 elements | 216.4 | 93.9 | 2.30× faster |
| integer floor divide | 1,024 elements, int64 | 1,186.5 | 514.4 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| atleast 2d | 1,024 elements | 381.0 | 165.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 208.0 | 90.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| negative | 3 elements | 219.7 | 95.0 | 2.31× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,380.0 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer operator.positive | 1,024 elements, int64 | 455.1 | 196.5 | 2.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,060.0 | 1,320.0 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| atleast 2d | 3 elements | 385.0 | 165.5 | 2.33× faster |
| result type | 3 elements | 165.5 | 71.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Array method: min | 3 elements | 358.2 | 153.4 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,710.0 | 2.34× faster |
| unravel index | 3 elements | 504.5 | 215.5 | 2.34× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.5 | 8,100.0 | 2.35× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,680.0 | 715.0 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 234.1 | 99.2 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| copysign | 3 elements | 267.5 | 113.0 | 2.37× faster |
| result type | 1,024 elements | 177.6 | 74.8 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| integer operator.greater equal | 3 elements, int64 | 279.6 | 117.7 | 2.38× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 315.0 | 2.38× faster |
| ceil | 3 elements | 222.9 | 93.6 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,700.0 | 2.39× faster |
| power | 1,024 elements | 6,852.1 | 2,870.6 | 2.39× faster |
| diag | 32 elements | 945.5 | 396.0 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 335.0 | 2.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 540.0 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| arccos | 1,024 elements | 4,359.0 | 1,824.2 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| divmod | 1,024 elements | 5,194.6 | 2,167.5 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.8 | 189.3 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| integer divmod | 1,024 elements, int64 | 1,873.3 | 779.1 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 235.9 | 98.1 | 2.40× faster |
| operator.divmod | 1,024 elements | 2,007.9 | 834.8 | 2.41× faster |
| pow | 1,024 elements | 6,810.1 | 2,828.4 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.invert | 1,024 elements, int64 | 476.5 | 197.2 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 640.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,500.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| array equiv | 1,024 elements | 1,319.5 | 544.5 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,110.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 241.9 | 99.8 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| 2D vector unary plus | pre-existing rows | 250.6 | 103.2 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Array method: max | 3 elements | 355.9 | 146.5 | 2.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,045.0 | 430.0 | 2.43× faster |
| hypot | 1,024 elements | 4,286.6 | 1,763.5 | 2.43× faster |
| around.decimals | 3 elements | 1,558.0 | 640.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,190.0 | 3,774.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,900.0 | 2.44× faster |
| power | 3 elements | 261.0 | 106.9 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| round.decimals | 3 elements | 1,558.5 | 637.0 | 2.45× faster |
| around.decimals | 1,024 elements | 2,103.5 | 859.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| reshape | 3 elements | 527.0 | 215.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| invert | 1,024 elements | 457.8 | 186.5 | 2.45× faster |
| unravel index | 1,024 elements | 1,786.0 | 727.0 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 245.9 | 99.9 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| nonzero | 3 elements | 410.0 | 166.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 236.9 | 96.1 | 2.47× faster |
| pow | 3 elements | 266.3 | 108.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,050.0 | 2.48× faster |
| add | 3 elements | 244.6 | 98.5 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| diag | 3 elements | 742.0 | 296.0 | 2.51× faster |
| full | 1,024 elements | 702.0 | 280.0 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,900.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| operator.floordiv | 1,024 elements | 1,271.9 | 503.5 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| multiply | 3 elements | 245.1 | 96.9 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,410.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,080.0 | 2.54× faster |
| vstack | 3 elements | 1,258.5 | 495.5 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| bitwise not | 1,024 elements | 474.0 | 186.4 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 490.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| bool | scalar 3 | 184.0 | 72.0 | 2.56× faster |
| frombuffer | 1,024 elements | 220.0 | 86.0 | 2.56× faster |
| round.decimals | 1,024 elements | 2,190.0 | 855.5 | 2.56× faster |
| Arguments: unique equal nan | 512 elements | 6,940.0 | 2,710.0 | 2.56× faster |
| log2 | 1,024 elements | 3,842.0 | 1,500.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| bool | scalar 1,024 | 182.0 | 71.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,610.0 | 2.57× faster |
| Array method: prod | 3 elements | 441.0 | 171.5 | 2.57× faster |
| shape | 1,024 elements | 181.5 | 70.5 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 465.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.0 | 109.0 | 2.59× faster |
| array equal | 1,024 elements | 1,138.5 | 440.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| log | 1,024 elements | 3,847.5 | 1,485.0 | 2.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,040.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,200.0 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 840.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| array equiv | 3 elements | 1,067.5 | 407.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 400.0 | 2.62× faster |
| 2D vector negation | pre-existing rows | 248.2 | 94.5 | 2.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,130.0 | 810.0 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| subtract | 3 elements | 246.8 | 93.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| frombuffer | 3 elements | 230.5 | 87.0 | 2.65× faster |
| arctan2 | 1,024 elements | 8,410.0 | 3,174.2 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,600.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 4,200.0 | 2.65× faster |
| cos | 1,024 elements | 4,276.5 | 1,610.7 | 2.66× faster |
| divmod | 3 elements | 541.8 | 203.6 | 2.66× faster |
| stack | 1,024 elements | 1,771.5 | 665.6 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 850.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| ones | 1,024 elements | 774.7 | 290.1 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,600.0 | 2.67× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,000.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 690.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,950.0 | 1,100.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,100.0 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 890.0 | 2.69× faster |
| sinh | 1,024 elements | 6,479.0 | 2,410.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 650.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 650.0 | 2.69× faster |
| transpose | 16 × 64 | 310.0 | 115.0 | 2.70× faster |
| 2D vector addition | pre-existing rows | 267.7 | 99.3 | 2.70× faster |
| eye | 32 × 32 | 1,005.5 | 372.5 | 2.70× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,400.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,400.0 | 2.70× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 379.1 | 140.1 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,460.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,250.0 | 2.72× faster |
| sin out | 512 elements | 2,370.0 | 870.0 | 2.72× faster |
| 3D vector addition | pre-existing rows | 269.5 | 98.9 | 2.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,020.0 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.0 | 730.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 3D vector negation | pre-existing rows | 261.3 | 95.8 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| eye | 2 × 2 | 744.5 | 270.0 | 2.76× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,125.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.1 | 1,710.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| count nonzero | 3 elements | 219.0 | 79.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: index range | 512 × 3, float64 | 17,985.0 | 6,465.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| 2D vector subtraction | pre-existing rows | 268.3 | 96.3 | 2.79× faster |
| Array method: any | 3 elements | 722.0 | 259.0 | 2.79× faster |
| sin | 1,024 elements | 3,986.1 | 1,429.1 | 2.79× faster |
| full like | 1,024 elements | 849.5 | 304.5 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| logical xor | 1,024 elements | 856.4 | 306.3 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| diagonal | 1 × 3 | 526.5 | 188.0 | 2.80× faster |
| 3D vector subtraction | pre-existing rows | 268.7 | 95.8 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,800.0 | 4,200.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| diagonal | 32 × 32 | 530.5 | 188.5 | 2.81× faster |
| outer | 1,024 elements | 6,765.5 | 2,399.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| all | 1,024 elements | 1,354.8 | 480.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| normalize | 1,024 elements | 1,844.2 | 650.9 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 155.0 | 2.84× faster |
| transpose | 1 × 3 | 328.0 | 115.5 | 2.84× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,356.0 | 476.6 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.1 | 93.1 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 780.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,250.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 566.0 | 196.5 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,785.0 | 618.5 | 2.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,275.0 | 3,560.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 155.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,100.0 | 2.91× faster |
| intp | scalar 3 | 212.5 | 73.0 | 2.91× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 268.8 | 92.3 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,350.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| flip | 1,024 elements | 348.5 | 118.5 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| Array protocol: iter | 3 int64 elements | 438.3 | 148.8 | 2.95× faster |
| flip | 3 elements | 351.5 | 119.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 570.0 | 2.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,843.5 | 619.5 | 2.98× faster |
| isneginf | 1,024 elements | 1,078.5 | 361.0 | 2.99× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,825.0 | 610.0 | 2.99× faster |
| trace | 32 × 32 | 765.0 | 255.5 | 2.99× faster |
| Array method: sum | 1,024 elements | 507.9 | 169.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,516.5 | 504.9 | 3.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,910.0 | 4,950.0 | 3.01× faster |
| int64 | scalar 1,024 | 212.5 | 70.5 | 3.01× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,950.0 | 4,955.0 | 3.02× faster |
| Output reuse: std | 512 × 3, float64 | 14,805.0 | 4,880.0 | 3.03× faster |
| squeeze | 1 × 3 | 231.0 | 76.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 950.0 | 3.05× faster |
| integer pow | 1,024 elements, int64 | 1,481.9 | 484.3 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 490.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,240.0 | 730.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| fliplr | 3 elements | 279.5 | 90.5 | 3.09× faster |
| intp | scalar 1,024 | 216.5 | 70.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 1,050.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| Arguments: index range | 8 × 3, float64 | 1,425.0 | 460.0 | 3.10× faster |
| fliplr | 1,024 elements | 283.5 | 91.5 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,950.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,800.0 | 3.10× faster |
| integer power | 1,024 elements, int64 | 1,510.0 | 486.4 | 3.10× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 190.0 | 3.11× faster |
| Array protocol: repr | 1,024 int64 elements | 17,669.0 | 5,682.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 270.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,850.0 | 3.11× faster |
| array equal | 3 elements | 915.5 | 294.0 | 3.11× faster |
| Arguments: interp period | 512 elements | 10,030.0 | 3,220.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 690.0 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| trace | 1 × 3 | 769.0 | 246.5 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| frombuffer.offset | 3 elements | 412.5 | 132.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 4,800.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 414.0 | 132.0 | 3.14× faster |
| arange | 1,024 elements | 660.0 | 210.3 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| random.randint | 1,024 elements | 8,793.0 | 2,785.0 | 3.16× faster |
| positive | 1,024 elements | 639.9 | 202.6 | 3.16× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 502.6 | 159.1 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| ix  | 1,024 elements | 1,646.1 | 519.5 | 3.17× faster |
| count nonzero | 1,024 elements | 507.0 | 160.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,985.0 | 4,710.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| int64 | scalar 3 | 223.0 | 70.0 | 3.19× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,050.0 | 4,700.0 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,025.0 | 320.0 | 3.20× faster |
| argmax | 1,024 elements | 1,047.5 | 326.5 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,600.0 | 3.22× faster |
| flatnonzero | 3 elements | 759.5 | 236.0 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,050.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 630.0 | 3.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,050.0 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 660.0 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,070.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| Array method: sum | 3 elements | 361.1 | 110.8 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.3 | 155.3 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,245.0 | 380.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| stack | 3 elements | 1,373.1 | 418.6 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| ix  | 3 elements | 1,661.5 | 505.1 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,741.2 | 525.1 | 3.32× faster |
| broadcast arrays | 1,024 elements | 934.0 | 281.0 | 3.32× faster |
| matmul | 3 elements | 475.1 | 142.7 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,768.0 | 530.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.4 | 156.6 | 3.34× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 516.1 | 154.5 | 3.34× faster |
| cumprod | 1,024 elements | 4,390.5 | 1,312.0 | 3.35× faster |
| remainder | 1,024 elements | 4,874.5 | 1,455.7 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 610.0 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.1 | 152.9 | 3.36× faster |
| random.rand | 3 elements | 438.0 | 130.5 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| take | 3 elements | 670.0 | 199.5 | 3.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 530.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,050.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.7 | 151.2 | 3.38× faster |
| integer remainder | 1,024 elements, int64 | 1,623.0 | 480.2 | 3.38× faster |
| broadcast arrays | 3 elements | 942.0 | 278.5 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,725.4 | 510.0 | 3.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.8 | 151.2 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 280.0 | 3.39× faster |
| Array method: any | 1,024 elements | 872.0 | 257.0 | 3.39× faster |
| diff | 1,024 elements | 1,619.0 | 476.5 | 3.40× faster |
| identity | 32 × 32 | 1,380.0 | 406.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| moveaxis | 16 × 64 | 1,996.5 | 586.5 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,220.0 | 3.41× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.2 | 150.1 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,900.0 | 1,710.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| moveaxis | 1 × 3 | 2,034.0 | 588.5 | 3.46× faster |
| diff | 3 elements | 1,359.5 | 393.0 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 540.0 | 155.9 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 528.8 | 152.4 | 3.47× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.3 | 152.5 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 527.6 | 151.5 | 3.48× faster |
| meshgrid | two 32-element vectors | 7,799.5 | 2,238.0 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,365.0 | 2,110.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 340.0 | 3.50× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.2 | 151.3 | 3.52× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 555.2 | 157.4 | 3.53× faster |
| integer divide | 3 elements, int64 | 511.0 | 144.8 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 850.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| integer true divide | 3 elements, int64 | 541.7 | 152.4 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| mod | 1,024 elements | 4,914.7 | 1,379.9 | 3.56× faster |
| log10 | 1,024 elements | 5,770.5 | 1,618.0 | 3.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 590.0 | 3.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 380.0 | 3.58× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 215.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,560.0 | 3.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| ones like | 1,024 elements | 1,024.5 | 285.0 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 537.1 | 149.2 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,500.0 | 3.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 580.0 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 290.0 | 3.62× faster |
| 2D vector addition | existing row, tuple as left operand | 432.7 | 119.5 | 3.62× faster |
| integer operator.matmul | 3 elements, int64 | 479.3 | 132.3 | 3.62× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 2,020.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector addition | existing row, tuple as left operand | 442.8 | 120.5 | 3.67× faster |
| vecdot | 3 elements | 402.5 | 109.5 | 3.68× faster |
| hstack | 1,024 elements | 1,324.0 | 359.8 | 3.68× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| deg2rad | 1,024 elements | 1,178.8 | 319.3 | 3.69× faster |
| linspace: retstep=True | 512 samples | 3,250.0 | 880.0 | 3.69× faster |
| where | 3 elements | 512.5 | 138.7 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 555.3 | 149.9 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,780.0 | 1,020.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 900.0 | 3.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 437.5 | 117.5 | 3.72× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,825.0 | 490.0 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 220.0 | 3.73× faster |
| fromiter | 1,024 elements | 13,581.0 | 3,641.0 | 3.73× faster |
| ravel multi index | 3 elements | 626.0 | 167.5 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,150.0 | 3.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,870.0 | 500.0 | 3.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.0 | 1,270.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| rollaxis | 1 × 3 | 497.0 | 132.5 | 3.75× faster |
| radians | 1,024 elements | 1,184.3 | 315.6 | 3.75× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.7 | 115.3 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,260.0 | 3.77× faster |
| broadcast shapes | 1,024 elements | 896.0 | 237.5 | 3.77× faster |
| squared distance | 1,024 elements | 1,314.2 | 348.2 | 3.77× faster |
| linspace: dtype=int64 | 512 samples | 4,265.0 | 1,130.0 | 3.77× faster |
| where | 1,024 elements | 1,121.6 | 297.1 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as left operand | 454.9 | 120.4 | 3.78× faster |
| rollaxis | 16 × 64 | 498.5 | 131.5 | 3.79× faster |
| identity | 2 × 2 | 1,116.0 | 294.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.2 | 118.4 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 433.1 | 113.2 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| integer operator.true divide | 3 elements, int64 | 541.9 | 141.0 | 3.84× faster |
| 2D vector addition | existing row, tuple as right operand | 433.9 | 112.8 | 3.85× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,385.0 | 360.0 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.4 | 113.6 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,960.0 | 1,800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 455.3 | 117.4 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.4 | 110.1 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 436.2 | 112.1 | 3.89× faster |
| broadcast shapes | 3 elements | 975.0 | 250.5 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,310.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,290.0 | 330.0 | 3.91× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 380.0 | 3.92× faster |
| linalg.norm | 1,024 elements | 1,231.6 | 314.0 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| rad2deg | 1,024 elements | 1,249.4 | 316.2 | 3.95× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 210.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,200.0 | 3.96× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,550.0 | 1,400.0 | 3.96× faster |
| 3D vector addition | existing row, tuple as right operand | 451.6 | 113.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| expand dims | 3 elements | 1,165.5 | 291.0 | 4.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,500.0 | 3,620.0 | 4.01× faster |
| degrees | 1,024 elements | 1,186.5 | 296.1 | 4.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,770.0 | 440.0 | 4.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 440.0 | 4.02× faster |
| ptp | 1,024 elements | 1,554.0 | 386.0 | 4.03× faster |
| matmul | 1,024 elements | 892.6 | 221.6 | 4.03× faster |
| unique: return index | 512 elements | 8,580.0 | 2,130.0 | 4.03× faster |
| repeat | 1,024 elements | 1,843.0 | 457.0 | 4.03× faster |
| Output reuse: var | 512 × 3, float64 | 14,195.0 | 3,515.0 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.9 | 115.1 | 4.05× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,000.0 | 4.05× faster |
| Array method: all | 3 elements | 622.1 | 153.6 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as left operand | 466.3 | 115.1 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 770.0 | 190.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,110.0 | 1,260.0 | 4.06× faster |
| expand dims | 1,024 elements | 1,177.5 | 290.0 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,150.0 | 4.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 469.9 | 114.8 | 4.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 500.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,375.0 | 7,355.0 | 4.13× faster |
| full | 3 elements | 470.0 | 112.5 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| broadcast to | 1,024 elements | 1,670.5 | 397.5 | 4.20× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,010.0 | 4.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| Arguments: var correction | 512 × 3, float64 | 14,565.0 | 3,455.0 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 710.0 | 4.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 570.0 | 4.23× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,400.0 | 1,040.0 | 4.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,905.0 | 450.0 | 4.23× faster |
| full like | 3 elements | 604.5 | 142.5 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,080.0 | 7,315.0 | 4.25× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,490.0 | 3,410.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,255.0 | 4.26× faster |
| around | 1,024 elements | 897.0 | 210.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| broadcast to | 3 elements | 1,697.5 | 395.5 | 4.29× faster |
| bincount | 1,024 elements | 1,249.5 | 291.0 | 4.29× faster |
| zeros like: dtype=int | 8 elements | 820.0 | 190.0 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| round | 1,024 elements | 837.3 | 193.9 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| array split | 1,024 elements | 4,399.5 | 1,018.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 530.0 | 4.34× faster |
| operator.matmul | 3 elements | 432.5 | 99.5 | 4.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,180.0 | 960.0 | 4.35× faster |
| meshgrid | two 3-element vectors | 7,173.0 | 1,642.5 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Array protocol: iter | 1,024 int64 elements | 21,980.5 | 5,021.8 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,100.0 | 5,960.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,478.5 | 1,017.0 | 4.40× faster |
| clip | 1,024 elements | 1,607.1 | 364.9 | 4.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,185.0 | 950.0 | 4.41× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 680.0 | 4.41× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,975.0 | 5,205.5 | 4.41× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,075.0 | 470.0 | 4.41× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 190.0 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 200.0 | 4.45× faster |
| Output reuse: stack | 512 × 3, float64 | 4,770.0 | 1,070.0 | 4.46× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,795.0 | 850.0 | 4.46× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 960.0 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 340.4 | 76.0 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 330.0 | 4.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.1 | 280.0 | 4.50× faster |
| array split | 3 elements | 3,841.5 | 850.5 | 4.52× faster |
| split | 1,024 elements | 4,930.5 | 1,088.0 | 4.53× faster |
| interp.unordered | 3 elements | 552.0 | 121.5 | 4.54× faster |
| repeat | 3 elements | 641.5 | 141.0 | 4.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,570.0 | 6,260.0 | 4.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| vecdot | 1,024 elements | 845.5 | 182.5 | 4.63× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,500.0 | 4.64× faster |
| split | 3 elements | 4,364.5 | 937.5 | 4.66× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| argwhere | 1,024 elements | 3,458.1 | 739.9 | 4.67× faster |
| array | 1,024 elements | 18,549.0 | 3,968.3 | 4.67× faster |
| Output reuse: take | 512 × 3, float64 | 2,060.0 | 440.0 | 4.68× faster |
| interp | 1,024 elements | 3,277.5 | 698.5 | 4.69× faster |
| interp | 3 elements | 553.0 | 117.0 | 4.73× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,000.0 | 4.75× faster |
| prod | 1,024 elements | 2,167.5 | 455.5 | 4.76× faster |
| dot | 3 elements | 347.6 | 72.9 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 353.7 | 73.9 | 4.79× faster |
| 2D vector dot product | pre-existing rows | 349.7 | 72.9 | 4.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,705.0 | 980.0 | 4.80× faster |
| isposinf | 1,024 elements | 1,827.0 | 380.0 | 4.81× faster |
| operator.matmul | 1,024 elements | 884.5 | 183.5 | 4.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 510.0 | 4.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 505.0 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,400.0 | 4.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 1,200.0 | 4.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,345.0 | 480.0 | 4.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 370.0 | 4.89× faster |
| distance | 1,024 elements | 1,822.8 | 369.5 | 4.93× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 150.0 | 4.93× faster |
| Array method: mean | 1,024 elements | 1,566.5 | 317.0 | 4.94× faster |
| zeros like | 1,024 elements | 955.5 | 193.1 | 4.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,710.0 | 940.0 | 5.01× faster |
| inner | 3 elements | 458.5 | 91.5 | 5.01× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 590.0 | 5.02× faster |
| inner | 1,024 elements | 899.5 | 179.0 | 5.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,430.0 | 680.0 | 5.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 205.0 | 5.07× faster |
| flatnonzero | 1,024 elements | 2,671.0 | 526.0 | 5.08× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,730.0 | 930.0 | 5.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| linalg.det | 32 × 32 | 6,212.3 | 1,211.1 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| nonzero | 1,024 elements | 2,345.0 | 455.5 | 5.15× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,755.0 | 340.0 | 5.16× faster |
| determinant | 32 × 32 | 6,278.0 | 1,216.1 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,300.0 | 5.22× faster |
| dot | 1,024 elements | 819.8 | 157.0 | 5.22× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 340.0 | 5.24× faster |
| amin | 1,024 elements | 1,020.4 | 194.3 | 5.25× faster |
| hstack | 3 elements | 888.9 | 168.6 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,710.0 | 5.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 680.0 | 5.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 500.0 | 5.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,810.0 | 530.0 | 5.30× faster |
| std | 1,024 elements | 5,942.0 | 1,115.5 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,685.0 | 500.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 280.0 | 5.46× faster |
| squared length | 3 elements | 401.2 | 73.3 | 5.47× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 384.7 | 69.9 | 5.50× faster |
| amax | 1,024 elements | 1,080.2 | 196.0 | 5.51× faster |
| argmin | 1,024 elements | 1,063.5 | 192.5 | 5.52× faster |
| squared length | 1,024 elements | 857.1 | 154.4 | 5.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| Array method: mean | 3 elements | 1,428.0 | 255.5 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| diagflat | 32 elements | 2,603.5 | 459.0 | 5.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 170.0 | 5.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,180.6 | 205.4 | 5.75× faster |
| ravel multi index | 1,024 elements | 3,703.0 | 642.0 | 5.77× faster |
| 2D vector squared length | pre-existing rows | 400.4 | 69.4 | 5.77× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,865.0 | 2,910.0 | 5.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,305.0 | 1,260.0 | 5.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 150.0 | 5.80× faster |
| ones | 3 elements | 571.5 | 98.4 | 5.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 490.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,350.0 | 1,750.0 | 5.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,865.0 | 480.0 | 5.97× faster |
| isclose | 1,024 elements | 10,498.0 | 1,758.5 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,150.0 | 1,700.0 | 5.97× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,420.0 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,180.0 | 1,695.0 | 6.01× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,085.0 | 180.0 | 6.03× faster |
| Arguments: unique options | 512 elements | 17,345.0 | 2,875.0 | 6.03× faster |
| argmax | 3 elements | 769.5 | 127.5 | 6.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,020.0 | 500.0 | 6.04× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,900.0 | 480.0 | 6.04× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,940.0 | 320.0 | 6.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,550.0 | 1,900.0 | 6.08× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,035.0 | 170.0 | 6.09× faster |
| Output reuse: all | 8 × 3, float64 | 1,280.0 | 210.0 | 6.10× faster |
| unique: return index | 8 elements | 2,770.0 | 450.0 | 6.16× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| around | 3 elements | 746.5 | 120.5 | 6.20× faster |
| argmin | 3 elements | 791.5 | 127.5 | 6.21× faster |
| outer | 3 elements | 1,138.0 | 181.5 | 6.27× faster |
| ones like | 3 elements | 749.5 | 119.5 | 6.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,800.0 | 6.28× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 210.0 | 6.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 270.0 | 6.37× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,340.0 | 1,150.0 | 6.38× faster |
| linspace: dtype=float64 | 8 samples | 3,000.0 | 470.0 | 6.38× faster |
| sum | 1,024 elements | 1,103.6 | 172.8 | 6.39× faster |
| random.uniform | 3 elements | 1,125.5 | 174.5 | 6.45× faster |
| linspace: dtype=int64 | 8 samples | 3,435.0 | 530.0 | 6.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,450.0 | 840.0 | 6.49× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,425.1 | 2,360.0 | 6.54× faster |
| diagflat | 3 elements | 2,345.5 | 358.0 | 6.55× faster |
| linspace | 1,024 elements | 3,187.8 | 485.1 | 6.57× faster |
| isneginf | 3 elements | 821.5 | 124.5 | 6.60× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,990.0 | 4,090.0 | 6.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,800.0 | 6.67× faster |
| round | 3 elements | 666.4 | 99.3 | 6.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,050.0 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| tile | 1,024 elements | 2,261.5 | 331.5 | 6.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| allclose | 1,024 elements | 11,353.5 | 1,645.5 | 6.90× faster |
| linspace: dtype=bool | 8 samples | 3,260.0 | 470.0 | 6.94× faster |
| searchsorted | 3 elements | 671.5 | 96.5 | 6.96× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 400.0 | 6.98× faster |
| ptp | 3 elements | 1,392.5 | 198.0 | 7.03× faster |
| argsort | 3 elements, non-monotonic | 979.0 | 139.0 | 7.04× faster |
| Arguments: interp period | 8 elements | 6,060.0 | 860.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,800.0 | 7.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| any | 3 elements | 1,197.0 | 167.5 | 7.15× faster |
| zeros like | 3 elements | 710.4 | 99.2 | 7.16× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 360.0 | 7.17× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,295.0 | 180.0 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,490.0 | 475.0 | 7.35× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,700.0 | 7.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,765.0 | 240.0 | 7.35× faster |
| interp.unordered | 1,024 elements | 41,937.5 | 5,691.0 | 7.37× faster |
| prod | 3 elements | 961.5 | 129.5 | 7.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,005.0 | 3,465.0 | 7.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 140.0 | 7.57× faster |
| cumsum | 3 elements | 1,039.5 | 136.5 | 7.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 190.0 | 7.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,075.0 | 3,500.0 | 7.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,860.0 | 3,595.0 | 7.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,785.0 | 230.0 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,409.0 | 566.0 | 7.79× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,195.0 | 3,485.0 | 7.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,030.0 | 3,650.0 | 7.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,580.0 | 3,440.0 | 8.02× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,285.0 | 3,625.0 | 8.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| any | 1,024 elements | 1,366.5 | 168.0 | 8.13× faster |
| mean | 1,024 elements | 1,817.0 | 223.0 | 8.15× faster |
| indices | 2 × 2 | 1,748.0 | 212.0 | 8.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,130.0 | 1,710.0 | 8.26× faster |
| 2D vector squared distance | pre-existing rows | 609.1 | 73.7 | 8.26× faster |
| amax | 3 elements | 956.5 | 114.6 | 8.35× faster |
| amin | 3 elements | 901.1 | 107.9 | 8.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| squared distance | 3 elements | 640.4 | 76.0 | 8.43× faster |
| cumprod | 3 elements | 994.5 | 117.5 | 8.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| interp.periodic | 3 elements | 5,630.5 | 656.0 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,900.0 | 220.0 | 8.64× faster |
| isposinf | 3 elements | 1,150.5 | 133.0 | 8.65× faster |
| 2D vector length (norm) | pre-existing rows | 746.0 | 86.1 | 8.66× faster |
| 3D vector squared distance | pre-existing rows | 640.8 | 73.1 | 8.77× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,310.0 | 260.0 | 8.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 210.0 | 8.95× faster |
| fabs | 1,024 elements | 2,247.5 | 247.5 | 9.08× faster |
| sum | 3 elements | 989.1 | 108.9 | 9.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| roll | 1,024 elements | 4,543.0 | 496.0 | 9.16× faster |
| 3D vector length (norm) | pre-existing rows | 746.7 | 81.4 | 9.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 650.0 | 9.23× faster |
| linalg.norm | 3 elements | 751.2 | 80.9 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,325.0 | 250.0 | 9.30× faster |
| clip | 3 elements | 1,369.5 | 146.8 | 9.33× faster |
| cross | 1,024 × 3 | 17,128.0 | 1,802.1 | 9.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 190.0 | 9.53× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 510.0 | 9.57× faster |
| 2D vector distance | pre-existing rows | 1,055.1 | 109.1 | 9.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 600.0 | 9.92× faster |
| all | 3 elements | 1,133.4 | 113.8 | 9.96× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 650.0 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,910.0 | 890.0 | 10.01× faster |
| 3D vector distance | pre-existing rows | 1,039.7 | 103.5 | 10.05× faster |
| distance | 3 elements | 1,046.6 | 103.1 | 10.15× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 230.0 | 10.26× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 700.0 | 10.29× faster |
| nansum | 3 elements, finite/NaN | 2,327.5 | 222.5 | 10.46× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 190.0 | 10.47× faster |
| tan | 1,024 elements | 4,510.6 | 429.7 | 10.50× faster |
| mean | 3 elements | 1,657.0 | 157.0 | 10.55× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,933.0 | 1,846.5 | 10.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,712.5 | 1,717.0 | 10.90× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.1 | 290.0 | 11.14× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,250.0 | 650.0 | 11.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,955.0 | 1,150.0 | 11.27× faster |
| linspace | 3 elements | 2,430.1 | 213.0 | 11.41× faster |
| Output reuse: std | 8 × 3, float64 | 5,480.0 | 480.0 | 11.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 240.0 | 11.50× faster |
| linalg.det | 3 × 3 | 1,493.8 | 129.4 | 11.54× faster |
| Output reuse: var | 8 × 3, float64 | 5,220.0 | 450.0 | 11.60× faster |
| determinant | 3 × 3 | 1,502.7 | 129.1 | 11.64× faster |
| 3D vector normalization | pre-existing rows | 1,178.3 | 97.5 | 12.09× faster |
| unique: return counts | 8 elements | 5,045.0 | 415.0 | 12.16× faster |
| normalize | 3 elements | 1,149.3 | 93.7 | 12.27× faster |
| 2D vector normalization | pre-existing rows | 1,191.7 | 97.1 | 12.27× faster |
| Output reuse: all | 512 × 3, float64 | 5,845.0 | 470.0 | 12.44× faster |
| random.randint | 3 elements | 2,777.5 | 218.0 | 12.74× faster |
| argwhere | 3 elements | 1,524.6 | 119.0 | 12.81× faster |
| Arguments: unique equal nan | 8 elements | 5,005.0 | 390.0 | 12.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,200.0 | 2,170.0 | 13.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,745.0 | 2,110.0 | 13.15× faster |
| tile | 3 elements | 1,947.5 | 144.5 | 13.48× faster |
| roll | 3 elements | 4,276.0 | 316.5 | 13.51× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,470.0 | 2,250.0 | 13.54× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,265.0 | 610.0 | 13.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,710.0 | 2,180.0 | 13.63× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,960.1 | 2,180.0 | 13.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,685.0 | 630.0 | 13.79× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,225.0 | 2,110.0 | 13.85× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,655.0 | 550.0 | 13.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,510.1 | 2,180.0 | 14.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,820.0 | 2,250.0 | 14.59× faster |
| Arguments: var correction | 8 × 3, float64 | 5,310.0 | 360.0 | 14.75× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,705.0 | 385.0 | 14.82× faster |
| nanmin | 3 elements, finite/NaN | 1,697.5 | 114.0 | 14.89× faster |
| Array protocol: contains | 3 int64 elements | 1,057.2 | 70.5 | 15.00× faster |
| nanmax | 3 elements, finite/NaN | 1,726.0 | 114.5 | 15.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,975.0 | 390.0 | 15.32× faster |
| Arguments: std correction | 8 × 3, float64 | 5,590.0 | 360.0 | 15.53× faster |
| Arguments: unique options | 8 elements | 9,335.0 | 590.0 | 15.82× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,570.0 | 350.0 | 15.91× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,355.0 | 330.0 | 16.23× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,950.0 | 1,590.0 | 16.32× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,115.0 | 1,600.0 | 16.32× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,090.0 | 1,640.0 | 17.13× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,370.0 | 1,650.0 | 17.19× faster |
| unique | 1,024 elements | 8,593.8 | 460.6 | 18.66× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.0 | 810.0 | 19.99× faster |
| unique | 3 elements | 5,100.0 | 234.5 | 21.75× faster |
| std | 3 elements | 5,159.0 | 218.0 | 23.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,580.0 | 670.0 | 29.22× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,110.0 | 4,910.0 | 29.96× faster |
| unique: axis=0, return index | 8 × 2 | 15,980.0 | 525.0 | 30.44× faster |
| unique: axis=0, return counts | 512 × 2 | 133,695.0 | 4,320.0 | 30.95× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,810.0 | 695.0 | 31.38× faster |
| isclose | 3 elements | 8,339.0 | 262.5 | 31.77× faster |
| unique: axis=0, return counts | 8 × 2 | 18,080.0 | 535.0 | 33.79× faster |
| unique: axis=0, return index | 512 × 2 | 138,865.1 | 3,890.0 | 35.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,375.1 | 5,055.0 | 37.86× faster |
| allclose | 3 elements | 9,450.0 | 151.0 | 62.58× faster |
| 3D vector cross product | pre-existing rows | 10,923.0 | 97.1 | 112.49× faster |
| Array protocol: repr | 3 int64 elements | 12,920.0 | 112.4 | 114.95× faster |
| cross | 3 elements | 10,968.0 | 94.9 | 115.57× faster |
| coplanar | 4 points | 13,747.0 | 50.5 | 272.22× faster |
| coplanar | 1,024 points | 702,206.5 | 979.0 | 717.27× faster |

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
