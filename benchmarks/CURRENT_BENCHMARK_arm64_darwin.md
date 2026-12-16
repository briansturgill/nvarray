# nvarray full benchmark (arm64, darwin)

**2026-12-16 04:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.85× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,751.7 | 2,834.6 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 4,016.7 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.0 | 59.6 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.0 | 59.4 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 59.2 | 59.2 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.1 | 1.00× faster |
| asarray | 1,024 elements | 59.2 | 59.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.8 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,841.7 | 1.02× faster |
| Array method: reshape | 1,024 elements | 143.2 | 136.7 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 218.4 | 208.2 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 202.9 | 193.0 | 1.05× faster |
| Array method: tolist | 3 elements | 110.6 | 101.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,045.0 | 10,862.1 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,854.5 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,667.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,542.9 | 46,805.2 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,037.5 | 58,292.3 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,542.9 | 51,231.7 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,866.7 | 38,564.8 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,248.6 | 1,071.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 148.5 | 127.3 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,458.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 6,625.0 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 3 elements | 149.2 | 126.0 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,270.5 | 18,792.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 18,625.0 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 958.0 | 792.0 | 1.21× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 8,729.2 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,320.8 | 5,139.5 | 1.23× faster |
| Array method: reshape | 3 elements | 143.1 | 115.8 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 333.4 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,263.7 | 5,861.7 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 78.1 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.2 | 78.1 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.7 | 134.6 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,795.9 | 5,362.5 | 1.27× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 7,416.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 103.5 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 395.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 575.0 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 237.8 | 176.4 | 1.35× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,779.1 | 1.36× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,583.0 | 7,000.0 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,491.7 | 11,298.0 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 6,666.5 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,833.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.0 | 1,074.4 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,570.8 | 11,300.0 | 1.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 7,458.0 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,745.9 | 11,362.5 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,792.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,084.0 | 7,250.0 | 1.39× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| float64 | scalar 3 | 86.5 | 61.5 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 2,666.7 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 500.0 | 1.42× faster |
| float64 | scalar 1,024 | 86.3 | 60.8 | 1.42× faster |
| divide | 1,024 elements | 476.6 | 332.2 | 1.43× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 216.7 | 1.44× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,209.0 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,209.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| true divide | 1,024 elements | 483.4 | 332.1 | 1.46× faster |
| log | 1,024 elements | 3,185.4 | 2,181.5 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,212.5 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,375.0 | 1.47× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 183.3 | 1.48× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.9 | 216.7 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.9 | 554.2 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,598.6 | 1,075.7 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,605.3 | 1,080.2 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,036.8 | 1,368.2 | 1.49× faster |
| nvarray | 1,024 elements | 240.1 | 160.9 | 1.49× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,731.3 | 2,487.5 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 416.5 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,271.0 | 8,167.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 218.7 | 1.51× faster |
| logical xor | 1,024 elements | 978.0 | 648.9 | 1.51× faster |
| atleast 1d | 3 elements | 161.5 | 106.5 | 1.52× faster |
| flip | 3 elements | 272.3 | 179.4 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.5 | 1,125.0 | 1.52× faster |
| sqrt | 1,024 elements | 597.3 | 392.6 | 1.52× faster |
| flip | 1,024 elements | 273.1 | 179.4 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,687.5 | 8,333.0 | 1.52× faster |
| cos | 1,024 elements | 2,850.5 | 1,872.1 | 1.52× faster |
| frombuffer.writable | 3 elements | 141.9 | 93.1 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,745.9 | 3,112.5 | 1.52× faster |
| frombuffer.writable | 1,024 elements | 141.9 | 92.9 | 1.53× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 204.1 | 1.53× faster |
| atleast 1d | 1,024 elements | 162.3 | 106.0 | 1.53× faster |
| repeat | 1,024 elements | 1,257.5 | 821.0 | 1.53× faster |
| sin | 1,024 elements | 2,770.1 | 1,798.1 | 1.54× faster |
| Output reuse: cos | 8 × 3, float64 | 308.4 | 200.0 | 1.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 7,833.0 | 1.54× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 417.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 212.5 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 7,625.0 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,385.4 | 889.5 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| log2 | 1,024 elements | 3,301.7 | 2,115.8 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 220.9 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 339.6 | 216.7 | 1.57× faster |
| iterable | 1,024 elements | 93.5 | 59.6 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 6,208.0 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.5 | 6,208.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,083.5 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 279.2 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,312.5 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 648.0 | 1.59× faster |
| maximum | 1,024 elements | 497.8 | 311.9 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 562.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,104.5 | 1,937.5 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,183.3 | 733.3 | 1.61× faster |
| iterable | 3 elements | 96.5 | 59.8 | 1.61× faster |
| isnan | 1,024 elements | 381.0 | 236.0 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 270.8 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 1,959.0 | 1.62× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,212.5 | 1.62× faster |
| empty | 1,024 elements | 144.0 | 88.8 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 666.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 8,334.0 | 1.63× faster |
| minimum | 1,024 elements | 498.1 | 305.9 | 1.63× faster |
| isinf | 1,024 elements | 380.4 | 233.5 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 6,333.0 | 1.64× faster |
| log10 | 1,024 elements | 3,573.3 | 2,181.7 | 1.64× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,758.4 | 1.64× faster |
| Array method: flatten | 1,024 elements | 334.8 | 203.8 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 8,125.0 | 1.64× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,706.3 | 2,845.9 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,887.0 | 1,140.5 | 1.65× faster |
| pow | 3 elements | 274.9 | 165.7 | 1.66× faster |
| power | 3 elements | 275.1 | 165.6 | 1.66× faster |
| sqrt out | 512 elements | 429.2 | 258.3 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,108.3 | 1,266.7 | 1.66× faster |
| Array method: copy | 1,024 elements | 333.4 | 200.3 | 1.66× faster |
| expm1 | 1,024 elements | 3,233.3 | 1,933.3 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 206.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 1,292.0 | 1.68× faster |
| sinh | 1,024 elements | 3,497.9 | 2,083.5 | 1.68× faster |
| empty | 3 elements | 119.5 | 70.8 | 1.69× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 254.2 | 1.69× faster |
| array | 3 elements | 223.8 | 132.5 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 443.7 | 262.5 | 1.69× faster |
| var | 1,024 elements | 5,156.0 | 3,044.6 | 1.69× faster |
| var | 3 elements | 4,347.9 | 2,556.5 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 160.5 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 262.5 | 1.71× faster |
| nvarray | 3 elements | 126.9 | 73.9 | 1.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,687.5 | 6,208.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,604.5 | 1.73× faster |
| ndim | 1,024 elements | 122.5 | 70.8 | 1.73× faster |
| zeros | 3 elements | 127.7 | 73.5 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 250.0 | 1.75× faster |
| arccos | 1,024 elements | 4,176.7 | 2,385.2 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 729.5 | 416.0 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,222.9 | 3,545.8 | 1.76× faster |
| ndim | 3 elements | 124.0 | 70.6 | 1.76× faster |
| trunc | 1,024 elements | 409.0 | 232.7 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,011.4 | 1,707.0 | 1.76× faster |
| Array method: flatten | 3 elements | 174.4 | 98.8 | 1.77× faster |
| trunc | 3 elements | 239.0 | 135.2 | 1.77× faster |
| logical not | 1,024 elements | 636.0 | 359.1 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,583.5 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 577.1 | 325.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| around.decimals | 1,024 elements | 1,936.9 | 1,087.7 | 1.78× faster |
| sin out | 512 elements | 1,775.0 | 995.8 | 1.78× faster |
| concatenate | 1,024 elements | 677.1 | 379.6 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 3,066.6 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 439.6 | 245.8 | 1.79× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 208.3 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,041.5 | 6,167.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,208.0 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 241.6 | 1.79× faster |
| round.decimals | 1,024 elements | 1,958.7 | 1,090.4 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 245.8 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,839.6 | 3,237.5 | 1.80× faster |
| isfinite | 1,024 elements | 367.3 | 203.5 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,016.7 | 5,548.0 | 1.81× faster |
| arctan | 1,024 elements | 3,982.7 | 2,195.6 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 683.4 | 375.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,208.0 | 1.83× faster |
| add | 1,024 elements | 455.9 | 249.2 | 1.83× faster |
| Array method: copy | 3 elements | 169.0 | 92.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 916.5 | 500.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 733.3 | 400.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 375.0 | 1.83× faster |
| fmin | 1,024 elements | 497.7 | 269.4 | 1.85× faster |
| fmax | 1,024 elements | 497.5 | 268.8 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.8 | 320.9 | 1.86× faster |
| subtract | 1,024 elements | 454.4 | 243.1 | 1.87× faster |
| multiply | 1,024 elements | 457.1 | 244.1 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 450.9 | 240.7 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 823.0 | 437.5 | 1.88× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| square | 1,024 elements | 399.4 | 211.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 354.1 | 187.5 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,437.5 | 7,104.5 | 1.89× faster |
| remainder | 3 elements | 272.1 | 143.7 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 564.5 | 297.9 | 1.89× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 160.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| mod | 3 elements | 272.9 | 143.7 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 417.0 | 1.90× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 433.4 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| fmin.different | 1,024 elements | 474.6 | 249.2 | 1.90× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| operator.right shift | 1,024 elements | 505.6 | 265.1 | 1.91× faster |
| rint | 1,024 elements | 394.4 | 206.7 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 318.7 | 166.7 | 1.91× faster |
| tan | 1,024 elements | 3,560.7 | 1,862.2 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 479.5 | 1.91× faster |
| right shift | 1,024 elements | 492.5 | 257.3 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 6,916.0 | 1.92× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,477.1 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 500.0 | 1.92× faster |
| diagonal | 1 × 3 | 407.3 | 211.9 | 1.92× faster |
| diagonal | 32 × 32 | 409.2 | 212.1 | 1.93× faster |
| bitwise and | 1,024 elements | 449.7 | 233.0 | 1.93× faster |
| bitwise xor | 1,024 elements | 443.0 | 228.8 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| log1p | 1,024 elements | 4,581.5 | 2,359.0 | 1.94× faster |
| fromiter | 3 elements | 354.0 | 182.1 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,125.0 | 1.94× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,539.6 | 791.7 | 1.94× faster |
| bitwise or | 1,024 elements | 450.5 | 231.4 | 1.95× faster |
| operator.left shift | 1,024 elements | 476.4 | 244.7 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,375.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.4 | 431.6 | 1.95× faster |
| left shift | 1,024 elements | 463.8 | 237.3 | 1.95× faster |
| bincount | 3 elements | 234.6 | 120.0 | 1.95× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.5 | 236.0 | 1.96× faster |
| size | 3 elements | 146.7 | 74.8 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 1,125.0 | 1.96× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 225.0 | 1.96× faster |
| atleast 2d | 1,024 elements | 305.8 | 155.6 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.1 | 129.2 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 566.7 | 287.5 | 1.97× faster |
| size | 1,024 elements | 146.5 | 74.2 | 1.97× faster |
| atleast 2d | 3 elements | 307.7 | 155.8 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,125.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,709.0 | 2,375.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 725.7 | 365.4 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 209.0 | 2.00× faster |
| empty like | 3 elements | 179.8 | 90.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.5 | 417.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.7 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 417.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 417.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 208.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 417.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,041.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| arcsinh | 3 elements | 252.3 | 125.4 | 2.01× faster |
| fmax | 3 elements | 262.9 | 130.2 | 2.02× faster |
| fabs | 3 elements | 231.0 | 114.4 | 2.02× faster |
| fmin | 3 elements | 262.9 | 130.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.5 | 1,750.0 | 2.02× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.8 | 158.4 | 2.03× faster |
| degrees | 3 elements | 229.4 | 113.2 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,240.5 | 1,105.5 | 2.03× faster |
| sqrt out | 8 elements | 245.8 | 120.8 | 2.03× faster |
| rad2deg | 3 elements | 228.6 | 112.3 | 2.04× faster |
| signbit | 1,024 elements | 349.8 | 171.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| integer divmod | 1,024 elements, int64 | 2,230.3 | 1,092.3 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| add | 3 elements | 260.4 | 127.4 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 405.6 | 198.0 | 2.05× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 256.2 | 2.05× faster |
| radians | 3 elements | 227.8 | 111.0 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 466.0 | 226.9 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 468.0 | 227.6 | 2.06× faster |
| deg2rad | 3 elements | 229.9 | 111.7 | 2.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 742.0 | 360.4 | 2.06× faster |
| divmod | 1,024 elements | 5,180.8 | 2,515.0 | 2.06× faster |
| operator.xor | 1,024 elements | 468.4 | 227.2 | 2.06× faster |
| Output reuse: isfinite | 512 × 3, float64 | 404.1 | 195.9 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 262.5 | 2.06× faster |
| negative | 1,024 elements | 404.0 | 195.4 | 2.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,630.8 | 788.5 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,633.5 | 789.8 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 429.9 | 207.8 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 431.2 | 208.3 | 2.07× faster |
| integer less | 1,024 elements, int64 | 430.7 | 207.9 | 2.07× faster |
| copy | 1,024 elements | 453.1 | 218.3 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.5 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| abs | 1,024 elements | 410.3 | 196.9 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 433.3 | 207.8 | 2.09× faster |
| pow | 1,024 elements | 7,677.8 | 3,681.8 | 2.09× faster |
| power | 1,024 elements | 7,678.3 | 3,681.8 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 479.5 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 433.9 | 207.9 | 2.09× faster |
| integer absolute | 1,024 elements, int64 | 412.8 | 197.7 | 2.09× faster |
| Array method: max | 1,024 elements | 468.2 | 224.1 | 2.09× faster |
| subtract | 3 elements | 257.9 | 123.4 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.3 | 109.7 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,844.2 | 1,359.9 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 417.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.5 | 2.10× faster |
| Array method: min | 1,024 elements | 468.4 | 222.9 | 2.10× faster |
| logical xor | 3 elements | 259.0 | 123.2 | 2.10× faster |
| arctan2 | 1,024 elements | 6,846.7 | 3,255.8 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| floor divide | 3 elements | 264.0 | 125.5 | 2.10× faster |
| absolute | 1,024 elements | 409.8 | 194.7 | 2.10× faster |
| arcsin | 3 elements | 240.8 | 114.4 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.0 | 2.11× faster |
| frombuffer | 1,024 elements | 157.3 | 74.6 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 440.0 | 208.5 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| integer abs | 1,024 elements, int64 | 404.0 | 190.6 | 2.12× faster |
| multiply | 3 elements | 259.8 | 122.3 | 2.12× faster |
| reshape | 1,024 elements | 408.1 | 192.1 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,625.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,860.4 | 7,912.5 | 2.13× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 245.9 | 2.14× faster |
| logical or | 3 elements | 263.3 | 123.3 | 2.14× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.4 | 179.2 | 2.14× faster |
| square | 3 elements | 232.1 | 108.3 | 2.14× faster |
| where(condition): 2d | 512 × 2 | 4,433.4 | 2,064.6 | 2.15× faster |
| integer positive | 1,024 elements, int64 | 408.6 | 190.2 | 2.15× faster |
| rint | 3 elements | 227.3 | 105.8 | 2.15× faster |
| arange | 1,024 elements | 427.4 | 198.9 | 2.15× faster |
| Array method: astype | 3 elements | 213.4 | 99.3 | 2.15× faster |
| integer add | 1,024 elements, int64 | 452.0 | 210.3 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 279.1 | 2.15× faster |
| Output reuse: sum | 512 × 3, float64 | 4,247.9 | 1,975.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,354.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,354.0 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 350.0 | 2.15× faster |
| frombuffer | 3 elements | 160.8 | 74.6 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,416.5 | 1,583.0 | 2.16× faster |
| bitwise not | 1,024 elements | 402.8 | 186.5 | 2.16× faster |
| log1p | 3 elements | 241.7 | 111.9 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 448.3 | 207.5 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 448.3 | 207.5 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 466.9 | 215.9 | 2.16× faster |
| bitwise invert | 1,024 elements | 403.9 | 186.7 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.2 | 207.6 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 541.0 | 250.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,792.0 | 2,209.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 602.0 | 277.1 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.6 | 207.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 4,479.5 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.1 | 162.5 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 452.5 | 207.5 | 2.18× faster |
| invert | 1,024 elements | 407.0 | 186.6 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,459.0 | 4,333.0 | 2.18× faster |
| integer maximum | 1,024 elements, int64 | 506.7 | 232.1 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| concatenate | 3 elements | 380.8 | 174.4 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,583.5 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,829.2 | 837.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| integer minimum | 1,024 elements, int64 | 508.2 | 232.2 | 2.19× faster |
| expm1 | 3 elements | 240.0 | 109.6 | 2.19× faster |
| sign | 1,024 elements | 977.7 | 446.4 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 4,458.0 | 2.20× faster |
| floor | 1,024 elements | 406.3 | 184.7 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.7 | 208.1 | 2.20× faster |
| log2 | 3 elements | 240.0 | 108.8 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| log10 | 3 elements | 239.6 | 108.5 | 2.21× faster |
| arctan | 3 elements | 242.1 | 109.6 | 2.21× faster |
| fmin.different | 3 elements | 238.3 | 107.7 | 2.21× faster |
| log | 3 elements | 234.6 | 106.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,437.5 | 5,167.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| integer add | 3 elements, int64 | 256.1 | 115.4 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,479.5 | 4,270.5 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 375.0 | 2.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.positive | 1,024 elements, int64 | 420.4 | 189.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,291.0 | 2.23× faster |
| sinh | 3 elements | 242.1 | 108.7 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.0 | 90.2 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 354.5 | 2.23× faster |
| exp | 3 elements | 237.3 | 106.3 | 2.23× faster |
| ceil | 1,024 elements | 413.2 | 185.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.5 | 5,166.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,041.0 | 2.24× faster |
| divide | 3 elements | 249.3 | 111.1 | 2.24× faster |
| copysign | 3 elements | 258.1 | 115.0 | 2.24× faster |
| random.rand | 1,024 elements | 3,777.5 | 1,683.1 | 2.24× faster |
| shape | 1,024 elements | 138.5 | 61.7 | 2.24× faster |
| 2D vector addition | pre-existing rows | 276.1 | 122.9 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.5 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 750.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 910.4 | 404.2 | 2.25× faster |
| empty like | 1,024 elements | 205.0 | 91.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,055.4 | 468.3 | 2.25× faster |
| 3D vector addition | pre-existing rows | 276.7 | 122.6 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,709.0 | 5,167.0 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 288.5 | 127.3 | 2.27× faster |
| shape | 3 elements | 140.0 | 61.7 | 2.27× faster |
| true divide | 3 elements | 252.1 | 111.1 | 2.27× faster |
| logical and | 1,024 elements | 1,063.9 | 468.8 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,729.5 | 5,167.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,292.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,208.0 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 375.0 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 291.5 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.5 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,225.0 | 8,835.4 | 2.29× faster |
| arcsin | 1,024 elements | 4,507.5 | 1,968.5 | 2.29× faster |
| 2D vector subtraction | pre-existing rows | 272.9 | 119.1 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 423.1 | 184.2 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,396.0 | 4,958.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 4,959.0 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 254.2 | 2.31× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.0 | 118.9 | 2.31× faster |
| 3D vector subtraction | pre-existing rows | 275.1 | 118.9 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 333.0 | 2.31× faster |
| isnan | 3 elements | 235.6 | 101.7 | 2.32× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.0 | 181.7 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 416.2 | 179.5 | 2.32× faster |
| Output reuse: var | 512 × 3, float64 | 13,110.4 | 5,637.5 | 2.33× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.4 | 117.9 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| signbit | 3 elements | 227.5 | 97.7 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,580.4 | 678.7 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,580.8 | 678.8 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.5 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.5 | 125.0 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,895.9 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,584.0 | 1,104.5 | 2.34× faster |
| arctan2 | 3 elements | 268.2 | 114.5 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,208.0 | 2.35× faster |
| integer multiply | 3 elements, int64 | 256.3 | 109.2 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| isinf | 3 elements | 234.8 | 100.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 229.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 229.5 | 2.36× faster |
| operator.divmod | 3 elements | 608.9 | 258.1 | 2.36× faster |
| integer subtract | 3 elements, int64 | 254.8 | 108.0 | 2.36× faster |
| copy | 3 elements | 281.9 | 119.4 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 291.0 | 2.36× faster |
| vstack | 1,024 elements | 1,460.0 | 617.9 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,916.0 | 5,042.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,208.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 1,750.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,854.5 | 4,979.5 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.5 | 529.2 | 2.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,095.8 | 5,495.9 | 2.38× faster |
| isfinite | 3 elements | 235.0 | 98.5 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,770.5 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,600.5 | 670.3 | 2.39× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 587.5 | 245.8 | 2.39× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 106.3 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,649.0 | 9,050.2 | 2.39× faster |
| Arguments: var correction | 512 × 3, float64 | 13,175.0 | 5,500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,479.5 | 4,792.0 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 4,792.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,227.1 | 5,510.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| Output reuse: std | 512 × 3, float64 | 13,583.3 | 5,650.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,583.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,041.0 | 3,750.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 708.5 | 2.41× faster |
| left shift | 3 elements | 256.9 | 106.4 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,229.5 | 1,750.0 | 2.42× faster |
| right shift | 3 elements | 255.8 | 105.7 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.7 | 429.2 | 2.43× faster |
| reshape | 3 elements | 414.8 | 170.6 | 2.43× faster |
| normalize | 1,024 elements | 1,467.2 | 603.2 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.2 | 566.7 | 2.43× faster |
| copysign | 1,024 elements | 701.9 | 288.3 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 291.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,916.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,645.5 | 3,542.0 | 2.44× faster |
| arccos | 3 elements | 236.3 | 96.6 | 2.45× faster |
| integer divmod | 3 elements, int64 | 599.4 | 245.0 | 2.45× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 102.1 | 2.45× faster |
| integer pow | 3 elements, int64 | 255.5 | 104.3 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,854.5 | 4,833.5 | 2.45× faster |
| integer power | 3 elements, int64 | 255.7 | 104.1 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.3 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,260.5 | 916.7 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,416.5 | 4,625.0 | 2.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,833.5 | 4,791.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,608.4 | 5,495.8 | 2.48× faster |
| hypot | 3 elements | 259.3 | 104.7 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,917.0 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| Arguments: std correction | 512 × 3, float64 | 13,662.5 | 5,508.3 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 4,583.0 | 2.48× faster |
| tan | 3 elements | 234.9 | 94.6 | 2.48× faster |
| count nonzero | 3 elements | 169.6 | 68.3 | 2.48× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,720.8 | 5,512.5 | 2.49× faster |
| transpose | 1 × 3 | 239.8 | 96.3 | 2.49× faster |
| transpose | 16 × 64 | 238.7 | 95.8 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 334.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 166.5 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 272.6 | 109.1 | 2.50× faster |
| cos | 3 elements | 236.4 | 94.6 | 2.50× faster |
| logical and | 3 elements | 262.9 | 105.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 250.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 250.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| unique: return counts | 512 elements | 7,522.9 | 3,008.3 | 2.50× faster |
| logical not | 3 elements | 232.8 | 92.9 | 2.51× faster |
| column stack | 1,024 elements | 1,833.1 | 730.6 | 2.51× faster |
| sin | 3 elements | 234.1 | 93.2 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 166.0 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.0 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 895.5 | 2.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 258.3 | 2.52× faster |
| unravel index | 3 elements | 459.2 | 182.3 | 2.52× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 104.2 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 887.5 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,566.7 | 3,785.5 | 2.53× faster |
| integer maximum | 3 elements, int64 | 255.0 | 100.5 | 2.54× faster |
| Output reuse: invert | 8 × 3, int64 | 254.1 | 100.0 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 270.5 | 2.54× faster |
| squared distance | 1,024 elements | 973.2 | 382.9 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 256.6 | 100.9 | 2.54× faster |
| bitwise and | 3 elements | 255.2 | 100.3 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,466.7 | 575.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,062.5 | 2,375.0 | 2.55× faster |
| nonzero | 3 elements | 335.6 | 131.3 | 2.56× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 254.2 | 2.56× faster |
| integer negative | 3 elements, int64 | 228.8 | 89.3 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 666.5 | 2.56× faster |
| integer remainder | 3 elements, int64 | 256.0 | 99.8 | 2.57× faster |
| integer minimum | 3 elements, int64 | 256.0 | 99.7 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer mod | 3 elements, int64 | 256.3 | 99.7 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 422.9 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.5 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.5 | 2.57× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 254.1 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,935.4 | 2,689.6 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 156.3 | 2.59× faster |
| integer absolute | 3 elements, int64 | 230.0 | 88.9 | 2.59× faster |
| sign | 3 elements | 235.4 | 90.9 | 2.59× faster |
| integer positive | 3 elements, int64 | 231.3 | 89.1 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 268.5 | 103.4 | 2.60× faster |
| positive | 3 elements | 231.8 | 89.2 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 104.2 | 2.60× faster |
| 2D vector component-wise division | pre-existing rows | 265.2 | 102.0 | 2.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| bitwise xor | 3 elements | 256.9 | 98.8 | 2.60× faster |
| bitwise or | 3 elements | 257.1 | 98.8 | 2.60× faster |
| isscalar | 1,024 elements | 468.5 | 180.0 | 2.60× faster |
| bitwise not | 3 elements | 232.5 | 89.3 | 2.60× faster |
| bitwise invert | 3 elements | 232.1 | 89.1 | 2.60× faster |
| invert | 3 elements | 232.7 | 89.2 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,437.5 | 4,000.0 | 2.61× faster |
| integer abs | 3 elements, int64 | 229.7 | 88.0 | 2.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,750.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| integer remainder | 1,024 elements, int64 | 1,827.9 | 697.7 | 2.62× faster |
| 3D vector component-wise division | pre-existing rows | 267.6 | 102.1 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 273.8 | 104.4 | 2.62× faster |
| integer mod | 1,024 elements, int64 | 1,828.8 | 697.3 | 2.62× faster |
| isscalar | 3 elements | 470.4 | 179.2 | 2.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 689.6 | 262.5 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.5 | 1,750.0 | 2.63× faster |
| linalg.norm | 1,024 elements | 816.4 | 310.2 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 917.0 | 2.64× faster |
| result type | 3 elements | 134.7 | 51.1 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 916.5 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 3,833.0 | 2.64× faster |
| ceil | 3 elements | 232.9 | 88.0 | 2.65× faster |
| count nonzero | 1,024 elements | 512.7 | 193.7 | 2.65× faster |
| integer operator.power | 3 elements, int64 | 266.1 | 100.5 | 2.65× faster |
| maximum | 3 elements | 261.8 | 98.8 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,604.5 | 4,000.0 | 2.65× faster |
| operator.right shift | 3 elements | 270.9 | 101.9 | 2.66× faster |
| unravel index | 1,024 elements | 1,845.2 | 693.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 250.0 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 312.5 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,375.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,283.3 | 1,977.0 | 2.67× faster |
| minimum | 3 elements | 261.8 | 97.9 | 2.67× faster |
| searchsorted | 1,024 elements | 7,971.9 | 2,975.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,166.5 | 3,792.0 | 2.68× faster |
| operator.left shift | 3 elements | 271.1 | 101.1 | 2.68× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,850.6 | 688.1 | 2.69× faster |
| integer equal | 3 elements, int64 | 255.3 | 94.9 | 2.69× faster |
| integer less | 3 elements, int64 | 256.6 | 95.2 | 2.70× faster |
| integer less equal | 3 elements, int64 | 256.6 | 95.2 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 958.0 | 2.70× faster |
| integer not equal | 3 elements, int64 | 256.3 | 94.9 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,959.0 | 3,312.5 | 2.70× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.3 | 150.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| Array method: sum | 1,024 elements | 572.8 | 211.4 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| integer greater equal | 3 elements, int64 | 258.4 | 95.2 | 2.71× faster |
| integer greater | 3 elements, int64 | 257.1 | 94.6 | 2.72× faster |
| diag | 32 elements | 884.8 | 325.4 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 150.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 229.5 | 2.72× faster |
| arange | 3 elements | 259.7 | 95.3 | 2.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 91.7 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,645.5 | 3,166.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,333.0 | 2.73× faster |
| integer power | 1,024 elements, int64 | 1,816.9 | 664.9 | 2.73× faster |
| integer pow | 1,024 elements, int64 | 1,816.6 | 664.2 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.5 | 792.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 792.0 | 2.74× faster |
| greater | 3 elements | 259.0 | 94.6 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.4 | 665.2 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,520.5 | 4,916.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 833.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,416.0 | 4,875.0 | 2.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| greater equal | 3 elements | 262.7 | 95.2 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.0 | 3,125.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,187.5 | 791.0 | 2.77× faster |
| sqrt | 3 elements | 226.5 | 81.8 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 264.5 | 95.4 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,312.5 | 833.0 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 316.7 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 231.9 | 83.5 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,271.0 | 2.78× faster |
| column stack | 3 elements | 1,044.4 | 375.4 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| less equal | 3 elements | 264.9 | 95.2 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,666.0 | 958.0 | 2.78× faster |
| equal | 3 elements | 264.4 | 94.9 | 2.79× faster |
| not equal | 3 elements | 264.5 | 94.8 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,145.5 | 4,708.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 791.0 | 2.79× faster |
| less | 3 elements | 265.9 | 95.2 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,723.0 | 616.7 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| round.decimals | 3 elements | 1,411.3 | 505.0 | 2.79× faster |
| operator.floordiv | 3 elements | 271.6 | 97.1 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,042.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,187.5 | 4,708.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,756.2 | 625.0 | 2.81× faster |
| absolute | 3 elements | 235.7 | 83.8 | 2.81× faster |
| negative | 3 elements | 234.1 | 83.2 | 2.81× faster |
| abs | 3 elements | 234.8 | 83.4 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| floor | 3 elements | 233.1 | 82.7 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 2,870.8 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,417.0 | 1,208.0 | 2.83× faster |
| vstack | 3 elements | 1,132.1 | 399.8 | 2.83× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,404.1 | 495.8 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.6 | 737.5 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 237.2 | 83.5 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 272.2 | 95.2 | 2.86× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 358.3 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 271.9 | 94.9 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 271.9 | 94.9 | 2.87× faster |
| ix  | 1,024 elements | 1,308.8 | 456.5 | 2.87× faster |
| bool | scalar 1,024 | 161.2 | 56.2 | 2.87× faster |
| Arguments: bincount weights | 512 elements | 1,637.5 | 570.8 | 2.87× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,916.5 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,292.0 | 2.87× faster |
| around.decimals | 3 elements | 1,415.2 | 492.9 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 273.4 | 95.2 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,396.0 | 833.0 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 273.0 | 94.9 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 272.3 | 94.6 | 2.88× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 137.5 | 2.88× faster |
| Array method: astype | 1,024 elements | 647.8 | 224.9 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 240.9 | 83.6 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.5 | 94.9 | 2.88× faster |
| bool | scalar 3 | 160.4 | 55.6 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 750.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.8 | 94.1 | 2.89× faster |
| operator.xor | 3 elements | 274.2 | 94.9 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 229.5 | 2.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 229.5 | 2.90× faster |
| matmul | 1,024 elements | 654.5 | 225.5 | 2.90× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,004.2 | 345.8 | 2.90× faster |
| squeeze | 1 × 3 | 193.7 | 66.7 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| stack | 1,024 elements | 1,587.2 | 545.7 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 229.1 | 2.91× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 622.9 | 2.91× faster |
| take | 1,024 elements | 2,847.5 | 978.3 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,916.0 | 1,000.0 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,187.5 | 750.0 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 244.4 | 83.6 | 2.92× faster |
| Output reuse: subtract | 8 × 3, float64 | 402.0 | 137.5 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 270.5 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,460.4 | 1,183.3 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 833.0 | 2.93× faster |
| floor divide | 1,024 elements | 5,180.0 | 1,769.8 | 2.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,481.3 | 504.2 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,229.5 | 4,500.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,584.0 | 875.0 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 245.1 | 82.9 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,270.5 | 4,479.5 | 2.96× faster |
| 3D vector unary plus | pre-existing rows | 246.6 | 83.2 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,167.0 | 2.96× faster |
| fliplr | 3 elements | 228.7 | 77.1 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 243.0 | 81.9 | 2.97× faster |
| ix  | 3 elements | 1,299.4 | 437.8 | 2.97× faster |
| Arguments: full like shape | 512 × 3, float64 | 977.1 | 329.2 | 2.97× faster |
| random.uniform | 1,024 elements | 5,111.7 | 1,721.3 | 2.97× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 270.8 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 792.0 | 2.97× faster |
| fliplr | 1,024 elements | 228.7 | 76.9 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,833.0 | 4,312.5 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,167.0 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 250.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,563.0 | 4,541.0 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 209.0 | 2.99× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 954.2 | 318.8 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| dot | 1,024 elements | 507.5 | 169.3 | 3.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 316.7 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,833.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 166.5 | 3.00× faster |
| determinant | 32 × 32 | 4,788.5 | 1,594.1 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 208.0 | 3.00× faster |
| diff | 1,024 elements | 1,293.3 | 430.2 | 3.01× faster |
| array | 1,024 elements | 20,037.7 | 6,664.0 | 3.01× faster |
| linalg.det | 32 × 32 | 4,793.7 | 1,593.1 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,917.0 | 4,292.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.0 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 242.8 | 80.5 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.4 | 416.7 | 3.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 958.0 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,712.5 | 1,558.4 | 3.02× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.6 | 82.5 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 262.5 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,583.0 | 4,479.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 3,000.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,031.2 | 3,950.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.5 | 4,333.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 792.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.5 | 3,000.0 | 3.06× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 750.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,937.5 | 3,250.0 | 3.06× faster |
| Array method: max | 3 elements | 374.0 | 122.3 | 3.06× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 133.4 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 133.4 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 625.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.0 | 3,125.0 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,637.5 | 533.3 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 260.4 | 3.07× faster |
| Arguments: ones like shape | 512 × 3, float64 | 979.2 | 318.7 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,209.0 | 4,292.0 | 3.08× faster |
| sort | 3 elements, non-monotonic | 509.2 | 165.4 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 500.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,643.7 | 533.3 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 958.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,416.0 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,584.0 | 833.5 | 3.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 208.0 | 3.10× faster |
| in-place bitwise and | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.5 | 3,208.0 | 3.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 646.0 | 208.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,666.0 | 1,500.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| diag | 3 elements | 651.9 | 209.4 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,166.7 | 695.9 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,541.5 | 1,458.0 | 3.11× faster |
| random.rand | 3 elements | 344.2 | 110.4 | 3.12× faster |
| Array method: min | 3 elements | 374.6 | 120.1 | 3.12× faster |
| Array method: prod | 3 elements | 427.1 | 136.9 | 3.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| broadcast arrays | 1,024 elements | 756.0 | 240.8 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 583.0 | 3.14× faster |
| eye | 32 × 32 | 984.6 | 312.7 | 3.15× faster |
| broadcast arrays | 3 elements | 758.3 | 240.8 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 542.0 | 3.15× faster |
| array equiv | 3 elements | 922.3 | 292.5 | 3.15× faster |
| inner | 1,024 elements | 599.8 | 190.0 | 3.16× faster |
| hypot | 1,024 elements | 2,275.7 | 720.4 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,237.5 | 708.3 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.5 | 683.3 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 500.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 500.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 250.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 311.0 | 98.1 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,491.7 | 2,362.5 | 3.17× faster |
| flatnonzero | 3 elements | 585.8 | 184.6 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,268.7 | 1,975.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 958.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 958.0 | 3.18× faster |
| distance | 1,024 elements | 1,311.8 | 411.4 | 3.19× faster |
| in-place left shift | 1,024 elements | 667.0 | 209.0 | 3.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 225.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 319.4 | 99.6 | 3.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,633.3 | 820.8 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,208.5 | 1,000.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 584.0 | 3.21× faster |
| Output reuse: clip | 8 × 3, float64 | 1,204.2 | 375.0 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,812.5 | 562.5 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 917.0 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,129.2 | 350.0 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 625.0 | 3.23× faster |
| not equal | 1,024 elements | 673.8 | 208.2 | 3.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,016.7 | 3.24× faster |
| greater | 1,024 elements | 673.5 | 207.9 | 3.24× faster |
| greater equal | 1,024 elements | 673.7 | 207.9 | 3.24× faster |
| squared length | 1,024 elements | 518.6 | 160.0 | 3.24× faster |
| positive | 1,024 elements | 631.5 | 194.8 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 854.5 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.5 | 167.0 | 3.24× faster |
| less equal | 1,024 elements | 675.1 | 208.1 | 3.24× faster |
| less | 1,024 elements | 676.1 | 207.8 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 666.0 | 3.25× faster |
| hstack | 1,024 elements | 1,159.2 | 355.4 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 229.5 | 3.27× faster |
| 3D vector negation | pre-existing rows | 246.5 | 75.4 | 3.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,008.3 | 308.3 | 3.27× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,164.6 | 1,575.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| 2D vector negation | pre-existing rows | 246.5 | 74.9 | 3.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,646.0 | 500.0 | 3.29× faster |
| moveaxis | 1 × 3 | 1,566.5 | 475.4 | 3.30× faster |
| moveaxis | 16 × 64 | 1,569.4 | 476.2 | 3.30× faster |
| equal | 1,024 elements | 673.4 | 204.3 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,333.5 | 4,041.5 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.5 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,118.3 | 4,277.3 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 854.5 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,291.5 | 4,000.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,875.0 | 3,854.0 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 542.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,489.6 | 1,342.2 | 3.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,812.5 | 541.5 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,937.5 | 3,854.5 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 350.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 583.0 | 3.36× faster |
| all | 1,024 elements | 1,466.4 | 436.0 | 3.36× faster |
| int64 | scalar 1,024 | 184.4 | 54.6 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,716.6 | 1,395.8 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| intp | scalar 3 | 186.2 | 55.0 | 3.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 658.3 | 3.39× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,285.4 | 379.2 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 541.0 | 3.39× faster |
| intp | scalar 1,024 | 185.8 | 54.8 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.5 | 3.39× faster |
| int64 | scalar 3 | 185.6 | 54.6 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 625.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 208.5 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 1,533.3 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 208.0 | 3.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,135.4 | 333.3 | 3.41× faster |
| array equiv | 1,024 elements | 1,370.4 | 402.1 | 3.41× faster |
| rollaxis | 16 × 64 | 389.4 | 114.2 | 3.41× faster |
| rollaxis | 1 × 3 | 390.0 | 114.2 | 3.42× faster |
| in-place power | 1,024 elements | 854.5 | 250.0 | 3.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,854.5 | 542.0 | 3.42× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.6 | 216.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| operator.matmul | 1,024 elements | 654.2 | 190.6 | 3.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,833.0 | 3.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,754.2 | 2,539.6 | 3.45× faster |
| eye | 2 × 2 | 673.3 | 195.0 | 3.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 129.1 | 3.45× faster |
| array equal | 3 elements | 762.3 | 220.6 | 3.46× faster |
| trace | 32 × 32 | 693.1 | 200.4 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| vecdot | 1,024 elements | 615.2 | 177.5 | 3.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,250.0 | 3.47× faster |
| full | 1,024 elements | 635.4 | 183.3 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 937.5 | 3.47× faster |
| logical or | 1,024 elements | 1,064.6 | 306.8 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 2,854.5 | 3.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 875.0 | 3.48× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 875.0 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,539.6 | 441.7 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 917.0 | 3.50× faster |
| Array method: prod | 1,024 elements | 1,715.0 | 489.0 | 3.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 208.0 | 3.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.9 | 283.3 | 3.52× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 520.5 | 3.52× faster |
| Array method: any | 3 elements | 712.3 | 201.3 | 3.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 729.5 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 541.0 | 3.54× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.9 | 175.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,084.0 | 1,708.0 | 3.56× faster |
| Array protocol: iter | 3 int64 elements | 427.8 | 119.9 | 3.57× faster |
| diff | 3 elements | 1,087.5 | 304.6 | 3.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 979.5 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.1 | 266.7 | 3.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 791.0 | 3.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,583.0 | 1,000.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,709.0 | 3.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,416.5 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.5 | 3.60× faster |
| meshgrid | two 32-element vectors | 6,314.4 | 1,755.2 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 958.0 | 3.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,520.5 | 1,250.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| full like | 1,024 elements | 734.8 | 202.7 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,162.5 | 1,975.0 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,625.0 | 2,375.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,583.0 | 3.63× faster |
| divmod | 3 elements | 609.4 | 167.7 | 3.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.2 | 262.5 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,170.9 | 1,970.9 | 3.64× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 804.2 | 220.8 | 3.64× faster |
| take | 3 elements | 574.4 | 157.7 | 3.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,125.0 | 583.0 | 3.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,770.9 | 1,308.3 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 834.0 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 958.5 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 833.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 541.5 | 3.66× faster |
| where | 1,024 elements | 1,051.3 | 287.0 | 3.66× faster |
| array equal | 1,024 elements | 1,219.6 | 332.7 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,667.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,666.5 | 3.68× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,229.2 | 6,589.6 | 3.68× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,185.5 | 6,572.9 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,562.5 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,827.1 | 495.8 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.1 | 1,804.1 | 3.69× faster |
| trace | 1 × 3 | 684.6 | 185.6 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| in-place mod | 1,024 elements | 2,000.0 | 542.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,554.1 | 420.8 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 417.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,542.0 | 958.0 | 3.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.3 | 110.4 | 3.70× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 208.0 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,000.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,187.5 | 3.72× faster |
| identity | 32 × 32 | 1,219.2 | 327.3 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.5 | 3.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.5 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,541.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.0 | 1,729.5 | 3.73× faster |
| Arguments: astype dtype | 512 × 3, float64 | 889.5 | 237.5 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| Output reuse: greater | 8 × 3, float64 | 414.6 | 110.4 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,052.1 | 1,875.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| Output reuse: less | 8 × 3, float64 | 408.3 | 108.4 | 3.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,687.5 | 448.0 | 3.77× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 825.0 | 218.8 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 187.5 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.5 | 1,541.0 | 3.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,798.0 | 6,539.6 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| stack | 3 elements | 1,225.8 | 322.4 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,708.5 | 3.80× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| ones | 1,024 elements | 698.8 | 183.2 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.5 | 3.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 729.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,771.0 | 1,500.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,771.0 | 1,500.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,854.0 | 1,520.5 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 521.4 | 135.2 | 3.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 875.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,937.0 | 2,833.5 | 3.86× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,387.5 | 6,577.1 | 3.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,770.5 | 458.0 | 3.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 458.0 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.2 | 135.6 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,483.3 | 1,414.6 | 3.88× faster |
| isneginf | 1,024 elements | 1,126.2 | 290.4 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,334.0 | 1,375.0 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,062.5 | 3.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,531.3 | 6,568.7 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.5 | 1,666.0 | 3.89× faster |
| Output reuse: prod | 512 × 3, float64 | 3,843.8 | 987.5 | 3.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,516.6 | 1,416.7 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.5 | 3.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 895.5 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 895.5 | 3.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,654.1 | 6,562.5 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.3 | 129.3 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,600.0 | 408.3 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,395.5 | 1,375.0 | 3.92× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.5 | 283.4 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,542.0 | 1,666.5 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.6 | 245.8 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.3 | 134.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,416.0 | 1,375.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.5 | 1,375.0 | 3.94× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,810.5 | 6,547.9 | 3.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| expand dims | 3 elements | 913.3 | 230.8 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| around | 1,024 elements | 789.0 | 199.2 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,539.6 | 3.97× faster |
| expand dims | 1,024 elements | 919.0 | 231.2 | 3.97× faster |
| ravel multi index | 3 elements | 589.4 | 147.9 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,667.0 | 417.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.5 | 136.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.5 | 112.6 | 4.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,441.6 | 6,572.9 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.2 | 136.2 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 412.5 | 4.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,187.5 | 542.0 | 4.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 408.3 | 4.04× faster |
| bincount | 1,024 elements | 1,549.0 | 383.3 | 4.04× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,541.5 | 625.0 | 4.07× faster |
| 2D vector addition | indexed row, tuple as right operand | 526.7 | 129.5 | 4.07× faster |
| round | 1,024 elements | 785.7 | 193.0 | 4.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.5 | 875.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 562.5 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.6 | 134.7 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,020.5 | 250.0 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.0 | 128.2 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,000.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,500.0 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 524.3 | 127.5 | 4.11× faster |
| broadcast shapes | 3 elements | 769.4 | 186.7 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,042.0 | 4.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,438.0 | 834.0 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.5 | 4.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 473.0 | 114.6 | 4.13× faster |
| fromiter | 1,024 elements | 11,809.2 | 2,859.4 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,208.5 | 1,500.0 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.3 | 128.3 | 4.14× faster |
| Array method: sum | 3 elements | 376.1 | 90.8 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.0 | 1,500.0 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,229.0 | 1,500.0 | 4.15× faster |
| broadcast shapes | 1,024 elements | 776.7 | 186.7 | 4.16× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,127.1 | 270.9 | 4.16× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 500.0 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 187.5 | 4.18× faster |
| cumsum | 1,024 elements | 4,376.0 | 1,045.8 | 4.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| argmax | 1,024 elements | 1,300.8 | 310.6 | 4.19× faster |
| integer true divide | 3 elements, int64 | 533.6 | 127.4 | 4.19× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.6 | 122.4 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 875.0 | 208.0 | 4.21× faster |
| Output reuse: greater | 512 × 3, float64 | 964.6 | 229.2 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.5 | 502.0 | 4.21× faster |
| Output reuse: equal | 512 × 3, float64 | 975.0 | 231.2 | 4.22× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 487.5 | 4.22× faster |
| integer divide | 3 elements, int64 | 538.1 | 127.4 | 4.22× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,381.2 | 800.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,851.3 | 4,686.9 | 4.24× faster |
| interp.unordered | 3 elements | 496.9 | 117.3 | 4.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,770.5 | 1,354.5 | 4.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| ptp | 1,024 elements | 1,476.9 | 345.2 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.7 | 127.9 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,412.5 | 329.2 | 4.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 548.0 | 127.7 | 4.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 895.5 | 208.0 | 4.31× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 150.0 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.7 | 127.4 | 4.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,334.0 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,047.9 | 475.0 | 4.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.4 | 187.5 | 4.32× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,260.4 | 754.2 | 4.32× faster |
| in-place left shift | 3 elements | 541.0 | 125.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,250.0 | 750.0 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 812.5 | 187.5 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| Array method: mean | 1,024 elements | 1,360.4 | 313.3 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 604.5 | 4.34× faster |
| identity | 2 × 2 | 907.7 | 208.7 | 4.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 541.0 | 4.35× faster |
| array split | 1,024 elements | 3,441.9 | 790.4 | 4.35× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.5 | 123.6 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,101.9 | 4,611.9 | 4.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 917.0 | 4.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,729.5 | 625.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.5 | 4.37× faster |
| interp | 3 elements | 496.5 | 113.5 | 4.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,185.4 | 270.9 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,083.5 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.5 | 209.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 916.5 | 4.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 541.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.5 | 583.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| meshgrid | two 3-element vectors | 5,769.6 | 1,298.1 | 4.44× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 612.5 | 137.5 | 4.45× faster |
| split | 1,024 elements | 3,778.3 | 844.2 | 4.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,220.8 | 941.7 | 4.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,416.5 | 1,208.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| integer operator.true divide | 3 elements, int64 | 544.3 | 121.1 | 4.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.0 | 542.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 834.0 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 312.5 | 4.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.0 | 625.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,729.5 | 1,042.0 | 4.54× faster |
| broadcast to | 1,024 elements | 1,380.0 | 302.9 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,966.6 | 1,089.6 | 4.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,416.5 | 1,187.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 453.5 | 99.3 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| broadcast to | 3 elements | 1,381.9 | 302.3 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.7 | 99.1 | 4.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 791.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 500.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 291.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 625.0 | 4.60× faster |
| array split | 3 elements | 2,982.9 | 648.1 | 4.60× faster |
| 2D vector addition | existing row, tuple as right operand | 453.1 | 98.3 | 4.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 750.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,270.5 | 708.0 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,137.5 | 462.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D vector addition | existing row, tuple as left operand | 455.3 | 98.2 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,354.5 | 292.0 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 458.0 | 4.64× faster |
| indices | 32 × 32 | 2,024.2 | 435.4 | 4.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 416.5 | 4.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 791.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 625.0 | 4.67× faster |
| ones like | 1,024 elements | 855.6 | 182.9 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 333.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.0 | 541.5 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as right operand | 451.1 | 96.1 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,562.5 | 545.8 | 4.69× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.0 | 875.0 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,866.7 | 1,027.1 | 4.74× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,541.7 | 325.0 | 4.74× faster |
| split | 3 elements | 3,330.0 | 701.7 | 4.75× faster |
| prod | 1,024 elements | 2,180.8 | 459.0 | 4.75× faster |
| full | 3 elements | 475.4 | 100.0 | 4.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,258.3 | 475.0 | 4.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,835.5 | 1,437.5 | 4.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 875.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,331.2 | 279.2 | 4.77× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,129.1 | 445.9 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.8 | 92.1 | 4.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 916.0 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 270.5 | 4.78× faster |
| in-place floor divide | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.7 | 99.8 | 4.79× faster |
| zeros like | 1,024 elements | 809.9 | 169.2 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.2 | 94.2 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| matmul | 3 elements | 514.7 | 107.1 | 4.81× faster |
| full like | 3 elements | 579.4 | 120.4 | 4.81× faster |
| zeros like: dtype=int | 512 elements | 806.2 | 166.7 | 4.84× faster |
| zeros like: dtype=float | 512 elements | 806.2 | 166.7 | 4.84× faster |
| amin | 1,024 elements | 912.7 | 188.7 | 4.84× faster |
| amax | 1,024 elements | 915.2 | 189.2 | 4.84× faster |
| 3D vector subtraction | existing row, tuple as left operand | 478.5 | 98.8 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 2,167.0 | 4.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 395.5 | 4.85× faster |
| 3D vector addition | existing row, tuple as right operand | 476.0 | 98.2 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.5 | 833.5 | 4.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,229.5 | 666.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.5 | 875.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,064.6 | 6,795.8 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 625.0 | 4.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 625.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| where | 3 elements | 520.9 | 106.8 | 4.88× faster |
| flatnonzero | 1,024 elements | 2,638.8 | 539.0 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as right operand | 475.8 | 97.0 | 4.91× faster |
| nonzero | 1,024 elements | 2,389.8 | 486.7 | 4.91× faster |
| rad2deg | 1,024 elements | 1,271.0 | 258.8 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 3D vector addition | existing row, tuple as left operand | 478.5 | 97.1 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.5 | 625.0 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.2 | 583.3 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 583.3 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 916.0 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.0 | 93.5 | 4.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.3 | 89.1 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.5 | 95.2 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| repeat | 3 elements | 564.0 | 112.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 542.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 250.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,250.0 | 250.0 | 5.00× faster |
| remainder | 1,024 elements | 5,197.0 | 1,038.8 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,354.5 | 270.5 | 5.01× faster |
| mod | 1,024 elements | 5,205.3 | 1,038.7 | 5.01× faster |
| sum | 1,024 elements | 1,051.1 | 209.6 | 5.01× faster |
| std | 1,024 elements | 5,353.1 | 1,067.1 | 5.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,937.5 | 583.0 | 5.04× faster |
| vecdot | 3 elements | 464.4 | 92.1 | 5.04× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 875.0 | 5.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,312.5 | 458.0 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,822.9 | 558.3 | 5.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 584.0 | 5.07× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,237.5 | 441.7 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| Output reuse: stack | 512 × 3, float64 | 6,125.0 | 1,206.3 | 5.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 750.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.2 | 91.6 | 5.09× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 120.9 | 5.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 777.1 | 152.1 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,977.1 | 5,831.3 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 542.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,729.5 | 917.0 | 5.16× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,806.2 | 350.0 | 5.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 667.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 493.9 | 95.0 | 5.20× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 858.3 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 833.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 291.5 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 1,917.0 | 5.22× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,675.0 | 320.9 | 5.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 541.0 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,042.0 | 1,917.0 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| degrees | 1,024 elements | 1,272.7 | 242.7 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 459.0 | 5.26× faster |
| 2D vector cross product | pre-existing rows | 301.3 | 57.2 | 5.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,747.9 | 520.8 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,554.2 | 5,785.4 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 541.5 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 459.0 | 5.31× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 133.3 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 133.3 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 270.5 | 5.31× faster |
| clip | 1,024 elements | 1,893.9 | 355.9 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,667.0 | 875.0 | 5.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,514.5 | 283.3 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.5 | 1,792.0 | 5.35× faster |
| zeros like: dtype=float | 8 elements | 704.2 | 131.3 | 5.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 458.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 542.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| Array method: all | 3 elements | 645.8 | 119.7 | 5.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 583.0 | 5.43× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 325.0 | 5.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.5 | 709.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 1,000.0 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,404.2 | 441.7 | 5.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,187.5 | 583.5 | 5.46× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 137.5 | 5.49× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 1,792.0 | 5.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 542.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 625.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,444.0 | 1,531.2 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| ravel multi index | 1,024 elements | 3,542.7 | 639.0 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,625.0 | 834.0 | 5.55× faster |
| interp.unordered | 1,024 elements | 52,013.3 | 9,345.2 | 5.57× faster |
| linspace: dtype=float64 | 512 samples | 2,972.9 | 533.3 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,537.5 | 275.0 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 625.0 | 5.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 542.0 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.5 | 5.62× faster |
| Array method: any | 1,024 elements | 1,095.2 | 194.6 | 5.63× faster |
| radians | 1,024 elements | 1,270.6 | 225.7 | 5.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,400.0 | 775.0 | 5.68× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,562.5 | 275.0 | 5.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| deg2rad | 1,024 elements | 1,272.9 | 222.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 417.0 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 6,639.5 | 1,154.1 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.0 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 687.5 | 5.82× faster |
| fabs | 1,024 elements | 1,261.9 | 216.7 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| tile | 1,024 elements | 1,890.2 | 322.5 | 5.86× faster |
| argwhere | 1,024 elements | 3,754.4 | 638.8 | 5.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.1 | 200.0 | 5.90× faster |
| searchsorted | 3 elements | 558.3 | 94.6 | 5.90× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,152.1 | 364.6 | 5.90× faster |
| argmin | 3 elements | 614.4 | 103.7 | 5.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 666.5 | 5.94× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argmax | 3 elements | 622.1 | 104.4 | 5.96× faster |
| Array method: mean | 3 elements | 1,165.6 | 195.6 | 5.96× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 295.9 | 5.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,202.1 | 366.7 | 6.01× faster |
| operator.matmul | 3 elements | 507.9 | 84.4 | 6.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.2 | 200.0 | 6.02× faster |
| inner | 3 elements | 460.0 | 75.8 | 6.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,529.2 | 416.7 | 6.07× faster |
| unique: return index | 512 elements | 13,662.5 | 2,245.8 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,402.1 | 391.6 | 6.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 8,014.6 | 1,306.3 | 6.14× faster |
| around | 3 elements | 609.8 | 99.0 | 6.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 458.0 | 6.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.2 | 154.2 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 417.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 458.5 | 6.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 417.0 | 6.25× faster |
| hstack | 3 elements | 834.3 | 133.1 | 6.27× faster |
| Output reuse: amax | 8 × 3, float64 | 1,204.1 | 191.7 | 6.28× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,125.0 | 179.1 | 6.28× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,352.1 | 533.3 | 6.29× faster |
| argsort | 3 elements, non-monotonic | 736.9 | 117.1 | 6.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,660.4 | 262.5 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 416.0 | 6.36× faster |
| Output reuse: logical and | 8 × 3, float64 | 929.2 | 145.9 | 6.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 458.0 | 6.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 416.0 | 6.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 179.2 | 6.42× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 1,352.1 | 6.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,229.0 | 812.5 | 6.44× faster |
| mean | 1,024 elements | 1,556.2 | 239.8 | 6.49× faster |
| linspace: dtype=int64 | 512 samples | 3,722.9 | 570.9 | 6.52× faster |
| unique: return index | 8 elements | 2,597.9 | 395.8 | 6.56× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 55.2 | 6.59× faster |
| dot | 3 elements | 364.3 | 55.2 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 154.1 | 6.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.1 | 845.8 | 6.63× faster |
| diagflat | 32 elements | 2,527.1 | 379.0 | 6.67× faster |
| 2D vector dot product | pre-existing rows | 364.1 | 54.5 | 6.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 927.0 | 137.5 | 6.74× faster |
| ones | 3 elements | 541.0 | 80.2 | 6.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.5 | 458.0 | 6.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 1,979.5 | 292.0 | 6.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 687.5 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.7 | 170.8 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 520.5 | 6.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 416.0 | 6.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 625.0 | 6.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,172.9 | 170.8 | 6.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 209.0 | 6.88× faster |
| Output reuse: amin | 8 × 3, float64 | 1,233.4 | 179.2 | 6.88× faster |
| Output reuse: all | 512 × 3, float64 | 4,510.4 | 654.2 | 6.89× faster |
| Arguments: unique options | 512 elements | 20,375.0 | 2,954.2 | 6.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,729.5 | 250.0 | 6.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,479.5 | 792.0 | 6.92× faster |
| ones like | 3 elements | 690.6 | 99.0 | 6.98× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,725.0 | 1,816.7 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,520.5 | 500.0 | 7.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,768.8 | 250.0 | 7.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,183.3 | 308.3 | 7.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 458.5 | 7.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 933.3 | 131.3 | 7.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 416.0 | 7.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| isclose | 1,024 elements | 9,690.2 | 1,361.5 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 382.5 | 53.7 | 7.12× faster |
| squared length | 3 elements | 381.8 | 53.6 | 7.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,466.7 | 1,750.0 | 7.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,645.5 | 792.0 | 7.13× faster |
| linspace: dtype=bool | 512 samples | 3,377.1 | 470.8 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.0 | 458.0 | 7.19× faster |
| round | 3 elements | 603.0 | 83.9 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 382.0 | 53.1 | 7.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,429.2 | 337.5 | 7.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,568.8 | 1,745.9 | 7.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,489.6 | 345.8 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,104.5 | 292.0 | 7.21× faster |
| argmin | 1,024 elements | 1,302.3 | 179.8 | 7.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 458.0 | 7.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 375.0 | 7.28× faster |
| allclose | 1,024 elements | 10,580.4 | 1,424.4 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,812.5 | 1,583.0 | 7.46× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,818.7 | 375.0 | 7.52× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,541.7 | 6,720.8 | 7.52× faster |
| outer | 3 elements | 1,063.1 | 141.0 | 7.54× faster |
| cumsum | 3 elements | 825.0 | 109.4 | 7.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 125.0 | 7.57× faster |
| isposinf | 1,024 elements | 1,443.1 | 190.4 | 7.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.0 | 458.0 | 7.60× faster |
| linspace: dtype=float64 | 8 samples | 2,566.6 | 337.5 | 7.60× faster |
| linspace: dtype=int64 | 8 samples | 2,979.1 | 391.7 | 7.61× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,506.2 | 198.0 | 7.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,833.0 | 500.0 | 7.67× faster |
| ptp | 3 elements | 1,289.6 | 168.1 | 7.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,508.3 | 195.8 | 7.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 417.0 | 7.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.0 | 395.5 | 7.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,164.1 | 149.1 | 7.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 416.0 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,090.2 | 521.7 | 7.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,043.7 | 2,679.1 | 7.85× faster |
| Output reuse: isneginf | 8 × 3, float64 | 804.2 | 102.1 | 7.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 395.5 | 7.90× faster |
| random.uniform | 3 elements | 1,060.0 | 132.5 | 8.00× faster |
| isneginf | 3 elements | 780.4 | 97.3 | 8.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,687.5 | 708.0 | 8.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 375.0 | 8.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,020.5 | 250.0 | 8.08× faster |
| Arguments: interp period | 8 elements | 5,512.4 | 679.2 | 8.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,225.0 | 150.0 | 8.17× faster |
| zeros like | 3 elements | 641.2 | 78.4 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 628.8 | 76.8 | 8.19× faster |
| outer | 1,024 elements | 8,597.3 | 1,048.8 | 8.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 167.0 | 8.23× faster |
| squared distance | 3 elements | 631.7 | 76.6 | 8.25× faster |
| linspace: endpoint=False | 512 samples | 2,616.7 | 316.7 | 8.26× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,104.1 | 133.3 | 8.28× faster |
| cross | 1,024 × 3 | 14,892.9 | 1,787.9 | 8.33× faster |
| linspace: retstep=True | 512 samples | 2,816.6 | 337.5 | 8.35× faster |
| prod | 3 elements | 852.1 | 102.1 | 8.35× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,112.5 | 133.3 | 8.35× faster |
| Output reuse: any | 512 × 3, float64 | 4,187.5 | 500.0 | 8.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.6 | 195.8 | 8.38× faster |
| Arguments: index memoryview | 8 × 3, float64 | 979.1 | 116.7 | 8.39× faster |
| indices | 2 × 2 | 1,459.0 | 173.5 | 8.41× faster |
| diagflat | 3 elements | 2,252.3 | 267.3 | 8.43× faster |
| linspace: dtype=bool | 8 samples | 2,741.6 | 325.0 | 8.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,658.3 | 195.8 | 8.47× faster |
| 2D vector squared distance | pre-existing rows | 627.5 | 74.0 | 8.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,525.0 | 650.0 | 8.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,813.0 | 1,375.0 | 8.59× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| cumprod | 3 elements | 825.4 | 94.7 | 8.72× faster |
| any | 3 elements | 1,079.0 | 122.9 | 8.78× faster |
| Output reuse: take | 512 × 3, float64 | 3,887.5 | 441.7 | 8.80× faster |
| linspace: retstep=True | 8 samples | 2,391.7 | 270.9 | 8.83× faster |
| linspace: endpoint=False | 8 samples | 2,212.5 | 245.9 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| interp.periodic | 3 elements | 5,232.9 | 578.5 | 9.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 458.5 | 9.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| distance | 3 elements | 955.2 | 103.1 | 9.26× faster |
| 3D vector distance | pre-existing rows | 959.4 | 103.2 | 9.30× faster |
| amax | 3 elements | 818.3 | 86.7 | 9.44× faster |
| linspace | 1,024 elements | 2,961.5 | 312.5 | 9.48× faster |
| 2D vector distance | pre-existing rows | 955.8 | 100.4 | 9.52× faster |
| sum | 3 elements | 851.9 | 88.9 | 9.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,364.6 | 350.0 | 9.61× faster |
| amin | 3 elements | 821.6 | 85.1 | 9.65× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,216.6 | 125.0 | 9.73× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 225.0 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| clip | 3 elements | 1,158.1 | 118.0 | 9.81× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,195.9 | 220.9 | 9.94× faster |
| roll | 1,024 elements | 3,463.3 | 341.9 | 10.13× faster |
| isposinf | 3 elements | 988.3 | 97.1 | 10.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 167.0 | 10.23× faster |
| Output reuse: mean | 8 × 3, float64 | 2,068.8 | 200.0 | 10.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,041.0 | 583.5 | 10.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,812.5 | 175.0 | 10.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,479.5 | 625.0 | 10.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,084.0 | 584.0 | 10.42× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,047.9 | 100.0 | 10.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 583.5 | 10.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,683.3 | 158.3 | 10.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,233.3 | 668.8 | 10.82× faster |
| linalg.norm | 3 elements | 675.3 | 61.7 | 10.94× faster |
| 3D vector length (norm) | pre-existing rows | 681.7 | 61.7 | 11.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,459.0 | 583.0 | 11.08× faster |
| mean | 3 elements | 1,359.2 | 121.7 | 11.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,541.0 | 584.0 | 11.20× faster |
| 2D vector length (norm) | pre-existing rows | 680.6 | 60.7 | 11.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,541.5 | 583.0 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 208.0 | 11.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| nansum | 3 elements, finite/NaN | 2,087.3 | 180.2 | 11.58× faster |
| interp | 1,024 elements | 4,848.3 | 416.7 | 11.63× faster |
| random.randint | 3 elements | 2,174.4 | 184.2 | 11.80× faster |
| any | 1,024 elements | 1,464.8 | 123.1 | 11.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,677.1 | 1,216.7 | 12.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.9 | 12.30× faster |
| all | 3 elements | 1,057.3 | 84.4 | 12.53× faster |
| unique: return counts | 8 elements | 4,422.9 | 350.0 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,791.5 | 458.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 458.0 | 12.65× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,539.6 | 200.0 | 12.70× faster |
| Output reuse: var | 8 × 3, float64 | 5,035.4 | 395.8 | 12.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.0 | 458.0 | 12.74× faster |
| linalg.det | 3 × 3 | 1,423.7 | 110.5 | 12.88× faster |
| determinant | 3 × 3 | 1,428.3 | 110.3 | 12.95× faster |
| roll | 3 elements | 3,230.4 | 247.1 | 13.07× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,835.4 | 2,325.0 | 13.26× faster |
| Output reuse: std | 8 × 3, float64 | 5,356.3 | 400.0 | 13.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,166.5 | 458.0 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,187.5 | 458.0 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.0 | 458.0 | 13.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,683.3 | 566.7 | 13.56× faster |
| argwhere | 3 elements | 1,256.6 | 91.3 | 13.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,770.5 | 417.0 | 13.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,425.0 | 2,258.4 | 13.91× faster |
| tile | 3 elements | 1,621.7 | 116.5 | 13.92× faster |
| linspace | 3 elements | 2,259.4 | 161.6 | 13.98× faster |
| normalize | 3 elements | 1,077.6 | 76.3 | 14.12× faster |
| Arguments: unique equal nan | 8 elements | 4,356.3 | 308.4 | 14.13× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,883.3 | 133.3 | 14.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.0 | 375.0 | 14.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 167.0 | 14.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 208.0 | 14.22× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,864.6 | 2,325.0 | 14.57× faster |
| 3D vector normalization | pre-existing rows | 1,123.5 | 76.1 | 14.76× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,718.7 | 1,875.0 | 14.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 417.0 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,114.3 | 74.4 | 14.98× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,168.8 | 1,875.0 | 15.02× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,256.3 | 1,866.6 | 15.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.0 | 375.0 | 15.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,318.7 | 1,850.0 | 15.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,308.3 | 150.0 | 15.39× faster |
| Arguments: unique options | 8 elements | 7,604.1 | 491.6 | 15.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,156.2 | 333.3 | 15.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,768.7 | 437.5 | 15.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,762.5 | 816.7 | 15.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 333.0 | 16.14× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,000.0 | 1,608.4 | 16.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,127.1 | 1,612.5 | 16.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,437.5 | 333.0 | 16.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,116.7 | 312.5 | 16.37× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,125.0 | 312.5 | 16.40× faster |
| nanmax | 3 elements, finite/NaN | 1,533.3 | 92.5 | 16.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,441.2 | 1,648.3 | 16.65× faster |
| nanmin | 3 elements, finite/NaN | 1,537.1 | 92.1 | 16.69× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,583.5 | 333.0 | 16.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,552.1 | 1,579.2 | 16.81× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,083.3 | 300.0 | 16.94× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,039.6 | 1,581.3 | 17.10× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,502.1 | 320.8 | 17.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 334.0 | 17.22× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,792.0 | 333.0 | 17.39× faster |
| random.seed | seed value | 1,510.2 | 86.7 | 17.42× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,208.0 | 292.0 | 17.84× faster |
| Arguments: std correction | 8 × 3, float64 | 5,439.6 | 304.1 | 17.89× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,393.8 | 300.0 | 17.98× faster |
| Array protocol: contains | 3 int64 elements | 962.5 | 50.5 | 19.06× faster |
| linspace: array endpoints, axis=1 | 512 samples | 14,025.0 | 691.6 | 20.28× faster |
| unique | 3 elements | 3,791.0 | 185.4 | 20.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 167.0 | 20.71× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,908.3 | 2,300.0 | 22.57× faster |
| unique | 1,024 elements | 13,595.4 | 522.5 | 26.02× faster |
| std | 3 elements | 4,649.0 | 172.7 | 26.92× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,804.2 | 579.2 | 27.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,191.7 | 1,304.6 | 28.51× faster |
| unique: axis=0, return index | 8 × 2 | 13,010.5 | 439.5 | 29.60× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,995.8 | 600.0 | 29.99× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,595.8 | 5,395.9 | 31.80× faster |
| unique: axis=0, return counts | 512 × 2 | 125,368.7 | 3,939.6 | 31.82× faster |
| unique: axis=0, return counts | 8 × 2 | 14,697.9 | 443.8 | 33.12× faster |
| isclose | 3 elements | 7,401.9 | 215.4 | 34.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,972.9 | 3,975.0 | 35.46× faster |
| unique: axis=0, return index | 512 × 2 | 133,643.8 | 3,377.1 | 39.57× faster |
| allclose | 3 elements | 8,370.0 | 120.6 | 69.40× faster |
| cross | 3 elements | 9,530.4 | 80.9 | 117.80× faster |
| 3D vector cross product | pre-existing rows | 9,564.9 | 80.6 | 118.67× faster |
| Array protocol: repr | 3 int64 elements | 10,023.7 | 81.5 | 122.99× faster |
| coplanar | 4 points | 11,551.2 | 48.5 | 238.17× faster |
| coplanar | 1,024 points | 696,242.1 | 1,082.1 | 643.42× faster |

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
