# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:47 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.55× faster** · Average nvarray vs NumPy: **4.05× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 71.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 71.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 68.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 68.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 53.7 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.6 | 53.6 | same speed |
| Array method: tolist | 3 elements | 127.9 | 126.7 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,506.6 | 83,797.6 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 214.1 | 202.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,309.1 | 15,436.1 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 268.9 | 252.8 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,016.0 | 68,595.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.9 | 87.5 | 1.11× faster |
| Array method: reshape | 1,024 elements | 164.9 | 148.9 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,752.0 | 63,703.9 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,399.6 | 1,255.1 | 1.12× faster |
| Array method: transpose | 3 elements | 193.5 | 173.5 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,271.3 | 1,129.4 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.0 | 194.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 180.0 | 158.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,733.9 | 50,519.3 | 1.14× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| zeros | 1,024 elements | 200.0 | 172.4 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.5 | 123.5 | 1.17× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 470.0 | 1.19× faster |
| Array method: ravel | 1,024 elements | 110.7 | 92.8 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 650.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 560.0 | 1.23× faster |
| Array method: reshape | 3 elements | 165.8 | 134.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 3 elements | 111.5 | 88.2 | 1.26× faster |
| empty | 1,024 elements | 151.8 | 120.0 | 1.27× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,361.9 | 1,068.4 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 320.0 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 790.0 | 600.0 | 1.32× faster |
| true divide | 1,024 elements | 453.0 | 341.7 | 1.33× faster |
| nvarray | 3 elements | 136.0 | 102.3 | 1.33× faster |
| divide | 1,024 elements | 477.4 | 359.0 | 1.33× faster |
| square | 1,024 elements | 390.0 | 293.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| minimum | 1,024 elements | 430.7 | 318.5 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 510.0 | 1.35× faster |
| maximum | 1,024 elements | 429.3 | 317.3 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.1 | 9,610.1 | 1.36× faster |
| nvarray | 1,024 elements | 202.1 | 147.5 | 1.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| flip | 3 elements | 343.5 | 248.0 | 1.39× faster |
| count nonzero | 1,024 elements | 505.5 | 363.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,060.1 | 9,375.1 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| flip | 1,024 elements | 346.5 | 247.0 | 1.40× faster |
| add | 1,024 elements | 452.2 | 322.0 | 1.40× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,215.1 | 1,570.0 | 1.41× faster |
| atleast 1d | 3 elements | 202.5 | 143.5 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,420.1 | 5,250.1 | 1.41× faster |
| logical xor | 1,024 elements | 853.5 | 602.8 | 1.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,640.0 | 2,570.0 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 910.1 | 1.42× faster |
| multiply | 1,024 elements | 455.3 | 320.3 | 1.42× faster |
| zeros | 3 elements | 128.1 | 90.1 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,600.0 | 1.42× faster |
| empty | 3 elements | 124.6 | 87.3 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,290.1 | 9,290.1 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,182.1 | 825.2 | 1.43× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| sqrt | 1,024 elements | 575.8 | 400.9 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| atleast 1d | 1,024 elements | 208.5 | 145.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,600.0 | 1.44× faster |
| isnan | 1,024 elements | 366.5 | 254.0 | 1.44× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,783.4 | 1,926.6 | 1.44× faster |
| isinf | 1,024 elements | 366.0 | 252.5 | 1.45× faster |
| var | 3 elements | 4,756.0 | 3,278.0 | 1.45× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 265.0 | 1.45× faster |
| remainder | 3 elements | 249.6 | 170.3 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| operator.divmod | 1,024 elements | 1,890.3 | 1,288.5 | 1.47× faster |
| var | 1,024 elements | 5,554.5 | 3,771.5 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,216.1 | 824.3 | 1.48× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 305.0 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 4,200.0 | 1.48× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,965.1 | 3,340.0 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,892.9 | 1,268.7 | 1.49× faster |
| bincount | 3 elements | 242.0 | 162.0 | 1.49× faster |
| random.seed | seed value | 1,458.5 | 972.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 315.0 | 210.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| array | 3 elements | 216.2 | 143.9 | 1.50× faster |
| less | 1,024 elements | 423.8 | 281.7 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.1 | 3,500.0 | 1.51× faster |
| integer less equal | 1,024 elements, int64 | 424.8 | 281.0 | 1.51× faster |
| arcsin | 1,024 elements | 4,087.5 | 2,697.5 | 1.52× faster |
| rad2deg | 3 elements | 219.2 | 144.3 | 1.52× faster |
| power | 1,024 elements | 6,829.6 | 4,493.2 | 1.52× faster |
| Array method: astype | 1,024 elements | 452.0 | 296.3 | 1.53× faster |
| integer less | 1,024 elements, int64 | 430.0 | 281.6 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 121.0 | 1.53× faster |
| frombuffer.writable | 3 elements | 184.5 | 120.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.1 | 4,660.0 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 620.0 | 1.53× faster |
| deg2rad | 3 elements | 216.0 | 140.7 | 1.54× faster |
| Array method: copy | 1,024 elements | 313.4 | 203.9 | 1.54× faster |
| greater | 1,024 elements | 421.0 | 273.7 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| mod | 3 elements | 249.9 | 162.0 | 1.54× faster |
| arctan | 1,024 elements | 3,380.5 | 2,190.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,120.0 | 3,950.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 399.5 | 257.8 | 1.55× faster |
| not equal | 1,024 elements | 438.2 | 282.6 | 1.55× faster |
| greater equal | 1,024 elements | 420.1 | 270.3 | 1.55× faster |
| less equal | 1,024 elements | 420.6 | 270.6 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 225.0 | 1.56× faster |
| float64 | scalar 1,024 | 123.0 | 79.0 | 1.56× faster |
| Array method: copy | 3 elements | 167.1 | 107.2 | 1.56× faster |
| power | 3 elements | 258.2 | 165.5 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| subtract | 3 elements | 245.0 | 156.7 | 1.56× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| fmin | 1,024 elements | 452.5 | 288.5 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 255.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| degrees | 3 elements | 216.1 | 137.4 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 315.0 | 200.0 | 1.58× faster |
| fmax | 1,024 elements | 443.5 | 280.5 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 407.9 | 257.8 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,235.0 | 780.0 | 1.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| radians | 3 elements | 223.9 | 141.2 | 1.59× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,410.1 | 9,705.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| Array method: flatten | 3 elements | 172.1 | 108.0 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 418.4 | 262.0 | 1.60× faster |
| pow | 1,024 elements | 7,176.1 | 4,487.8 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| iterable | 1,024 elements | 112.0 | 70.0 | 1.60× faster |
| Array method: flatten | 1,024 elements | 323.5 | 201.5 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| around.decimals | 1,024 elements | 2,126.5 | 1,322.0 | 1.61× faster |
| iterable | 3 elements | 111.0 | 69.0 | 1.61× faster |
| indices | 32 × 32 | 2,386.5 | 1,483.5 | 1.61× faster |
| add | 3 elements | 251.8 | 156.3 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 620.0 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 650.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| isfinite | 1,024 elements | 354.0 | 218.0 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 418.8 | 257.9 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 845.1 | 520.0 | 1.63× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,150.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,526.6 | 1,551.4 | 1.63× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,285.1 | 4,470.0 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 423.8 | 260.0 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,950.0 | 1.63× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,110.0 | 3,740.1 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.5 | 1.63× faster |
| integer not equal | 1,024 elements, int64 | 454.2 | 277.6 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| trunc | 3 elements | 241.5 | 147.5 | 1.64× faster |
| multiply | 3 elements | 242.5 | 148.0 | 1.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,270.0 | 775.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| signbit | 1,024 elements | 332.0 | 202.5 | 1.64× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 250.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| bitwise xor | 1,024 elements | 499.4 | 303.8 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 495.1 | 301.1 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,100.0 | 1.65× faster |
| random.rand | 1,024 elements | 4,046.0 | 2,454.0 | 1.65× faster |
| bitwise and | 1,024 elements | 493.6 | 299.1 | 1.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.2 | 291.5 | 1.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 424.5 | 257.1 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| round.decimals | 1,024 elements | 2,235.5 | 1,353.0 | 1.65× faster |
| equal | 1,024 elements | 430.2 | 259.6 | 1.66× faster |
| Output reuse: floor | 512 × 3, float64 | 465.0 | 280.0 | 1.66× faster |
| Array method: all | 1,024 elements | 815.2 | 489.9 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 450.0 | 1.67× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.1 | 4,140.0 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 495.2 | 297.0 | 1.67× faster |
| pow | 3 elements | 290.9 | 174.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 435.4 | 260.1 | 1.67× faster |
| fmin.different | 1,024 elements | 419.5 | 250.5 | 1.67× faster |
| take | 1,024 elements | 1,366.5 | 815.5 | 1.68× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.5 | 272.4 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 6,280.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 9,400.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| arcsinh | 1,024 elements | 6,849.0 | 4,069.0 | 1.68× faster |
| repeat | 1,024 elements | 1,923.5 | 1,141.5 | 1.69× faster |
| floor divide | 1,024 elements | 5,144.5 | 3,052.4 | 1.69× faster |
| fabs | 3 elements | 234.5 | 139.0 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.5 | 288.3 | 1.69× faster |
| operator.xor | 1,024 elements | 515.8 | 305.6 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| floor divide | 3 elements | 251.4 | 148.5 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,550.5 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 636.4 | 375.4 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 439.7 | 258.7 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| trunc | 1,024 elements | 383.5 | 225.5 | 1.70× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 5,700.0 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| fmin | 3 elements | 267.0 | 156.5 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.5 | 372.4 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,080.0 | 1.72× faster |
| logical and | 1,024 elements | 759.1 | 440.7 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.1 | 128.7 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| bitwise or | 1,024 elements | 504.3 | 290.7 | 1.73× faster |
| rint | 1,024 elements | 377.0 | 217.0 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,120.1 | 1.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| atleast 2d | 3 elements | 378.5 | 217.0 | 1.74× faster |
| concatenate | 1,024 elements | 692.5 | 397.0 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 235.0 | 1.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| atleast 2d | 1,024 elements | 371.0 | 212.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,360.0 | 2,484.9 | 1.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,000.0 | 1.76× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.1 | 3,300.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 5,200.0 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 500.0 | 1.76× faster |
| copy | 1,024 elements | 484.5 | 275.0 | 1.76× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 431.7 | 244.6 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,750.5 | 5,500.0 | 1.77× faster |
| fmax | 3 elements | 266.0 | 150.0 | 1.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| 2D vector addition | pre-existing rows | 266.9 | 150.2 | 1.78× faster |
| fromiter | 3 elements | 432.5 | 243.0 | 1.78× faster |
| integer add | 3 elements, int64 | 257.5 | 144.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 264.9 | 148.0 | 1.79× faster |
| integer add | 1,024 elements, int64 | 471.2 | 262.8 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 3D vector addition | pre-existing rows | 269.5 | 149.6 | 1.80× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 530.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| integer multiply | 3 elements, int64 | 242.9 | 133.9 | 1.81× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,540.0 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| sinh | 3 elements | 250.0 | 137.5 | 1.82× faster |
| ndim | 1,024 elements | 159.5 | 87.5 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 1,805.0 | 990.0 | 1.82× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| empty like | 3 elements | 206.0 | 112.5 | 1.83× faster |
| rint | 3 elements | 229.0 | 125.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| ndim | 3 elements | 159.5 | 87.0 | 1.83× faster |
| integer subtract | 3 elements, int64 | 246.0 | 134.0 | 1.84× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 429.5 | 233.4 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 2,200.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.1 | 147.7 | 1.84× faster |
| logical or | 1,024 elements | 783.3 | 425.1 | 1.84× faster |
| subtract | 1,024 elements | 450.9 | 244.5 | 1.84× faster |
| unique: return counts | 512 elements | 7,120.1 | 3,860.0 | 1.84× faster |
| arctan2 | 3 elements | 265.2 | 143.7 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 455.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 532.3 | 288.2 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| operator.divmod | 3 elements | 561.0 | 302.9 | 1.85× faster |
| integer true divide | 1,024 elements, int64 | 1,192.0 | 642.6 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,200.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,615.0 | 870.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.9 | 149.5 | 1.86× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,500.0 | 1.86× faster |
| arcsinh | 3 elements | 259.0 | 139.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| concatenate | 3 elements | 393.0 | 210.5 | 1.87× faster |
| 2D vector subtraction | pre-existing rows | 277.6 | 148.3 | 1.87× faster |
| integer operator.add | 1,024 elements, int64 | 483.1 | 257.8 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.1 | 3,900.1 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 1,206.3 | 641.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 850.0 | 1.88× faster |
| square | 3 elements | 234.0 | 124.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| logical or | 3 elements | 256.6 | 135.8 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| expm1 | 3 elements | 241.5 | 127.5 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Array method: min | 1,024 elements | 441.6 | 231.8 | 1.91× faster |
| log1p | 3 elements | 245.0 | 128.5 | 1.91× faster |
| log10 | 3 elements | 247.0 | 129.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 1,700.0 | 1.91× faster |
| negative | 1,024 elements | 386.6 | 202.2 | 1.91× faster |
| divide | 3 elements | 248.6 | 129.9 | 1.91× faster |
| signbit | 3 elements | 237.5 | 124.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| abs | 1,024 elements | 365.9 | 190.9 | 1.92× faster |
| absolute | 1,024 elements | 374.3 | 195.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| logical xor | 3 elements | 254.7 | 132.6 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,227.4 | 636.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| true divide | 3 elements | 251.7 | 130.4 | 1.93× faster |
| log2 | 3 elements | 237.5 | 123.0 | 1.93× faster |
| Array method: astype | 3 elements | 224.8 | 116.4 | 1.93× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| arcsin | 3 elements | 246.5 | 127.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| right shift | 3 elements | 244.4 | 125.9 | 1.94× faster |
| Array method: max | 1,024 elements | 449.2 | 231.4 | 1.94× faster |
| arctan | 3 elements | 241.0 | 124.0 | 1.94× faster |
| empty like | 1,024 elements | 230.5 | 118.5 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 5,700.0 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,050.5 | 6,700.0 | 1.95× faster |
| isnan | 3 elements | 243.5 | 125.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| log1p | 1,024 elements | 4,972.0 | 2,550.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| isfinite | 3 elements | 241.0 | 123.5 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| exp | 1,024 elements | 3,196.5 | 1,636.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,450.0 | 5,850.5 | 1.96× faster |
| integer mod | 3 elements, int64 | 242.2 | 123.7 | 1.96× faster |
| isinf | 3 elements | 243.0 | 124.0 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 380.2 | 193.9 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 119.0 | 1.96× faster |
| log | 3 elements | 240.5 | 122.5 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 5,700.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.5 | 5,800.0 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 760.0 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| random.uniform | 1,024 elements | 5,020.5 | 2,541.0 | 1.98× faster |
| floor | 1,024 elements | 372.5 | 188.5 | 1.98× faster |
| exp | 3 elements | 240.5 | 121.5 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 570.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| fmin.different | 3 elements | 237.0 | 119.5 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 6,000.0 | 1.98× faster |
| integer pow | 3 elements, int64 | 255.9 | 128.8 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,140.0 | 1.99× faster |
| sign | 1,024 elements | 698.8 | 350.6 | 1.99× faster |
| column stack | 1,024 elements | 1,665.5 | 835.0 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.5 | 187.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.5 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 650.5 | 2.00× faster |
| integer operator.negative | 1,024 elements, int64 | 378.9 | 189.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,900.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.5 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.5 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.5 | 500.0 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 241.1 | 119.8 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 5,650.5 | 2.02× faster |
| hypot | 3 elements | 258.7 | 128.2 | 2.02× faster |
| logical not | 3 elements | 229.4 | 113.5 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 315.0 | 2.03× faster |
| bitwise and | 3 elements | 246.4 | 121.2 | 2.03× faster |
| bitwise or | 3 elements | 243.4 | 119.5 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,986.4 | 1,955.3 | 2.04× faster |
| ceil | 1,024 elements | 370.0 | 181.3 | 2.04× faster |
| left shift | 3 elements | 257.9 | 126.3 | 2.04× faster |
| bitwise xor | 3 elements | 257.9 | 126.1 | 2.05× faster |
| logical and | 3 elements | 253.6 | 123.9 | 2.05× faster |
| equal | 3 elements | 248.8 | 121.5 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| cos | 3 elements | 217.7 | 105.6 | 2.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.1 | 2,830.0 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| arccos | 3 elements | 219.9 | 106.1 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,050.5 | 5,800.0 | 2.08× faster |
| expm1 | 1,024 elements | 3,790.5 | 1,820.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| tan | 1,024 elements | 4,606.0 | 2,210.4 | 2.08× faster |
| sin | 3 elements | 218.1 | 104.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 259.6 | 124.1 | 2.09× faster |
| integer not equal | 3 elements, int64 | 261.1 | 124.8 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 670.0 | 320.0 | 2.09× faster |
| integer operator.add | 3 elements, int64 | 268.8 | 128.3 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 525.0 | 2.10× faster |
| integer power | 3 elements, int64 | 257.2 | 122.7 | 2.10× faster |
| Output reuse: greater | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| integer operator.multiply | 3 elements, int64 | 265.5 | 126.5 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.1 | 4,820.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| integer equal | 3 elements, int64 | 246.5 | 117.1 | 2.11× faster |
| bitwise not | 3 elements | 212.0 | 100.7 | 2.11× faster |
| invert | 3 elements | 212.8 | 100.9 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| right shift | 1,024 elements | 549.9 | 259.6 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 248.1 | 117.1 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 261.3 | 123.3 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| isscalar | 3 elements | 532.0 | 250.0 | 2.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| copy | 3 elements | 318.5 | 149.5 | 2.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| integer operator.subtract | 3 elements, int64 | 268.9 | 126.1 | 2.13× faster |
| integer negative | 3 elements, int64 | 213.7 | 100.2 | 2.13× faster |
| integer positive | 3 elements, int64 | 211.8 | 98.9 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| bitwise invert | 3 elements | 215.8 | 100.7 | 2.14× faster |
| isscalar | 1,024 elements | 533.0 | 248.5 | 2.14× faster |
| integer less | 3 elements, int64 | 265.8 | 123.9 | 2.15× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.5 | 5,400.0 | 2.15× faster |
| less | 3 elements | 248.4 | 115.6 | 2.15× faster |
| integer operator.equal | 3 elements, int64 | 267.2 | 124.2 | 2.15× faster |
| not equal | 3 elements | 250.9 | 116.6 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| left shift | 1,024 elements | 517.0 | 239.6 | 2.16× faster |
| integer minimum | 3 elements, int64 | 243.7 | 112.9 | 2.16× faster |
| operator.left shift | 1,024 elements | 536.3 | 248.1 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,500.0 | 2.16× faster |
| greater equal | 3 elements | 260.8 | 120.4 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| integer abs | 1,024 elements, int64 | 438.8 | 202.5 | 2.17× faster |
| copysign | 1,024 elements | 703.0 | 324.0 | 2.17× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 6,100.0 | 2.17× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,535.0 | 2.17× faster |
| size | 1,024 elements | 200.0 | 92.0 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 278.4 | 127.9 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.5 | 4,800.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.5 | 5,600.0 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| positive | 3 elements | 217.3 | 99.5 | 2.18× faster |
| sign | 3 elements | 231.4 | 105.9 | 2.19× faster |
| less equal | 3 elements | 262.9 | 120.2 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,800.0 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 433.0 | 197.2 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.5 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,400.0 | 2.20× faster |
| arange | 3 elements | 271.1 | 123.0 | 2.20× faster |
| greater | 3 elements | 264.1 | 119.8 | 2.20× faster |
| integer less equal | 3 elements, int64 | 272.6 | 123.6 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,070.0 | 1,390.0 | 2.21× faster |
| operator.right shift | 1,024 elements | 564.1 | 255.3 | 2.21× faster |
| operator.xor | 3 elements | 281.1 | 127.2 | 2.21× faster |
| size | 3 elements | 200.0 | 90.5 | 2.21× faster |
| vstack | 1,024 elements | 1,580.5 | 715.0 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 258.5 | 116.8 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,201.0 | 5,500.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,000.5 | 6,300.0 | 2.22× faster |
| hypot | 1,024 elements | 4,198.9 | 1,886.4 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,250.5 | 5,500.0 | 2.23× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,160.0 | 520.0 | 2.23× faster |
| integer abs | 3 elements, int64 | 218.5 | 97.9 | 2.23× faster |
| abs | 3 elements | 219.7 | 98.4 | 2.23× faster |
| sqrt | 3 elements | 212.2 | 94.9 | 2.24× faster |
| arccos | 1,024 elements | 4,281.5 | 1,910.0 | 2.24× faster |
| interp.periodic | 1,024 elements | 24,920.2 | 11,113.1 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 265.9 | 118.5 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.5 | 5,300.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.1 | 119.3 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.1 | 2,850.0 | 2.26× faster |
| integer maximum | 3 elements, int64 | 251.7 | 111.3 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| invert | 1,024 elements | 448.5 | 198.0 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.5 | 2.27× faster |
| 2D vector absolute value | pre-existing rows | 217.7 | 96.1 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 281.4 | 124.1 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,950.0 | 1,300.0 | 2.27× faster |
| operator.floordiv | 3 elements | 268.6 | 118.3 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 263.3 | 115.7 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 3,200.0 | 2.28× faster |
| integer operator.greater | 3 elements, int64 | 267.1 | 116.9 | 2.28× faster |
| operator.right shift | 3 elements | 280.3 | 122.6 | 2.29× faster |
| operator.left shift | 3 elements | 276.5 | 120.8 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,200.0 | 2.29× faster |
| integer greater | 3 elements, int64 | 269.3 | 117.4 | 2.29× faster |
| minimum | 3 elements | 256.5 | 111.8 | 2.29× faster |
| copysign | 3 elements | 260.5 | 113.5 | 2.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| negative | 3 elements | 234.4 | 102.1 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 805.0 | 350.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 269.5 | 116.7 | 2.31× faster |
| integer absolute | 3 elements, int64 | 231.4 | 100.2 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.5 | 2.31× faster |
| logical not | 1,024 elements | 916.9 | 396.3 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| integer operator.bitwise and | 3 elements, int64 | 292.1 | 125.7 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,500.0 | 2.33× faster |
| reshape | 1,024 elements | 543.0 | 233.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,750.5 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.5 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| column stack | 3 elements | 1,126.5 | 482.0 | 2.34× faster |
| bitwise not | 1,024 elements | 442.2 | 189.0 | 2.34× faster |
| bitwise invert | 1,024 elements | 440.8 | 188.2 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| integer operator.invert | 3 elements, int64 | 232.1 | 98.7 | 2.35× faster |
| absolute | 3 elements | 218.8 | 92.7 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 217.7 | 92.2 | 2.36× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,675.0 | 3,250.1 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| integer operator.positive | 3 elements, int64 | 231.4 | 97.9 | 2.36× faster |
| floor | 3 elements | 216.0 | 91.2 | 2.37× faster |
| integer absolute | 1,024 elements, int64 | 460.2 | 193.8 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.5 | 1,200.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.5 | 1,200.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,950.0 | 4,600.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| ceil | 3 elements | 217.0 | 91.0 | 2.38× faster |
| 2D vector unary plus | pre-existing rows | 234.1 | 98.1 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.5 | 900.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 479.6 | 200.7 | 2.39× faster |
| unravel index | 3 elements | 513.0 | 214.5 | 2.39× faster |
| diag | 32 elements | 972.5 | 406.0 | 2.40× faster |
| result type | 1,024 elements | 164.6 | 68.7 | 2.40× faster |
| maximum | 3 elements | 264.6 | 110.3 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 277.8 | 115.5 | 2.41× faster |
| Array method: max | 3 elements | 354.0 | 147.1 | 2.41× faster |
| result type | 3 elements | 165.1 | 68.6 | 2.41× faster |
| Array method: min | 3 elements | 349.8 | 145.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,100.0 | 2.41× faster |
| divmod | 1,024 elements | 5,223.9 | 2,161.7 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 244.3 | 100.9 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,110.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,000.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,000.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,163.1 | 3,761.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 4,000.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,150.5 | 7,850.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.4 | 188.1 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 3D vector unary plus | pre-existing rows | 239.6 | 98.0 | 2.44× faster |
| nonzero | 3 elements | 428.5 | 175.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,595.1 | 4,720.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.invert | 1,024 elements, int64 | 452.1 | 183.6 | 2.46× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.1 | 2,140.0 | 2.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,285.1 | 2,140.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,150.5 | 2.48× faster |
| array equiv | 1,024 elements | 1,249.0 | 503.0 | 2.48× faster |
| round.decimals | 3 elements | 1,592.0 | 640.5 | 2.49× faster |
| Array method: prod | 3 elements | 437.5 | 176.0 | 2.49× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,460.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,100.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| eye | 32 × 32 | 981.0 | 394.0 | 2.49× faster |
| reshape | 3 elements | 530.5 | 213.0 | 2.49× faster |
| full | 1,024 elements | 706.5 | 283.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,788.5 | 716.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,000.5 | 4,400.0 | 2.50× faster |
| around.decimals | 3 elements | 1,599.0 | 637.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,500.0 | 2.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,350.0 | 2.52× faster |
| tan | 3 elements | 284.4 | 112.9 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.5 | 4,200.0 | 2.52× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 640.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,150.0 | 4,000.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 3D vector negation | pre-existing rows | 238.2 | 93.6 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 490.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,070.1 | 6,690.0 | 2.55× faster |
| 2D vector negation | pre-existing rows | 236.6 | 92.7 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| diag | 3 elements | 785.0 | 306.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| frombuffer | 1,024 elements | 219.5 | 85.5 | 2.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 510.0 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 290.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 6,900.0 | 2,680.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,120.0 | 1,600.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,500.0 | 2.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.1 | 430.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| frombuffer | 3 elements | 221.0 | 85.5 | 2.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,070.0 | 2.59× faster |
| vstack | 3 elements | 1,272.0 | 491.0 | 2.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,760.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.5 | 500.0 | 2.60× faster |
| log | 1,024 elements | 3,615.0 | 1,387.5 | 2.61× faster |
| log2 | 1,024 elements | 3,627.5 | 1,391.5 | 2.61× faster |
| bool | scalar 1,024 | 186.5 | 71.5 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,240.0 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 2,900.0 | 2.62× faster |
| ones | 1,024 elements | 762.1 | 290.7 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 284.5 | 108.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: reshape copy | 8 × 3, float64 | 820.0 | 310.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| bool | scalar 3 | 189.5 | 71.5 | 2.65× faster |
| linalg.norm | 1,024 elements | 1,190.8 | 449.0 | 2.65× faster |
| cos | 1,024 elements | 4,260.0 | 1,606.1 | 2.65× faster |
| array equal | 1,024 elements | 1,081.0 | 407.5 | 2.65× faster |
| sinh | 1,024 elements | 6,419.5 | 2,415.5 | 2.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 690.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| shape | 3 elements | 183.0 | 68.5 | 2.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,710.0 | 640.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,600.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 680.0 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,955.0 | 730.0 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 850.0 | 2.68× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,920.0 | 1,460.0 | 2.68× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| integer operator.absolute | 3 elements, int64 | 254.2 | 94.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: clip | 8 × 3, float64 | 1,400.0 | 520.0 | 2.69× faster |
| diagonal | 1 × 3 | 528.0 | 196.0 | 2.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 820.0 | 2.70× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,105.0 | 410.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| divmod | 3 elements | 540.1 | 199.2 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 800.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,750.5 | 4,700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.5 | 1,400.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.5 | 700.0 | 2.71× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,950.0 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 930.0 | 2.72× faster |
| transpose | 16 × 64 | 313.0 | 115.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,100.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| sin | 1,024 elements | 4,129.5 | 1,506.2 | 2.74× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,550.5 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 4,150.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.5 | 1,200.0 | 2.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,900.0 | 2.76× faster |
| broadcast arrays | 3 elements | 976.0 | 354.0 | 2.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 392.7 | 142.4 | 2.76× faster |
| diagonal | 32 × 32 | 543.0 | 196.5 | 2.76× faster |
| eye | 2 × 2 | 747.5 | 270.5 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 539.3 | 194.4 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.5 | 4,600.0 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,434.8 | 3,025.4 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| array equiv | 3 elements | 1,019.0 | 363.5 | 2.80× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 280.0 | 2.80× faster |
| normalize | 1,024 elements | 1,838.8 | 654.4 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 290.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| Array method: any | 3 elements | 730.5 | 259.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| outer | 1,024 elements | 6,427.0 | 2,277.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 600.0 | 2.83× faster |
| transpose | 1 × 3 | 326.0 | 115.0 | 2.83× faster |
| full like | 1,024 elements | 864.5 | 304.5 | 2.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| count nonzero | 3 elements | 222.0 | 78.0 | 2.85× faster |
| shape | 1,024 elements | 195.0 | 68.5 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,550.5 | 4,400.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.5 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.5 | 700.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 561.5 | 195.5 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| stack | 1,024 elements | 1,759.6 | 611.3 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.5 | 2.89× faster |
| all | 1,024 elements | 1,296.0 | 447.1 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.5 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 350.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.1 | 770.0 | 2.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,782.5 | 611.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.5 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,788.5 | 611.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,350.0 | 2.94× faster |
| trace | 32 × 32 | 793.5 | 269.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.5 | 2,300.0 | 2.96× faster |
| isneginf | 1,024 elements | 1,080.0 | 365.0 | 2.96× faster |
| Array method: sum | 1,024 elements | 503.1 | 169.6 | 2.97× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 505.0 | 170.0 | 2.97× faster |
| Arguments: interp period | 512 elements | 10,000.0 | 3,365.1 | 2.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.5 | 900.0 | 3.00× faster |
| Array protocol: iter | 3 int64 elements | 449.2 | 149.7 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.5 | 700.0 | 3.00× faster |
| Output reuse: sum | 512 × 3, float64 | 5,450.1 | 1,810.0 | 3.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,815.1 | 600.0 | 3.03× faster |
| broadcast to | 3 elements | 1,693.5 | 559.5 | 3.03× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 700.0 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 900.0 | 3.06× faster |
| trace | 1 × 3 | 791.5 | 258.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| squeeze | 1 × 3 | 233.5 | 76.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| positive | 1,024 elements | 605.4 | 196.7 | 3.08× faster |
| integer power | 1,024 elements, int64 | 1,505.9 | 489.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,255.0 | 730.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| integer pow | 1,024 elements, int64 | 1,496.1 | 483.2 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 493.9 | 159.5 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 5,000.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| int64 | scalar 1,024 | 217.0 | 70.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,350.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 406.0 | 130.5 | 3.11× faster |
| intp | scalar 1,024 | 219.5 | 70.5 | 3.11× faster |
| random.randint | 1,024 elements | 8,770.1 | 2,812.5 | 3.12× faster |
| integer operator.power | 1,024 elements, int64 | 1,512.2 | 484.5 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| stack | 3 elements | 1,305.0 | 416.4 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| intp | scalar 3 | 218.0 | 69.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| fliplr | 1,024 elements | 278.5 | 88.5 | 3.15× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.1 | 270.0 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,750.0 | 5,000.0 | 3.15× faster |
| int64 | scalar 3 | 220.5 | 70.0 | 3.15× faster |
| frombuffer.offset | 3 elements | 409.5 | 130.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.5 | 650.0 | 3.15× faster |
| Arguments: std correction | 512 × 3, float64 | 15,680.1 | 4,965.0 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,750.1 | 4,985.0 | 3.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.5 | 3.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| array equal | 3 elements | 844.0 | 266.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.5 | 2,300.0 | 3.17× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.1 | 159.0 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,065.1 | 650.0 | 3.18× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 390.0 | 3.18× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,645.8 | 517.6 | 3.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.1 | 2,380.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 160.1 | 3.19× faster |
| fliplr | 3 elements | 282.5 | 88.5 | 3.19× faster |
| arange | 1,024 elements | 663.5 | 207.5 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,700.0 | 3.21× faster |
| Output reuse: std | 512 × 3, float64 | 15,675.1 | 4,870.1 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,000.0 | 3.23× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 310.0 | 3.23× faster |
| matmul | 3 elements | 458.6 | 141.7 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 4,850.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| integer remainder | 1,024 elements, int64 | 1,617.7 | 498.8 | 3.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,250.1 | 1,000.0 | 3.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 524.9 | 161.1 | 3.26× faster |
| diff | 1,024 elements | 1,690.5 | 517.5 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 18,797.6 | 5,752.2 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 885.0 | 270.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 855.0 | 260.0 | 3.29× faster |
| Arguments: index range | 8 × 3, float64 | 1,550.0 | 470.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 4,850.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,000.0 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.5 | 157.0 | 3.30× faster |
| 3D vector addition | indexed row, tuple as left operand | 530.1 | 160.3 | 3.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 650.0 | 3.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,150.0 | 650.0 | 3.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 650.0 | 3.31× faster |
| ix  | 1,024 elements | 1,679.0 | 507.5 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,020.0 | 610.0 | 3.31× faster |
| Array method: sum | 3 elements | 351.1 | 105.9 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,095.0 | 330.0 | 3.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,690.1 | 4,720.0 | 3.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.1 | 610.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,065.0 | 2,120.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.8 | 152.3 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.5 | 154.9 | 3.33× faster |
| moveaxis | 1 × 3 | 1,987.5 | 596.0 | 3.33× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.5 | 151.5 | 3.34× faster |
| random.rand | 3 elements | 498.0 | 149.0 | 3.34× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,020.0 | 1,500.0 | 3.35× faster |
| identity | 32 × 32 | 1,361.0 | 406.5 | 3.35× faster |
| moveaxis | 16 × 64 | 1,992.5 | 595.0 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 530.0 | 3.36× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.9 | 151.8 | 3.36× faster |
| integer mod | 1,024 elements, int64 | 1,699.3 | 505.7 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| flatnonzero | 3 elements | 760.5 | 226.0 | 3.37× faster |
| Array method: prod | 1,024 elements | 1,660.5 | 492.5 | 3.37× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.4 | 151.3 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,674.2 | 1,384.6 | 3.38× faster |
| meshgrid | two 32-element vectors | 7,871.1 | 2,329.5 | 3.38× faster |
| Array method: any | 1,024 elements | 871.0 | 257.5 | 3.38× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,970.1 | 2,060.0 | 3.38× faster |
| ix  | 3 elements | 1,735.0 | 511.9 | 3.39× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.1 | 1,500.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| argmax | 1,024 elements | 1,050.0 | 307.5 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.1 | 530.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.3 | 151.7 | 3.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,630.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 524.9 | 152.2 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| log10 | 1,024 elements | 5,255.0 | 1,520.5 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 525.3 | 151.8 | 3.46× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.2 | 150.9 | 3.49× faster |
| diff | 3 elements | 1,446.5 | 414.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| integer divide | 3 elements, int64 | 509.9 | 145.2 | 3.51× faster |
| ones like | 1,024 elements | 1,015.5 | 288.5 | 3.52× faster |
| rollaxis | 1 × 3 | 507.0 | 144.0 | 3.52× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 230.0 | 3.52× faster |
| linspace: dtype=int64 | 512 samples | 3,915.1 | 1,110.0 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 850.0 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 795.0 | 225.0 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 2,070.0 | 3.54× faster |
| remainder | 1,024 elements | 4,887.3 | 1,379.7 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.5 | 900.0 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 600.0 | 3.57× faster |
| mod | 1,024 elements | 4,910.9 | 1,375.9 | 3.57× faster |
| ravel multi index | 3 elements | 609.5 | 170.5 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 380.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,450.0 | 1,800.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 554.6 | 154.1 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.1 | 290.0 | 3.60× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 465.0 | 3.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| hstack | 1,024 elements | 1,343.4 | 368.2 | 3.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 435.3 | 119.3 | 3.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.5 | 1,000.0 | 3.65× faster |
| where | 3 elements | 508.2 | 139.2 | 3.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 350.0 | 3.66× faster |
| linspace: dtype=bool | 512 samples | 3,550.0 | 970.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| flatnonzero | 1,024 elements | 2,642.5 | 720.5 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 830.0 | 3.69× faster |
| 2D vector addition | existing row, tuple as right operand | 433.1 | 117.3 | 3.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,385.0 | 375.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,700.0 | 1,270.0 | 3.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 470.0 | 3.70× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.1 | 1,280.0 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,200.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D vector addition | existing row, tuple as left operand | 448.7 | 120.8 | 3.71× faster |
| nonzero | 1,024 elements | 2,418.5 | 651.0 | 3.72× faster |
| fromiter | 1,024 elements | 13,446.6 | 3,616.0 | 3.72× faster |
| 3D vector addition | existing row, tuple as left operand | 448.3 | 120.5 | 3.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 900.0 | 3.72× faster |
| squared distance | 1,024 elements | 1,251.9 | 336.2 | 3.72× faster |
| where | 1,024 elements | 1,060.9 | 284.7 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| broadcast arrays | 1,024 elements | 1,005.0 | 269.5 | 3.73× faster |
| identity | 2 × 2 | 1,097.5 | 294.0 | 3.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 570.0 | 3.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.1 | 113.3 | 3.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,800.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| integer true divide | 3 elements, int64 | 519.6 | 138.4 | 3.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 889.5 | 235.0 | 3.79× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 433.5 | 114.4 | 3.79× faster |
| vecdot | 3 elements | 419.0 | 110.5 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 435.9 | 114.7 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 475.9 | 125.2 | 3.80× faster |
| radians | 1,024 elements | 1,179.6 | 309.9 | 3.81× faster |
| deg2rad | 1,024 elements | 1,179.7 | 309.7 | 3.81× faster |
| take | 3 elements | 677.5 | 177.5 | 3.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 550.0 | 3.82× faster |
| broadcast shapes | 3 elements | 897.5 | 234.5 | 3.83× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.4 | 114.6 | 3.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,460.0 | 380.0 | 3.84× faster |
| rollaxis | 16 × 64 | 500.0 | 130.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,100.0 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.3 | 115.3 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,970.0 | 2,310.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| isposinf | 1,024 elements | 1,421.0 | 365.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.1 | 115.2 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.5 | 500.0 | 3.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| Output reuse: mean | 512 × 3, float64 | 6,735.0 | 1,710.0 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,775.0 | 450.0 | 3.94× faster |
| matmul | 1,024 elements | 895.2 | 226.6 | 3.95× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.1 | 1,010.0 | 3.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 454.0 | 114.7 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.4 | 112.7 | 3.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 429.9 | 107.3 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 453.2 | 112.9 | 4.01× faster |
| Array method: all | 3 elements | 605.3 | 150.4 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,850.5 | 1,200.0 | 4.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.5 | 700.0 | 4.07× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,685.0 | 1,150.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,300.0 | 3,000.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.5 | 900.0 | 4.11× faster |
| expand dims | 3 elements | 1,174.0 | 285.5 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,350.5 | 3,000.0 | 4.12× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 410.0 | 4.12× faster |
| expand dims | 1,024 elements | 1,183.5 | 287.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,950.3 | 7,010.1 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| integer operator.true divide | 3 elements, int64 | 557.9 | 134.2 | 4.16× faster |
| 3D vector addition | existing row, tuple as right operand | 469.8 | 113.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,425.3 | 6,985.1 | 4.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,030.0 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 478.9 | 113.1 | 4.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,405.0 | 330.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.1 | 670.0 | 4.27× faster |
| meshgrid | two 3-element vectors | 7,238.0 | 1,692.5 | 4.28× faster |
| unique: return index | 512 elements | 8,605.0 | 2,010.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| ptp | 1,024 elements | 1,599.5 | 373.0 | 4.29× faster |
| around | 1,024 elements | 906.0 | 211.0 | 4.29× faster |
| round | 1,024 elements | 889.4 | 207.1 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,805.1 | 420.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| Arguments: var correction | 512 × 3, float64 | 15,225.1 | 3,540.0 | 4.30× faster |
| bincount | 1,024 elements | 1,250.0 | 288.5 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 180.0 | 4.33× faster |
| operator.matmul | 3 elements | 434.0 | 100.0 | 4.34× faster |
| full like | 3 elements | 617.5 | 142.0 | 4.35× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 650.0 | 4.35× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,220.0 | 280.0 | 4.36× faster |
| Output reuse: var | 512 × 3, float64 | 15,165.1 | 3,480.0 | 4.36× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 440.0 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,250.3 | 6,010.1 | 4.37× faster |
| array split | 1,024 elements | 4,685.0 | 1,072.5 | 4.37× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 190.0 | 4.37× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 190.0 | 4.37× faster |
| 3D vector dot product | pre-existing rows | 345.3 | 78.8 | 4.38× faster |
| clip | 1,024 elements | 1,598.9 | 364.6 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,335.0 | 530.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,472.5 | 1,014.5 | 4.41× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 380.0 | 4.42× faster |
| Output reuse: amax | 512 × 3, float64 | 8,925.1 | 2,010.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| Array protocol: iter | 1,024 int64 elements | 22,125.1 | 4,964.8 | 4.46× faster |
| full | 3 elements | 506.5 | 113.5 | 4.46× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,605.0 | 1,030.0 | 4.47× faster |
| array split | 3 elements | 4,021.5 | 899.0 | 4.47× faster |
| 2D vector dot product | pre-existing rows | 350.5 | 78.1 | 4.49× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,295.0 | 955.0 | 4.50× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.1 | 1,050.0 | 4.51× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,958.1 | 5,072.3 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,210.2 | 6,010.0 | 4.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,135.1 | 3,560.0 | 4.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 1,200.0 | 4.54× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,210.1 | 3,340.0 | 4.55× faster |
| split | 1,024 elements | 5,242.5 | 1,147.5 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 850.0 | 4.59× faster |
| repeat | 3 elements | 640.5 | 139.5 | 4.59× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,625.0 | 570.0 | 4.61× faster |
| interp | 3 elements | 549.0 | 119.0 | 4.61× faster |
| argwhere | 1,024 elements | 3,434.0 | 743.6 | 4.62× faster |
| vecdot | 1,024 elements | 848.0 | 183.5 | 4.62× faster |
| distance | 1,024 elements | 1,712.3 | 369.6 | 4.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,505.0 | 540.0 | 4.64× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,440.0 | 1,170.0 | 4.65× faster |
| Output reuse: round | 8 × 3, float64 | 745.0 | 160.0 | 4.66× faster |
| Output reuse: prod | 512 × 3, float64 | 4,500.1 | 965.0 | 4.66× faster |
| degrees | 1,024 elements | 1,178.0 | 252.2 | 4.67× faster |
| interp.unordered | 3 elements | 561.0 | 120.0 | 4.67× faster |
| 2D vector cross product | pre-existing rows | 346.7 | 74.1 | 4.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 360.0 | 4.69× faster |
| rad2deg | 1,024 elements | 1,250.9 | 266.2 | 4.70× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,750.0 | 2,500.0 | 4.70× faster |
| dot | 3 elements | 348.0 | 74.0 | 4.70× faster |
| Output reuse: take | 512 × 3, float64 | 2,025.0 | 430.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| interp | 1,024 elements | 3,280.5 | 695.5 | 4.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,565.1 | 330.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| operator.matmul | 1,024 elements | 865.0 | 182.0 | 4.75× faster |
| split | 3 elements | 4,671.5 | 982.5 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,500.0 | 2,400.0 | 4.79× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 200.0 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| broadcast to | 1,024 elements | 1,977.0 | 410.5 | 4.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 480.0 | 4.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| prod | 1,024 elements | 2,208.5 | 450.5 | 4.90× faster |
| array | 1,024 elements | 19,436.2 | 3,937.1 | 4.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 850.0 | 4.94× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,025.0 | 205.0 | 5.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,400.1 | 480.0 | 5.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,255.0 | 650.0 | 5.01× faster |
| dot | 1,024 elements | 785.7 | 156.4 | 5.02× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,910.0 | 380.0 | 5.03× faster |
| inner | 1,024 elements | 888.0 | 176.5 | 5.03× faster |
| inner | 3 elements | 460.5 | 91.5 | 5.03× faster |
| std | 1,024 elements | 5,915.0 | 1,163.0 | 5.09× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D vector squared length | pre-existing rows | 381.2 | 73.5 | 5.19× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,895.1 | 365.1 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.5 | 750.0 | 5.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| amax | 1,024 elements | 1,011.0 | 193.9 | 5.21× faster |
| amin | 1,024 elements | 1,022.0 | 194.6 | 5.25× faster |
| determinant | 32 × 32 | 6,658.1 | 1,266.8 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,015.1 | 1,710.0 | 5.27× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 250.0 | 5.28× faster |
| hstack | 3 elements | 888.7 | 167.5 | 5.31× faster |
| squared length | 1,024 elements | 817.8 | 154.0 | 5.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 160.0 | 5.31× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| linalg.det | 32 × 32 | 6,747.0 | 1,265.3 | 5.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,750.0 | 700.0 | 5.36× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,130.0 | 580.0 | 5.40× faster |
| Array method: mean | 1,024 elements | 1,740.5 | 322.0 | 5.41× faster |
| 3D vector squared length | pre-existing rows | 379.2 | 69.9 | 5.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,520.0 | 280.0 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,720.0 | 500.0 | 5.44× faster |
| squared length | 3 elements | 379.2 | 69.7 | 5.44× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 200.0 | 5.45× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,285.0 | 1,330.0 | 5.48× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 230.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| Array method: mean | 3 elements | 1,426.5 | 258.5 | 5.52× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,140.0 | 925.0 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| diagflat | 32 elements | 2,673.5 | 479.0 | 5.58× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: unique options | 512 elements | 17,215.1 | 3,055.1 | 5.63× faster |
| argmin | 1,024 elements | 1,044.0 | 185.0 | 5.64× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,710.0 | 480.0 | 5.65× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| ravel multi index | 1,024 elements | 3,682.0 | 645.5 | 5.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.5 | 700.0 | 5.72× faster |
| isclose | 1,024 elements | 10,188.1 | 1,771.0 | 5.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 220.0 | 5.77× faster |
| ones | 3 elements | 535.0 | 92.4 | 5.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,186.2 | 204.3 | 5.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,920.1 | 2,900.1 | 5.83× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,055.0 | 180.0 | 5.86× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,315.0 | 1,750.0 | 5.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,005.0 | 340.0 | 5.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,070.1 | 1,700.0 | 5.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,015.0 | 340.0 | 5.93× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,900.0 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,065.1 | 1,690.0 | 5.96× faster |
| zeros like | 1,024 elements | 967.4 | 160.6 | 6.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.1 | 2,220.1 | 6.03× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,755.0 | 290.0 | 6.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,720.1 | 445.0 | 6.11× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 480.0 | 6.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,880.0 | 470.0 | 6.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,600.0 | 750.0 | 6.13× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,770.1 | 1,260.0 | 6.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| around | 3 elements | 740.5 | 119.5 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,990.0 | 320.0 | 6.22× faster |
| unique: return index | 8 elements | 2,805.1 | 450.0 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,500.0 | 1,200.0 | 6.25× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,755.0 | 440.0 | 6.26× faster |
| argmax | 3 elements | 768.0 | 122.5 | 6.27× faster |
| Output reuse: amin | 512 × 3, float64 | 8,930.1 | 1,415.0 | 6.31× faster |
| argmin | 3 elements | 775.0 | 122.0 | 6.35× faster |
| sum | 1,024 elements | 1,120.4 | 175.6 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| outer | 3 elements | 1,090.0 | 169.0 | 6.45× faster |
| linspace: dtype=int64 | 8 samples | 3,240.1 | 500.0 | 6.48× faster |
| random.uniform | 3 elements | 1,164.5 | 178.5 | 6.52× faster |
| diagflat | 3 elements | 2,443.5 | 372.0 | 6.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,550.5 | 1,900.0 | 6.61× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 430.0 | 6.63× faster |
| linspace | 1,024 elements | 3,208.1 | 480.7 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| allclose | 1,024 elements | 11,421.1 | 1,702.5 | 6.71× faster |
| argsort | 3 elements, non-monotonic | 906.0 | 135.0 | 6.71× faster |
| searchsorted | 3 elements | 648.5 | 96.5 | 6.72× faster |
| isneginf | 3 elements | 831.0 | 123.5 | 6.73× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,360.0 | 200.0 | 6.80× faster |
| tile | 1,024 elements | 2,260.0 | 331.5 | 6.82× faster |
| round | 3 elements | 667.4 | 97.6 | 6.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| ones like | 3 elements | 826.0 | 120.0 | 6.88× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 155.0 | 6.90× faster |
| linspace: retstep=True | 8 samples | 2,650.1 | 380.0 | 6.97× faster |
| ptp | 3 elements | 1,372.5 | 196.0 | 7.00× faster |
| zeros like | 3 elements | 711.3 | 101.2 | 7.03× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 190.0 | 7.05× faster |
| linspace: dtype=bool | 8 samples | 3,045.0 | 430.0 | 7.08× faster |
| Arguments: interp period | 8 elements | 5,760.0 | 810.0 | 7.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.1 | 250.0 | 7.12× faster |
| linspace: endpoint=False | 8 samples | 2,425.1 | 340.0 | 7.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.5 | 1,000.0 | 7.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.5 | 1,000.0 | 7.15× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,000.0 | 1,800.0 | 7.22× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,330.1 | 1,705.0 | 7.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.5 | 1,000.0 | 7.25× faster |
| cumsum | 3 elements | 1,010.0 | 136.0 | 7.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,090.3 | 4,030.0 | 7.47× faster |
| any | 3 elements | 1,211.5 | 161.5 | 7.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 440.1 | 7.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| prod | 3 elements | 947.5 | 124.5 | 7.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 180.0 | 7.67× faster |
| indices | 2 × 2 | 1,664.0 | 212.0 | 7.85× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 230.0 | 7.91× faster |
| nansum | 1,024 elements, finite/NaN | 4,491.0 | 562.0 | 7.99× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,800.0 | 1,600.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 900.0 | 8.11× faster |
| 2D vector squared distance | pre-existing rows | 594.7 | 73.2 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,230.2 | 3,470.0 | 8.14× faster |
| interp.unordered | 1,024 elements | 42,610.8 | 5,229.5 | 8.15× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 29,685.2 | 3,630.0 | 8.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 230.0 | 8.22× faster |
| 3D vector squared distance | pre-existing rows | 598.7 | 72.6 | 8.25× faster |
| mean | 1,024 elements | 1,838.5 | 222.5 | 8.26× faster |
| amax | 3 elements | 899.2 | 108.8 | 8.26× faster |
| isposinf | 3 elements | 1,023.5 | 123.5 | 8.29× faster |
| any | 1,024 elements | 1,353.0 | 162.5 | 8.33× faster |
| cumprod | 3 elements | 999.5 | 120.0 | 8.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,715.2 | 3,430.1 | 8.37× faster |
| squared distance | 3 elements | 607.1 | 72.2 | 8.41× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,845.3 | 3,410.0 | 8.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,545.3 | 3,490.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 850.0 | 8.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| amin | 3 elements | 911.4 | 107.1 | 8.51× faster |
| interp.periodic | 3 elements | 5,608.0 | 657.5 | 8.53× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,660.2 | 3,465.0 | 8.56× faster |
| sum | 3 elements | 948.7 | 110.4 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,075.2 | 3,460.0 | 8.69× faster |
| 3D vector length (norm) | pre-existing rows | 739.0 | 83.0 | 8.90× faster |
| 2D vector length (norm) | pre-existing rows | 738.7 | 82.7 | 8.93× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,460.0 | 270.0 | 9.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,465.0 | 270.0 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| clip | 3 elements | 1,381.9 | 150.6 | 9.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,450.5 | 700.0 | 9.21× faster |
| fabs | 1,024 elements | 2,124.0 | 229.0 | 9.28× faster |
| 2D vector distance | pre-existing rows | 1,055.4 | 113.5 | 9.30× faster |
| 3D vector distance | pre-existing rows | 1,035.6 | 111.0 | 9.33× faster |
| linalg.norm | 3 elements | 747.3 | 79.4 | 9.41× faster |
| Output reuse: mean | 8 × 3, float64 | 2,355.0 | 250.0 | 9.42× faster |
| cross | 1,024 × 3 | 17,015.6 | 1,803.9 | 9.43× faster |
| roll | 1,024 elements | 4,567.5 | 483.5 | 9.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,645.0 | 170.0 | 9.68× faster |
| distance | 3 elements | 1,027.7 | 103.1 | 9.97× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 190.0 | 10.05× faster |
| Output reuse: any | 512 × 3, float64 | 5,210.0 | 515.0 | 10.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,425.1 | 830.0 | 10.15× faster |
| all | 3 elements | 1,122.0 | 110.3 | 10.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,150.0 | 700.0 | 10.21× faster |
| mean | 3 elements | 1,655.5 | 158.5 | 10.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| nansum | 3 elements, finite/NaN | 2,296.0 | 218.5 | 10.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.5 | 600.0 | 10.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,735.1 | 1,861.0 | 10.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,000.5 | 650.0 | 10.77× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,060.1 | 280.0 | 10.93× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| Output reuse: all | 512 × 3, float64 | 5,280.0 | 480.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 190.1 | 11.05× faster |
| Output reuse: var | 8 × 3, float64 | 5,235.0 | 470.0 | 11.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 490.0 | 11.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,816.6 | 1,658.0 | 11.35× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 240.0 | 11.58× faster |
| linalg.det | 3 × 3 | 1,523.1 | 129.3 | 11.78× faster |
| linspace | 3 elements | 2,527.4 | 207.9 | 12.16× faster |
| determinant | 3 × 3 | 1,583.1 | 129.3 | 12.24× faster |
| 2D vector normalization | pre-existing rows | 1,187.5 | 96.5 | 12.31× faster |
| unique: return counts | 8 elements | 5,050.1 | 410.0 | 12.32× faster |
| random.randint | 3 elements | 2,718.0 | 220.5 | 12.33× faster |
| 3D vector normalization | pre-existing rows | 1,168.4 | 92.0 | 12.70× faster |
| normalize | 3 elements | 1,166.1 | 91.4 | 12.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,585.2 | 2,300.0 | 12.86× faster |
| argwhere | 3 elements | 1,524.0 | 116.9 | 13.04× faster |
| roll | 3 elements | 4,256.0 | 318.5 | 13.36× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,160.2 | 2,100.0 | 13.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,100.2 | 2,090.1 | 13.44× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,865.1 | 585.0 | 13.44× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,925.2 | 2,140.0 | 13.52× faster |
| Arguments: unique equal nan | 8 elements | 5,205.0 | 380.0 | 13.70× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,645.0 | 630.0 | 13.72× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,005.2 | 2,070.0 | 14.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,560.3 | 2,170.0 | 14.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,045.3 | 2,060.0 | 14.10× faster |
| tile | 3 elements | 2,020.5 | 140.5 | 14.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,050.2 | 2,130.0 | 14.58× faster |
| Arguments: unique options | 8 elements | 8,800.1 | 590.0 | 14.92× faster |
| nanmax | 3 elements, finite/NaN | 1,653.5 | 109.5 | 15.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,725.1 | 370.0 | 15.47× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 360.0 | 15.58× faster |
| Array protocol: contains | 3 int64 elements | 1,025.2 | 65.2 | 15.72× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,980.0 | 380.0 | 15.74× faster |
| nanmin | 3 elements, finite/NaN | 1,695.0 | 107.5 | 15.77× faster |
| Arguments: var correction | 8 × 3, float64 | 5,620.1 | 340.0 | 16.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,845.2 | 1,680.0 | 16.57× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,695.2 | 1,670.0 | 16.58× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,890.1 | 355.0 | 16.59× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,100.2 | 1,550.0 | 17.48× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,585.0 | 315.1 | 17.72× faster |
| unique | 1,024 elements | 8,200.1 | 458.6 | 17.88× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,555.3 | 1,570.0 | 18.19× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,225.1 | 810.0 | 20.03× faster |
| unique | 3 elements | 4,700.0 | 222.1 | 21.16× faster |
| std | 3 elements | 5,138.5 | 216.0 | 23.79× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,070.2 | 685.0 | 29.30× faster |
| unique: axis=0, return counts | 512 × 2 | 134,156.2 | 4,340.1 | 30.91× faster |
| unique: axis=0, return index | 8 × 2 | 16,020.1 | 515.0 | 31.11× faster |
| isclose | 3 elements | 8,427.6 | 268.5 | 31.39× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,910.2 | 690.0 | 31.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,716.2 | 4,670.0 | 31.85× faster |
| unique: axis=0, return counts | 8 × 2 | 17,985.2 | 530.0 | 33.93× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,411.2 | 5,320.0 | 35.04× faster |
| unique: axis=0, return index | 512 × 2 | 139,796.2 | 3,930.0 | 35.57× faster |
| allclose | 3 elements | 9,507.1 | 151.5 | 62.75× faster |
| cross | 3 elements | 11,256.1 | 99.6 | 113.01× faster |
| 3D vector cross product | pre-existing rows | 11,548.1 | 98.8 | 116.88× faster |
| Array protocol: repr | 3 int64 elements | 13,008.1 | 108.8 | 119.56× faster |
| coplanar | 4 points | 13,630.1 | 50.5 | 269.90× faster |
| coplanar | 1,024 points | 688,995.5 | 977.5 | 704.85× faster |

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
