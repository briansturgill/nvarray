# nvarray full benchmark (arm64, darwin)

**2026-12-16 03:46 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.15× faster** · Average nvarray vs NumPy: **4.78× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,751.5 | 2,835.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 59.4 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 300.0 | same speed |
| asarray | 3 elements | 59.0 | 58.7 | 1.01× faster |
| asarray | 1,024 elements | 58.8 | 58.5 | 1.01× faster |
| Output reuse: exp | 512 × 3, float64 | 3,968.8 | 3,941.7 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 12,006.3 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,020.9 | 9,929.2 | 1.01× faster |
| Array method: reshape | 1,024 elements | 143.1 | 137.1 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 202.9 | 193.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 215.4 | 203.3 | 1.06× faster |
| Array method: tolist | 3 elements | 110.6 | 101.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,020.4 | 10,847.1 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,396.0 | 6,667.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,667.0 | 6,833.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,435.0 | 46,458.1 | 1.13× faster |
| Array method: transpose | 1,024 elements | 144.2 | 126.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,174.2 | 57,878.5 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,307.3 | 50,961.5 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 791.0 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.0 | 6,458.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,254.1 | 1,076.2 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,609.6 | 38,221.2 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 6,625.0 | 1.18× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,475.0 | 8,868.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 18,645.5 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.5 | 18,792.0 | 1.19× faster |
| Array method: transpose | 3 elements | 150.8 | 127.1 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,279.2 | 5,137.5 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 404.2 | 329.1 | 1.23× faster |
| Array method: reshape | 3 elements | 142.8 | 115.9 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,265.2 | 5,855.2 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 165.6 | 133.3 | 1.24× faster |
| Array method: ravel | 3 elements | 97.2 | 77.2 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.2 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,754.2 | 5,362.5 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 7,417.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.3 | 102.9 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 754.2 | 566.6 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 239.8 | 179.4 | 1.34× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,175.0 | 866.6 | 1.36× faster |
| Output reuse: cos | 512 × 3, float64 | 3,712.5 | 2,729.2 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 520.5 | 1.36× faster |
| Output reuse: log2 | 8 × 3, float64 | 308.3 | 225.0 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 6,667.0 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,533.3 | 11,300.0 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,812.5 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,556.3 | 11,295.8 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,666.0 | 7,000.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,485.8 | 1,075.8 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,833.0 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,804.2 | 11,362.5 | 1.39× faster |
| float64 | scalar 3 | 84.6 | 60.8 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 7,417.0 | 1.39× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 417.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.5 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 416.0 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,209.0 | 1.40× faster |
| float64 | scalar 1,024 | 84.8 | 60.2 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 503.9 | 357.3 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 507.9 | 357.9 | 1.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 256.2 | 179.2 | 1.43× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 308.3 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,959.0 | 6,250.0 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 6,208.0 | 1.44× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| Output reuse: logical not | 512 × 3, float64 | 808.3 | 556.2 | 1.45× faster |
| divide | 1,024 elements | 486.7 | 333.9 | 1.46× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,166.0 | 1.46× faster |
| true divide | 1,024 elements | 487.8 | 334.0 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 139.2 | 95.2 | 1.46× faster |
| log | 1,024 elements | 3,186.2 | 2,178.3 | 1.46× faster |
| Output reuse: sin | 512 × 3, float64 | 3,833.4 | 2,616.7 | 1.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,125.0 | 1.47× faster |
| frombuffer.writable | 3 elements | 139.4 | 94.8 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,009.6 | 1,366.5 | 1.47× faster |
| Output reuse: log10 | 8 × 3, float64 | 318.7 | 216.7 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 820.9 | 556.2 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,597.6 | 1,079.8 | 1.48× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,333.5 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,598.8 | 1,075.6 | 1.49× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 179.1 | 1.49× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 212.5 | 1.49× faster |
| Output reuse: log | 512 × 3, float64 | 4,712.5 | 3,154.1 | 1.49× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 818.8 | 545.8 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 8,167.0 | 1.51× faster |
| nvarray | 1,024 elements | 240.9 | 160.0 | 1.51× faster |
| flip | 1,024 elements | 267.5 | 177.3 | 1.51× faster |
| atleast 1d | 3 elements | 160.0 | 106.0 | 1.51× faster |
| flip | 3 elements | 267.3 | 176.9 | 1.51× faster |
| logical xor | 1,024 elements | 973.3 | 644.1 | 1.51× faster |
| atleast 1d | 1,024 elements | 160.2 | 106.0 | 1.51× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,347.9 | 889.6 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 8,375.0 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.6 | 225.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.8 | 2,483.4 | 1.52× faster |
| cos | 1,024 elements | 2,852.9 | 1,873.5 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 331.3 | 216.6 | 1.53× faster |
| sqrt | 1,024 elements | 602.3 | 392.5 | 1.53× faster |
| Output reuse: expm1 | 8 × 3, float64 | 308.4 | 200.0 | 1.54× faster |
| sin | 1,024 elements | 2,773.6 | 1,797.7 | 1.54× faster |
| repeat | 1,024 elements | 1,273.1 | 820.4 | 1.55× faster |
| Output reuse: sin | 8 × 3, float64 | 304.1 | 195.8 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 7,792.0 | 1.55× faster |
| Output reuse: cos | 8 × 3, float64 | 304.2 | 195.8 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 7,625.0 | 1.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,054.2 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.5 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 331.2 | 212.5 | 1.56× faster |
| log2 | 1,024 elements | 3,302.7 | 2,117.1 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.5 | 1.56× faster |
| maximum | 1,024 elements | 500.0 | 319.7 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,084.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,187.5 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,187.5 | 1.58× faster |
| iterable | 3 elements | 93.3 | 59.2 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,104.5 | 1,333.0 | 1.58× faster |
| iterable | 1,024 elements | 93.5 | 59.0 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 429.2 | 270.8 | 1.58× faster |
| minimum | 1,024 elements | 500.4 | 314.7 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,959.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,917.0 | 1.61× faster |
| isnan | 1,024 elements | 379.2 | 235.4 | 1.61× faster |
| in-place mod | 1,024 elements | 2,020.5 | 1,250.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 316.7 | 195.8 | 1.62× faster |
| Output reuse: arcsin | 8 × 3, float64 | 337.5 | 208.4 | 1.62× faster |
| isinf | 1,024 elements | 379.0 | 234.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 8,354.5 | 1.63× faster |
| empty | 1,024 elements | 145.0 | 89.1 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 916.7 | 562.5 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,167.0 | 1.63× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 635.5 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 6,333.0 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 433.4 | 264.5 | 1.64× faster |
| log10 | 1,024 elements | 3,574.0 | 2,180.4 | 1.64× faster |
| Output reuse: tan | 512 × 3, float64 | 4,445.8 | 2,708.3 | 1.64× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,150.0 | 1.65× faster |
| var | 3 elements | 4,352.3 | 2,633.8 | 1.65× faster |
| square | 3 elements | 231.5 | 139.8 | 1.66× faster |
| power | 3 elements | 274.0 | 165.3 | 1.66× faster |
| pow | 3 elements | 274.1 | 165.2 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,146.0 | 1,292.0 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 1,895.0 | 1,139.4 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,097.9 | 1,260.4 | 1.66× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| var | 1,024 elements | 5,113.8 | 3,065.0 | 1.67× faster |
| expm1 | 1,024 elements | 3,232.5 | 1,932.9 | 1.67× faster |
| Array method: flatten | 1,024 elements | 338.4 | 202.3 | 1.67× faster |
| sinh | 1,024 elements | 3,429.4 | 2,047.7 | 1.67× faster |
| array | 3 elements | 224.2 | 133.8 | 1.68× faster |
| square | 1,024 elements | 399.8 | 237.7 | 1.68× faster |
| frombuffer | 1,024 elements | 157.5 | 93.5 | 1.68× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,708.4 | 2,787.5 | 1.69× faster |
| frombuffer | 3 elements | 157.1 | 92.9 | 1.69× faster |
| Array method: copy | 1,024 elements | 336.9 | 198.3 | 1.70× faster |
| ndim | 1,024 elements | 120.4 | 70.6 | 1.71× faster |
| ndim | 3 elements | 120.2 | 70.4 | 1.71× faster |
| empty | 3 elements | 120.5 | 70.3 | 1.71× faster |
| sqrt out | 512 elements | 443.7 | 258.3 | 1.72× faster |
| zeros | 3 elements | 127.8 | 74.2 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 460.4 | 266.6 | 1.73× faster |
| Output reuse: invert | 512 × 3, int64 | 450.0 | 260.5 | 1.73× faster |
| nvarray | 3 elements | 127.8 | 73.9 | 1.73× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 158.3 | 1.74× faster |
| arccos | 1,024 elements | 4,175.6 | 2,385.5 | 1.75× faster |
| trunc | 1,024 elements | 408.1 | 232.9 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.0 | 2,584.0 | 1.76× faster |
| trunc | 3 elements | 236.9 | 134.8 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,542.0 | 2,583.0 | 1.76× faster |
| round.decimals | 1,024 elements | 1,930.0 | 1,094.8 | 1.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 370.9 | 1.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.2 | 370.9 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,000.0 | 5,658.3 | 1.77× faster |
| around.decimals | 1,024 elements | 1,930.4 | 1,092.1 | 1.77× faster |
| Output reuse: rint | 512 × 3, float64 | 429.2 | 241.7 | 1.78× faster |
| isfinite | 1,024 elements | 366.5 | 206.0 | 1.78× faster |
| sin out | 512 elements | 1,775.0 | 995.8 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,379.2 | 3,016.7 | 1.78× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,222.9 | 3,479.2 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,029.1 | 1,689.5 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.2 | 406.2 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,716.7 | 3,172.9 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,042.0 | 6,125.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 668.7 | 370.8 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,083.5 | 6,125.0 | 1.81× faster |
| logical not | 1,024 elements | 634.5 | 350.6 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 441.6 | 243.8 | 1.81× faster |
| arctan | 1,024 elements | 3,907.3 | 2,155.6 | 1.81× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 672.9 | 370.8 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 917.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,166.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.4 | 141.7 | 1.82× faster |
| Output reuse: floor | 512 × 3, float64 | 433.3 | 237.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,187.5 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 433.4 | 237.5 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 958.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 266.7 | 145.8 | 1.83× faster |
| add | 1,024 elements | 458.5 | 250.5 | 1.83× faster |
| Array method: flatten | 3 elements | 175.0 | 95.6 | 1.83× faster |
| concatenate | 1,024 elements | 683.5 | 372.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| Array method: copy | 3 elements | 169.8 | 92.5 | 1.84× faster |
| subtract | 1,024 elements | 458.2 | 249.3 | 1.84× faster |
| fmax | 1,024 elements | 495.4 | 269.0 | 1.84× faster |
| fmin | 1,024 elements | 496.9 | 268.8 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 347.9 | 187.5 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 202.0 | 1.86× faster |
| multiply | 1,024 elements | 458.7 | 246.8 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 450.7 | 241.8 | 1.86× faster |
| Output reuse: power | 8 × 3, float64 | 591.7 | 316.7 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,458.0 | 2,375.0 | 1.88× faster |
| diagonal | 1 × 3 | 396.9 | 210.8 | 1.88× faster |
| diagonal | 32 × 32 | 395.8 | 209.8 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 833.4 | 441.7 | 1.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 7,125.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.9 | 433.3 | 1.89× faster |
| rint | 1,024 elements | 393.3 | 207.5 | 1.90× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 6,958.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 437.5 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 612.5 | 320.8 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.4 | 162.5 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| remainder | 3 elements | 273.1 | 142.9 | 1.91× faster |
| fmin.different | 1,024 elements | 481.7 | 251.9 | 1.91× faster |
| tan | 1,024 elements | 3,565.5 | 1,862.4 | 1.91× faster |
| mod | 3 elements | 273.9 | 143.0 | 1.92× faster |
| Output reuse: fmin | 512 × 3, float64 | 845.9 | 441.6 | 1.92× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 429.2 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 162.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 1,667.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,125.0 | 1.93× faster |
| right shift | 1,024 elements | 496.9 | 257.9 | 1.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,558.3 | 808.3 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 2,375.0 | 1.93× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| log1p | 1,024 elements | 4,581.5 | 2,357.7 | 1.94× faster |
| size | 3 elements | 144.6 | 74.4 | 1.94× faster |
| bitwise or | 1,024 elements | 449.7 | 231.1 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.2 | 433.8 | 1.95× faster |
| fromiter | 3 elements | 352.7 | 181.2 | 1.95× faster |
| size | 1,024 elements | 144.6 | 74.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,667.0 | 1.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,412.5 | 1.95× faster |
| bitwise and | 1,024 elements | 452.1 | 231.4 | 1.95× faster |
| bitwise xor | 1,024 elements | 452.1 | 231.3 | 1.95× faster |
| atleast 2d | 1,024 elements | 302.3 | 154.4 | 1.96× faster |
| copysign | 3 elements | 256.9 | 131.2 | 1.96× faster |
| atleast 2d | 3 elements | 303.1 | 154.6 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,041.0 | 1.96× faster |
| bincount | 3 elements | 236.5 | 120.4 | 1.96× faster |
| left shift | 1,024 elements | 466.7 | 237.4 | 1.97× faster |
| operator.right shift | 1,024 elements | 521.8 | 265.2 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,500.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,750.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.5 | 1,750.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,791.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 727.5 | 366.8 | 1.98× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.5 | 1,500.0 | 1.99× faster |
| fmax | 3 elements | 260.2 | 130.8 | 1.99× faster |
| empty like | 3 elements | 179.4 | 90.0 | 1.99× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 417.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 833.5 | 417.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 450.0 | 225.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 125.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 401.8 | 200.4 | 2.00× faster |
| fmin | 3 elements | 261.9 | 130.6 | 2.01× faster |
| fabs | 3 elements | 230.2 | 114.4 | 2.01× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 335.4 | 166.6 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 283.3 | 2.01× faster |
| operator.left shift | 1,024 elements | 494.3 | 245.1 | 2.02× faster |
| add | 3 elements | 262.7 | 129.6 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,236.4 | 1,103.1 | 2.03× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 150.0 | 2.03× faster |
| arcsinh | 3 elements | 251.7 | 124.0 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,219.9 | 1,093.6 | 2.03× faster |
| signbit | 1,024 elements | 346.9 | 170.6 | 2.03× faster |
| copy | 1,024 elements | 443.5 | 217.9 | 2.04× faster |
| integer absolute | 1,024 elements, int64 | 407.1 | 200.0 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.6 | 229.2 | 2.04× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.9 | 231.2 | 2.04× faster |
| negative | 1,024 elements | 410.0 | 201.2 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.0 | 227.5 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.5 | 228.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| absolute | 1,024 elements | 407.9 | 199.6 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 482.2 | 235.8 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 562.5 | 275.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,618.5 | 788.1 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,621.2 | 788.1 | 2.06× faster |
| degrees | 3 elements | 231.6 | 112.2 | 2.06× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 191.7 | 2.07× faster |
| integer equal | 1,024 elements, int64 | 432.1 | 209.1 | 2.07× faster |
| abs | 1,024 elements | 406.6 | 196.6 | 2.07× faster |
| rad2deg | 3 elements | 230.9 | 111.6 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.7 | 2.07× faster |
| operator.xor | 1,024 elements | 470.8 | 227.0 | 2.07× faster |
| Output reuse: floor divide | 8 × 3, float64 | 518.8 | 250.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| integer less | 1,024 elements, int64 | 436.0 | 210.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| integer operator.multiply | 1,024 elements, int64 | 749.6 | 360.4 | 2.08× faster |
| pow | 1,024 elements | 7,681.3 | 3,693.0 | 2.08× faster |
| power | 1,024 elements | 7,684.2 | 3,689.1 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 404.6 | 194.2 | 2.08× faster |
| integer not equal | 1,024 elements, int64 | 437.1 | 209.6 | 2.09× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 479.2 | 229.2 | 2.09× faster |
| deg2rad | 3 elements | 232.1 | 111.0 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 437.3 | 209.1 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| where(condition): 2d | 512 × 2 | 4,445.8 | 2,122.9 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,801.9 | 1,337.2 | 2.10× faster |
| multiply | 3 elements | 261.3 | 124.6 | 2.10× faster |
| arcsin | 3 elements | 240.0 | 114.4 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| radians | 3 elements | 230.7 | 109.8 | 2.10× faster |
| divmod | 1,024 elements | 5,275.5 | 2,509.0 | 2.10× faster |
| subtract | 3 elements | 262.2 | 124.7 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 341.7 | 162.5 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,687.5 | 2,229.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| integer greater | 1,024 elements, int64 | 439.8 | 209.0 | 2.10× faster |
| Output reuse: sum | 512 × 3, float64 | 4,156.2 | 1,975.0 | 2.10× faster |
| integer less equal | 1,024 elements, int64 | 440.4 | 209.2 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 395.5 | 2.11× faster |
| floor divide | 3 elements | 270.4 | 128.2 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| arctan2 | 1,024 elements | 6,895.7 | 3,257.4 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| reshape | 1,024 elements | 407.5 | 191.7 | 2.13× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 195.9 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,625.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.9 | 108.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| integer operator.negative | 1,024 elements, int64 | 413.7 | 194.1 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| ceil | 1,024 elements | 404.0 | 189.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.5 | 2,208.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 459.0 | 2.13× faster |
| logical xor | 3 elements | 262.0 | 122.7 | 2.14× faster |
| floor | 1,024 elements | 406.5 | 190.3 | 2.14× faster |
| Array method: astype | 3 elements | 215.2 | 100.6 | 2.14× faster |
| arange | 1,024 elements | 426.1 | 199.1 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 292.0 | 2.14× faster |
| rint | 3 elements | 226.3 | 105.4 | 2.15× faster |
| integer abs | 1,024 elements, int64 | 407.2 | 189.6 | 2.15× faster |
| integer add | 1,024 elements, int64 | 452.9 | 210.8 | 2.15× faster |
| bitwise invert | 1,024 elements | 403.6 | 187.7 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.5 | 2.16× faster |
| log1p | 3 elements | 240.4 | 111.3 | 2.16× faster |
| invert | 1,024 elements | 405.5 | 187.7 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 448.7 | 207.4 | 2.16× faster |
| bitwise not | 1,024 elements | 405.9 | 187.6 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 250.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 270.5 | 125.0 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 125.0 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| Arguments: index range | 512 × 3, float64 | 16,816.6 | 7,752.1 | 2.17× faster |
| Output reuse: isinf | 512 × 3, float64 | 425.0 | 195.9 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 462.5 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 958.5 | 2.17× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.9 | 262.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.5 | 4,500.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,500.0 | 2.18× faster |
| Output reuse: positive | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| arctan | 3 elements | 237.7 | 109.0 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 345.8 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 277.9 | 127.3 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,584.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 453.2 | 207.4 | 2.19× faster |
| concatenate | 3 elements | 383.3 | 175.4 | 2.19× faster |
| Array method: max | 1,024 elements | 465.1 | 212.8 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,334.0 | 2.19× faster |
| fmin.different | 3 elements | 238.3 | 109.0 | 2.19× faster |
| logical or | 3 elements | 268.9 | 122.9 | 2.19× faster |
| sinh | 3 elements | 234.8 | 107.3 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.1 | 275.0 | 2.19× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 239.5 | 2.19× faster |
| log2 | 3 elements | 239.4 | 109.2 | 2.19× faster |
| sign | 1,024 elements | 980.9 | 447.3 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,417.0 | 4,291.5 | 2.19× faster |
| expm1 | 3 elements | 237.7 | 108.1 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| Array method: min | 1,024 elements | 465.9 | 211.4 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.4 | 207.6 | 2.21× faster |
| log | 3 elements | 234.8 | 106.3 | 2.21× faster |
| integer operator.less equal | 1,024 elements, int64 | 457.9 | 207.3 | 2.21× faster |
| integer operator.greater equal | 1,024 elements, int64 | 457.9 | 207.3 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 1,292.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,416.5 | 5,167.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,520.5 | 5,208.0 | 2.21× faster |
| log10 | 3 elements | 238.7 | 107.9 | 2.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,843.8 | 833.3 | 2.21× faster |
| integer operator.greater | 1,024 elements, int64 | 459.3 | 207.3 | 2.22× faster |
| exp | 3 elements | 237.3 | 106.9 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 199.4 | 89.8 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 834.0 | 375.0 | 2.22× faster |
| integer operator.positive | 1,024 elements, int64 | 426.8 | 191.8 | 2.23× faster |
| integer operator.add | 1,024 elements, int64 | 483.3 | 216.7 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 1,083.0 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 179.2 | 2.23× faster |
| integer add | 3 elements, int64 | 257.0 | 115.1 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,250.0 | 2.24× faster |
| random.rand | 1,024 elements | 3,773.5 | 1,683.3 | 2.24× faster |
| Output reuse: add | 512 × 3, float64 | 616.7 | 275.0 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,542.0 | 2.24× faster |
| 2D vector addition | pre-existing rows | 278.1 | 123.9 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 3D vector addition | pre-existing rows | 278.7 | 124.1 | 2.25× faster |
| true divide | 3 elements | 254.7 | 113.4 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.5 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| divide | 3 elements | 255.4 | 113.5 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,292.0 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 912.5 | 404.2 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 418.4 | 185.3 | 2.26× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 395.5 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.5 | 5,167.0 | 2.27× faster |
| empty like | 1,024 elements | 205.4 | 90.6 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 459.0 | 2.27× faster |
| logical and | 1,024 elements | 1,060.3 | 467.0 | 2.27× faster |
| 3D vector subtraction | pre-existing rows | 274.2 | 120.6 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,167.0 | 2.27× faster |
| 2D vector subtraction | pre-existing rows | 272.4 | 119.6 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 750.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,416.0 | 5,000.0 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.5 | 5,000.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,507.7 | 1,968.3 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| Array method: all | 1,024 elements | 1,074.7 | 468.2 | 2.30× faster |
| isfinite | 3 elements | 234.4 | 102.1 | 2.30× faster |
| Output reuse: sign | 8 × 3, float64 | 258.3 | 112.5 | 2.30× faster |
| isnan | 3 elements | 234.0 | 101.9 | 2.30× faster |
| integer divide | 1,024 elements, int64 | 1,573.6 | 684.8 | 2.30× faster |
| integer true divide | 1,024 elements, int64 | 1,575.4 | 684.8 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 416.9 | 181.0 | 2.30× faster |
| signbit | 3 elements | 226.9 | 98.5 | 2.30× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,064.6 | 8,702.1 | 2.31× faster |
| arctan2 | 3 elements | 269.9 | 116.6 | 2.31× faster |
| shape | 1,024 elements | 137.5 | 59.4 | 2.31× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.9 | 120.9 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,041.0 | 2.32× faster |
| Output reuse: var | 512 × 3, float64 | 13,258.3 | 5,708.3 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| shape | 3 elements | 137.9 | 59.2 | 2.33× faster |
| isinf | 3 elements | 234.0 | 100.4 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 875.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,812.5 | 5,062.5 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 750.0 | 2.33× faster |
| Output reuse: negative | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.3 | 119.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,792.0 | 5,042.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 1,167.0 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,350.0 | 5,706.3 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 354.5 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,459.0 | 4,875.0 | 2.35× faster |
| vstack | 1,024 elements | 1,460.0 | 621.0 | 2.35× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,589.6 | 675.1 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,166.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 229.5 | 2.36× faster |
| Output reuse: rint | 8 × 3, float64 | 245.9 | 104.1 | 2.36× faster |
| copy | 3 elements | 281.9 | 119.2 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,250.0 | 5,595.8 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 791.5 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| integer multiply | 3 elements, int64 | 260.1 | 109.3 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 1,750.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.0 | 1,750.0 | 2.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.6 | 437.5 | 2.38× faster |
| operator.divmod | 3 elements | 611.9 | 257.0 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,417.0 | 4,792.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,584.0 | 1,084.0 | 2.38× faster |
| normalize | 1,024 elements | 1,450.9 | 608.4 | 2.38× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,283.3 | 537.5 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 375.0 | 2.39× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,383.3 | 579.2 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,628.3 | 9,055.8 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 1,167.0 | 2.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,185.5 | 5,508.3 | 2.39× faster |
| integer subtract | 3 elements, int64 | 258.4 | 107.9 | 2.39× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 581.3 | 241.7 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 1,917.0 | 2.41× faster |
| Arguments: var correction | 512 × 3, float64 | 13,200.0 | 5,470.8 | 2.41× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,872.9 | 2,841.6 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,167.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 4,833.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| integer divmod | 3 elements, int64 | 600.8 | 245.7 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,231.3 | 912.5 | 2.45× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 375.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,687.5 | 1,916.5 | 2.45× faster |
| maximum | 3 elements | 263.9 | 107.8 | 2.45× faster |
| arccos | 3 elements | 235.1 | 96.0 | 2.45× faster |
| reshape | 3 elements | 419.4 | 171.2 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 833.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.5 | 229.5 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.9 | 110.5 | 2.45× faster |
| integer pow | 3 elements, int64 | 257.5 | 105.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,667.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,666.5 | 2.45× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,908.4 | 2,812.5 | 2.46× faster |
| Output reuse: signbit | 8 × 3, float64 | 245.9 | 100.0 | 2.46× faster |
| integer power | 3 elements, int64 | 257.6 | 104.7 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.9 | 241.6 | 2.47× faster |
| right shift | 3 elements | 260.1 | 105.4 | 2.47× faster |
| minimum | 3 elements | 264.1 | 107.0 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,416.5 | 4,625.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| unravel index | 3 elements | 459.6 | 186.0 | 2.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,752.1 | 5,560.4 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,354.5 | 4,584.0 | 2.48× faster |
| Output reuse: invert | 8 × 3, int64 | 248.0 | 100.0 | 2.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,833.5 | 4,770.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,687.5 | 3,500.0 | 2.48× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,675.0 | 5,504.2 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,416.5 | 2.49× faster |
| transpose | 1 × 3 | 238.5 | 95.8 | 2.49× faster |
| Output reuse: isfinite | 8 × 3, float64 | 254.2 | 102.1 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 520.5 | 209.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 334.0 | 2.49× faster |
| transpose | 16 × 64 | 239.2 | 95.8 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 416.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 614.6 | 245.8 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,020.5 | 1,208.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 333.0 | 2.50× faster |
| tan | 3 elements | 238.1 | 95.1 | 2.50× faster |
| Arguments: std correction | 512 × 3, float64 | 13,689.6 | 5,464.5 | 2.51× faster |
| cos | 3 elements | 238.0 | 95.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,667.0 | 3,458.5 | 2.51× faster |
| count nonzero | 3 elements | 165.0 | 65.8 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 2,375.0 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| unique: return counts | 512 elements | 7,610.4 | 3,025.0 | 2.52× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 158.4 | 2.53× faster |
| column stack | 1,024 elements | 1,835.2 | 725.8 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 312.5 | 2.53× faster |
| hypot | 3 elements | 260.1 | 102.6 | 2.54× faster |
| left shift | 3 elements | 268.3 | 105.8 | 2.54× faster |
| sin | 3 elements | 237.8 | 93.7 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 256.4 | 100.9 | 2.54× faster |
| squared distance | 1,024 elements | 973.9 | 383.1 | 2.54× faster |
| nonzero | 3 elements | 330.0 | 129.8 | 2.54× faster |
| integer positive | 3 elements, int64 | 230.8 | 90.7 | 2.54× faster |
| integer negative | 3 elements, int64 | 230.1 | 90.4 | 2.55× faster |
| Arguments: interp period | 512 elements | 9,543.7 | 3,723.0 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| Output reuse: clip | 512 × 3, float64 | 2,247.9 | 875.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 269.7 | 104.7 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 268.7 | 104.2 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| integer remainder | 3 elements, int64 | 261.5 | 101.3 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 420.9 | 2.58× faster |
| integer operator.add | 3 elements, int64 | 281.4 | 108.9 | 2.58× faster |
| logical and | 3 elements | 268.7 | 103.9 | 2.59× faster |
| integer mod | 3 elements, int64 | 261.8 | 101.1 | 2.59× faster |
| positive | 3 elements | 234.9 | 90.6 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 154.2 | 2.59× faster |
| integer abs | 3 elements, int64 | 231.4 | 89.2 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.5 | 1,750.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 231.3 | 89.1 | 2.60× faster |
| bitwise or | 3 elements | 257.7 | 99.1 | 2.60× faster |
| invert | 3 elements | 233.6 | 89.7 | 2.60× faster |
| bitwise xor | 3 elements | 258.9 | 99.4 | 2.60× faster |
| bitwise and | 3 elements | 259.1 | 99.2 | 2.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,491.7 | 570.8 | 2.61× faster |
| result type | 1,024 elements | 134.6 | 51.5 | 2.61× faster |
| sign | 3 elements | 239.4 | 91.5 | 2.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| result type | 3 elements | 134.8 | 51.5 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,291.5 | 875.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,584.0 | 1,750.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.5 | 4,000.0 | 2.62× faster |
| linalg.norm | 1,024 elements | 811.9 | 309.9 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 368.7 | 2.63× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.4 | 250.0 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 268.9 | 102.0 | 2.64× faster |
| logical not | 3 elements | 234.9 | 89.1 | 2.64× faster |
| bitwise not | 3 elements | 235.7 | 89.4 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 770.5 | 292.0 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| bitwise invert | 3 elements | 236.3 | 89.4 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,848.5 | 698.1 | 2.65× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 895.5 | 2.65× faster |
| isscalar | 3 elements | 474.8 | 179.0 | 2.65× faster |
| isscalar | 1,024 elements | 472.1 | 177.9 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 312.5 | 2.67× faster |
| searchsorted | 1,024 elements | 7,958.5 | 2,978.8 | 2.67× faster |
| copysign | 1,024 elements | 701.0 | 262.3 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,285.4 | 1,977.1 | 2.67× faster |
| count nonzero | 1,024 elements | 504.0 | 188.5 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,562.5 | 3,937.5 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 277.8 | 103.5 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 268.5 | 99.9 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,084.0 | 3,750.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 4,375.0 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 958.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,125.0 | 3,750.0 | 2.70× faster |
| integer less | 3 elements, int64 | 262.5 | 97.0 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 258.4 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 4,333.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer not equal | 3 elements, int64 | 258.1 | 95.1 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.5 | 2.72× faster |
| integer equal | 3 elements, int64 | 259.0 | 95.3 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,437.5 | 4,937.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,958.0 | 2.72× faster |
| integer maximum | 3 elements, int64 | 256.2 | 94.0 | 2.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 91.7 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,083.0 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,837.0 | 672.3 | 2.73× faster |
| Array method: sum | 1,024 elements | 573.0 | 209.7 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,835.6 | 670.4 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,091.7 | 4,398.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| integer minimum | 3 elements, int64 | 256.9 | 93.4 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,083.0 | 4,750.0 | 2.75× faster |
| integer greater equal | 3 elements, int64 | 263.2 | 95.5 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,166.0 | 4,770.5 | 2.76× faster |
| operator.right shift | 3 elements | 279.1 | 101.1 | 2.76× faster |
| integer operator.multiply | 3 elements, int64 | 288.8 | 104.4 | 2.77× faster |
| less | 3 elements | 268.8 | 97.1 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 812.5 | 2.77× faster |
| integer power | 1,024 elements, int64 | 1,815.3 | 654.9 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| integer pow | 1,024 elements, int64 | 1,815.9 | 654.6 | 2.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,844.6 | 664.0 | 2.78× faster |
| integer greater | 3 elements, int64 | 263.5 | 94.8 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,727.1 | 620.8 | 2.78× faster |
| sqrt | 3 elements | 229.7 | 82.4 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,208.5 | 792.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 791.0 | 2.79× faster |
| ix  | 1,024 elements | 1,293.0 | 462.9 | 2.79× faster |
| abs | 3 elements | 235.2 | 84.2 | 2.79× faster |
| absolute | 3 elements | 235.2 | 84.2 | 2.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 873.0 | 312.5 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 916.5 | 2.80× faster |
| vstack | 3 elements | 1,132.1 | 404.8 | 2.80× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.2 | 350.0 | 2.80× faster |
| equal | 3 elements | 266.7 | 95.3 | 2.80× faster |
| not equal | 3 elements | 266.5 | 95.2 | 2.80× faster |
| greater equal | 3 elements | 267.7 | 95.6 | 2.80× faster |
| integer less equal | 3 elements, int64 | 266.5 | 95.1 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 385.4 | 137.5 | 2.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,209.0 | 2.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 3,208.0 | 2.81× faster |
| around.decimals | 3 elements | 1,410.0 | 502.3 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 579.1 | 2.81× faster |
| column stack | 3 elements | 1,056.7 | 376.0 | 2.81× faster |
| round.decimals | 3 elements | 1,428.1 | 507.1 | 2.82× faster |
| operator.floordiv | 3 elements | 274.6 | 97.5 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,737.5 | 616.7 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| less equal | 3 elements | 268.3 | 95.2 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| integer operator.negative | 3 elements, int64 | 241.1 | 85.5 | 2.82× faster |
| diag | 32 elements | 911.7 | 323.1 | 2.82× faster |
| integer operator.remainder | 3 elements, int64 | 272.3 | 96.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 235.2 | 83.3 | 2.82× faster |
| arange | 3 elements | 259.5 | 91.9 | 2.82× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 362.5 | 2.83× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.7 | 646.7 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,118.7 | 2,868.8 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,416.0 | 500.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| greater | 3 elements | 268.3 | 94.7 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 3,042.0 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,081.3 | 733.4 | 2.84× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 233.4 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 238.8 | 84.1 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| Output reuse: divide | 8 × 3, float64 | 391.6 | 137.5 | 2.85× faster |
| in-place power | 1,024 elements | 770.5 | 270.5 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 246.8 | 86.6 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 833.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 833.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| negative | 3 elements | 237.1 | 83.1 | 2.85× faster |
| operator.left shift | 3 elements | 288.3 | 101.0 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,000.0 | 350.0 | 2.86× faster |
| bool | scalar 3 | 159.0 | 55.6 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.2 | 95.5 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,208.0 | 2.86× faster |
| take | 1,024 elements | 2,830.8 | 987.1 | 2.87× faster |
| bool | scalar 1,024 | 159.6 | 55.6 | 2.87× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,483.3 | 516.7 | 2.87× faster |
| Array method: astype | 1,024 elements | 650.9 | 226.3 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.0 | 94.9 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,414.6 | 491.6 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 273.1 | 94.9 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.8 | 137.5 | 2.88× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 166.5 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 273.4 | 94.9 | 2.88× faster |
| floor divide | 1,024 elements | 5,181.5 | 1,793.9 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 750.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 750.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.5 | 792.0 | 2.89× faster |
| Output reuse: add | 8 × 3, float64 | 397.9 | 137.5 | 2.89× faster |
| integer operator.invert | 3 elements, int64 | 244.5 | 84.4 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| operator.xor | 3 elements | 277.4 | 95.7 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 917.0 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 248.0 | 85.3 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 247.3 | 85.0 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.7 | 81.9 | 2.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.0 | 2,959.0 | 2.91× faster |
| stack | 1,024 elements | 1,596.5 | 547.6 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,187.5 | 750.0 | 2.92× faster |
| squeeze | 1 × 3 | 193.1 | 66.2 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| matmul | 1,024 elements | 661.0 | 226.3 | 2.92× faster |
| integer operator.absolute | 3 elements, int64 | 242.8 | 83.0 | 2.93× faster |
| integer operator.less | 3 elements, int64 | 278.8 | 95.3 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,167.0 | 4,500.0 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 270.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 270.5 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 279.5 | 95.1 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| ix  | 3 elements | 1,296.0 | 439.7 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,292.0 | 4,500.0 | 2.95× faster |
| random.uniform | 1,024 elements | 5,088.5 | 1,719.4 | 2.96× faster |
| integer operator.greater | 3 elements, int64 | 279.7 | 94.5 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.3 | 425.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,854.5 | 4,333.0 | 2.97× faster |
| integer operator.less equal | 3 elements, int64 | 281.7 | 94.9 | 2.97× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.3 | 1,162.5 | 2.97× faster |
| dot | 1,024 elements | 506.1 | 170.1 | 2.98× faster |
| fliplr | 3 elements | 229.6 | 77.1 | 2.98× faster |
| fliplr | 1,024 elements | 227.9 | 76.5 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,916.5 | 4,333.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,541.0 | 4,541.5 | 2.98× faster |
| Output reuse: multiply | 8 × 3, float64 | 398.0 | 133.4 | 2.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 316.7 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,495.8 | 500.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 133.4 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| array | 1,024 elements | 20,038.8 | 6,672.8 | 3.00× faster |
| Array method: max | 3 elements | 372.4 | 123.7 | 3.01× faster |
| ceil | 3 elements | 235.6 | 78.2 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,562.0 | 4,500.0 | 3.01× faster |
| diff | 1,024 elements | 1,310.2 | 434.2 | 3.02× faster |
| floor | 3 elements | 236.3 | 78.3 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,167.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 747.9 | 245.9 | 3.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.5 | 958.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,747.9 | 1,558.3 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| determinant | 32 × 32 | 4,858.7 | 1,593.5 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 792.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 791.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.5 | 1,500.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 750.0 | 3.06× faster |
| linalg.det | 32 × 32 | 4,871.0 | 1,593.2 | 3.06× faster |
| variable-count repeat | 8 elements, float64, reversed | 895.5 | 292.0 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| Arguments: take clip | 8 × 3, float64 | 729.2 | 237.5 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,979.5 | 3,250.0 | 3.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.7 | 591.7 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 781.3 | 254.1 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,656.3 | 537.5 | 3.08× faster |
| Array method: min | 3 elements | 373.5 | 121.2 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,167.0 | 4,271.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,645.8 | 533.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| inner | 1,024 elements | 597.5 | 193.5 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,187.5 | 4,270.5 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 229.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,229.5 | 3.10× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 362.5 | 3.10× faster |
| broadcast arrays | 3 elements | 765.6 | 246.5 | 3.11× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,770.5 | 3.11× faster |
| diag | 3 elements | 661.3 | 212.5 | 3.11× faster |
| random.rand | 3 elements | 346.0 | 111.0 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,604.5 | 834.0 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 943.7 | 302.1 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 500.0 | 3.12× faster |
| sort | 3 elements, non-monotonic | 508.5 | 162.7 | 3.13× faster |
| broadcast arrays | 1,024 elements | 765.8 | 245.0 | 3.13× faster |
| Array method: prod | 3 elements | 426.9 | 136.5 | 3.13× faster |
| flatnonzero | 3 elements | 573.3 | 183.3 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 310.0 | 99.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| frombuffer.offset | 3 elements | 308.5 | 98.5 | 3.13× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.1 | 312.5 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,959.0 | 625.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| distance | 1,024 elements | 1,293.6 | 411.9 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 583.0 | 3.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 854.5 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,168.8 | 687.5 | 3.15× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 129.2 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| hypot | 1,024 elements | 2,276.3 | 718.6 | 3.17× faster |
| array equiv | 3 elements | 912.7 | 288.1 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.0 | 1,208.0 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 704.1 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,295.9 | 1,975.0 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,166.0 | 2,875.0 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,581.3 | 2,377.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,520.5 | 1,417.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| not equal | 1,024 elements | 671.5 | 209.6 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 1,083.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 875.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.2 | 677.1 | 3.22× faster |
| hstack | 1,024 elements | 1,162.0 | 360.7 | 3.22× faster |
| less | 1,024 elements | 672.4 | 208.7 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,125.0 | 3.22× faster |
| greater equal | 1,024 elements | 670.3 | 207.8 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| equal | 1,024 elements | 670.7 | 207.9 | 3.23× faster |
| greater | 1,024 elements | 670.4 | 207.8 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| squared length | 1,024 elements | 518.2 | 160.4 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,308.3 | 1,023.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| less equal | 1,024 elements | 672.4 | 207.7 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| eye | 32 × 32 | 977.1 | 301.5 | 3.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 308.3 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,250.0 | 4,084.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 300.0 | 3.25× faster |
| Output reuse: maximum | 8 × 3, float64 | 433.3 | 133.3 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,670.9 | 820.8 | 3.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.9 | 229.2 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,208.5 | 4,042.0 | 3.27× faster |
| positive | 1,024 elements | 634.6 | 193.9 | 3.27× faster |
| 3D vector negation | pre-existing rows | 249.0 | 75.9 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,189.6 | 362.5 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 959.0 | 292.0 | 3.28× faster |
| moveaxis | 1 × 3 | 1,552.5 | 472.1 | 3.29× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,281.2 | 389.6 | 3.29× faster |
| moveaxis | 16 × 64 | 1,554.4 | 472.5 | 3.29× faster |
| 2D vector negation | pre-existing rows | 248.5 | 75.4 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,062.5 | 1,533.4 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,167.0 | 958.5 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,085.8 | 4,262.7 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 542.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,083.0 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.0 | 541.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.5 | 541.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 1,042.0 | 3.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,958.0 | 3,000.0 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,145.5 | 645.5 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 625.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,474.5 | 1,341.2 | 3.34× faster |
| full | 1,024 elements | 624.4 | 186.9 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 958.5 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 3,875.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.0 | 583.5 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 583.0 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,875.0 | 3,833.0 | 3.36× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,554.2 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 583.0 | 3.36× faster |
| intp | scalar 3 | 185.6 | 55.0 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.0 | 333.3 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 542.0 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,158.3 | 341.7 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 541.0 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,737.5 | 1,391.7 | 3.40× faster |
| rollaxis | 16 × 64 | 388.1 | 114.0 | 3.40× faster |
| rollaxis | 1 × 3 | 387.5 | 113.7 | 3.41× faster |
| intp | scalar 1,024 | 186.2 | 54.6 | 3.41× faster |
| int64 | scalar 3 | 185.8 | 54.4 | 3.42× faster |
| int64 | scalar 1,024 | 185.2 | 54.2 | 3.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,084.0 | 3.42× faster |
| all | 1,024 elements | 1,485.0 | 433.8 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| array equiv | 1,024 elements | 1,365.0 | 397.9 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,231.2 | 650.0 | 3.43× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,583.4 | 2,500.0 | 3.43× faster |
| vecdot | 1,024 elements | 615.0 | 178.3 | 3.45× faster |
| eye | 2 × 2 | 672.5 | 194.8 | 3.45× faster |
| trace | 32 × 32 | 677.3 | 196.0 | 3.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,000.0 | 3.46× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,075.0 | 2,045.8 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.0 | 1,792.0 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,250.0 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,714.6 | 494.6 | 3.47× faster |
| Output reuse: stack | 8 × 3, float64 | 1,483.3 | 427.0 | 3.47× faster |
| array equal | 3 elements | 764.2 | 219.2 | 3.49× faster |
| logical or | 1,024 elements | 1,064.5 | 304.9 | 3.49× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 833.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,146.0 | 1,750.0 | 3.51× faster |
| operator.matmul | 1,024 elements | 666.2 | 189.2 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.0 | 1,750.0 | 3.52× faster |
| take | 3 elements | 574.2 | 162.9 | 3.52× faster |
| Array method: any | 3 elements | 705.0 | 199.4 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,917.0 | 541.5 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 541.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,916.5 | 541.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,239.4 | 1,758.5 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 833.0 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 428.6 | 120.6 | 3.55× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,029.2 | 1,973.0 | 3.56× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,025.0 | 1,970.9 | 3.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| diff | 3 elements | 1,124.8 | 313.5 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 209.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.0 | 917.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,416.5 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,687.5 | 1,583.0 | 3.59× faster |
| full like | 1,024 elements | 730.2 | 202.9 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,729.2 | 1,312.5 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 416.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 993.7 | 275.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 618.7 | 170.9 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.2 | 262.5 | 3.64× faster |
| Output reuse: amax | 512 × 3, float64 | 6,666.7 | 1,833.4 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,937.5 | 6,581.3 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,395.5 | 1,208.0 | 3.64× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 818.7 | 225.0 | 3.64× faster |
| Output reuse: hypot | 8 × 3, float64 | 439.6 | 120.8 | 3.64× faster |
| where | 1,024 elements | 1,047.9 | 287.9 | 3.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 812.5 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,820.8 | 500.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,977.0 | 6,579.2 | 3.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,666.0 | 2,375.0 | 3.65× faster |
| divmod | 3 elements | 613.8 | 168.2 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 959.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 542.0 | 3.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 958.0 | 3.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 854.5 | 3.66× faster |
| trace | 1 × 3 | 670.6 | 183.3 | 3.66× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 170.8 | 3.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 750.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.5 | 2,375.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,543.8 | 420.8 | 3.67× faster |
| array equal | 1,024 elements | 1,212.9 | 330.4 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 258.3 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 889.6 | 241.7 | 3.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,481.2 | 1,487.5 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.0 | 1,541.0 | 3.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.5 | 1,229.5 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,166.5 | 1,667.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,167.0 | 1,666.5 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,708.0 | 1,541.0 | 3.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 854.5 | 3.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 145.5 | 3.72× faster |
| Output reuse: less | 8 × 3, float64 | 418.8 | 112.5 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 145.5 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,500.1 | 6,564.6 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 216.7 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,558.4 | 6,545.9 | 3.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.8 | 452.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,437.5 | 916.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,791.5 | 1,542.0 | 3.76× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 416.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 916.5 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,459.0 | 1,709.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.5 | 1,416.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,541.5 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,708.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,416.5 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,375.0 | 1,416.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 417.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 916.0 | 3.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,477.1 | 1,441.6 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 108.3 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,437.5 | 3,000.0 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 414.6 | 108.4 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.9 | 135.9 | 3.83× faster |
| isneginf | 1,024 elements | 1,117.3 | 291.9 | 3.83× faster |
| identity | 32 × 32 | 1,214.2 | 317.1 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,268.8 | 6,585.4 | 3.84× faster |
| stack | 3 elements | 1,236.3 | 321.5 | 3.85× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 108.3 | 3.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.7 | 108.3 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,417.0 | 1,667.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,417.0 | 1,667.0 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,368.7 | 6,575.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 526.1 | 136.2 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,854.2 | 995.8 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,510.4 | 6,589.5 | 3.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.8 | 136.0 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,333.5 | 1,375.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.3 | 130.7 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.5 | 458.0 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,670.8 | 6,556.3 | 3.92× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 200.0 | 3.92× faster |
| expand dims | 1,024 elements | 911.9 | 232.7 | 3.92× faster |
| ones | 1,024 elements | 711.3 | 180.9 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,104.5 | 1,042.0 | 3.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 968.8 | 245.8 | 3.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| ravel multi index | 3 elements | 587.1 | 148.5 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.7 | 137.3 | 3.96× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,120.9 | 535.5 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.4 | 404.2 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.3 | 137.6 | 3.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,129.1 | 283.3 | 3.99× faster |
| expand dims | 3 elements | 925.2 | 231.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.5 | 542.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.0 | 708.5 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 875.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,167.0 | 1,541.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,187.5 | 1,541.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.1 | 136.9 | 4.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 200.0 | 4.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,041.0 | 4.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,520.5 | 625.0 | 4.03× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,512.5 | 4.04× faster |
| around | 1,024 elements | 798.3 | 197.5 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 457.3 | 112.7 | 4.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 834.0 | 4.07× faster |
| round | 1,024 elements | 793.5 | 194.8 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 542.0 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,664.5 | 408.3 | 4.08× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 158.3 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.0 | 1,500.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,500.0 | 4.08× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.8 | 200.0 | 4.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 527.6 | 128.5 | 4.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 532.7 | 129.7 | 4.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 404.2 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.9 | 126.5 | 4.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 875.0 | 4.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,395.5 | 4.12× faster |
| broadcast shapes | 3 elements | 766.9 | 186.0 | 4.12× faster |
| Output reuse: less equal | 512 × 3, float64 | 945.9 | 229.2 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 229.2 | 4.14× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 229.2 | 4.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,708.5 | 1,375.0 | 4.15× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.7 | 126.5 | 4.16× faster |
| broadcast shapes | 1,024 elements | 772.3 | 185.8 | 4.16× faster |
| integer divide | 3 elements, int64 | 533.6 | 128.2 | 4.16× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,500.0 | 2,041.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| fromiter | 1,024 elements | 11,805.8 | 2,833.5 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 834.0 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.4 | 123.3 | 4.17× faster |
| Output reuse: less | 512 × 3, float64 | 958.4 | 229.2 | 4.18× faster |
| argmax | 1,024 elements | 1,295.8 | 309.2 | 4.19× faster |
| integer true divide | 3 elements, int64 | 537.0 | 128.1 | 4.19× faster |
| cumsum | 1,024 elements | 4,387.9 | 1,045.6 | 4.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,129.2 | 268.7 | 4.20× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,243.7 | 770.9 | 4.21× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,847.1 | 4,694.2 | 4.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.7 | 500.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,187.5 | 1,458.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,347.1 | 317.1 | 4.25× faster |
| interp.unordered | 3 elements | 496.7 | 116.9 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,062.5 | 250.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,333.5 | 1,250.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,334.0 | 1,250.0 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 604.5 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| ptp | 1,024 elements | 1,485.6 | 346.9 | 4.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| Array method: sum | 3 elements | 380.2 | 88.7 | 4.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,225.0 | 752.1 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,077.1 | 483.4 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,102.1 | 954.2 | 4.30× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.6 | 128.0 | 4.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 591.6 | 137.5 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 545.0 | 126.6 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 208.0 | 4.31× faster |
| identity | 2 × 2 | 895.2 | 207.9 | 4.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 108.3 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.8 | 125.0 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.0 | 875.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.5 | 875.0 | 4.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,408.3 | 325.0 | 4.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.9 | 127.1 | 4.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 779.1 | 4.34× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.4 | 266.7 | 4.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 108.3 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,541.0 | 584.0 | 4.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,812.5 | 875.0 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,118.5 | 4,616.2 | 4.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.1 | 470.8 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.5 | 583.0 | 4.36× faster |
| array split | 1,024 elements | 3,502.9 | 802.5 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 1,083.0 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 209.0 | 4.39× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 854.5 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| interp | 3 elements | 496.9 | 113.1 | 4.39× faster |
| meshgrid | two 3-element vectors | 5,705.4 | 1,298.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,562.0 | 583.0 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.0 | 2,167.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 541.0 | 4.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,875.0 | 875.0 | 4.43× faster |
| bincount | 1,024 elements | 1,551.9 | 350.0 | 4.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,687.5 | 604.5 | 4.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 917.0 | 4.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 500.0 | 4.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 854.5 | 4.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 667.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 291.5 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| full | 3 elements | 470.0 | 104.2 | 4.51× faster |
| integer operator.true divide | 3 elements, int64 | 548.8 | 121.4 | 4.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.0 | 916.5 | 4.52× faster |
| split | 1,024 elements | 3,867.9 | 855.0 | 4.52× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.1 | 99.9 | 4.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,145.5 | 916.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 312.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| array split | 3 elements | 3,026.2 | 665.4 | 4.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,987.5 | 1,095.8 | 4.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 291.5 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.8 | 99.3 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.5 | 500.0 | 4.58× faster |
| 2D vector addition | existing row, tuple as left operand | 456.1 | 99.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| prod | 1,024 elements | 2,117.1 | 461.5 | 4.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,141.7 | 466.6 | 4.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,791.0 | 1,042.0 | 4.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 625.0 | 4.60× faster |
| broadcast to | 1,024 elements | 1,390.6 | 302.1 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| indices | 32 × 32 | 2,013.1 | 434.4 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,354.5 | 292.0 | 4.64× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 770.5 | 166.0 | 4.64× faster |
| broadcast to | 3 elements | 1,406.9 | 303.1 | 4.64× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.7 | 95.1 | 4.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,270.5 | 917.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| ones like | 1,024 elements | 853.5 | 182.5 | 4.68× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,502.0 | 320.8 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,145.5 | 458.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 542.0 | 4.69× faster |
| split | 3 elements | 3,363.3 | 717.1 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 479.5 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 287.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,479.0 | 312.5 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 625.0 | 4.73× faster |
| full like | 3 elements | 574.4 | 121.3 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| matmul | 3 elements | 516.1 | 108.8 | 4.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,862.5 | 1,445.8 | 4.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,167.0 | 666.0 | 4.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.1 | 441.7 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,584.0 | 542.0 | 4.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| zeros like: dtype=int | 512 elements | 818.8 | 170.9 | 4.79× faster |
| 3D vector subtraction | existing row, tuple as left operand | 477.0 | 99.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,241.7 | 466.7 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,209.0 | 667.0 | 4.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 562.5 | 4.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,831.2 | 587.5 | 4.82× faster |
| where | 3 elements | 519.1 | 107.5 | 4.83× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,579.2 | 533.4 | 4.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,864.6 | 6,783.4 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.9 | 96.2 | 4.85× faster |
| zeros like | 1,024 elements | 803.6 | 165.5 | 4.86× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,833.3 | 583.4 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D vector addition | existing row, tuple as right operand | 454.9 | 93.5 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| flatnonzero | 1,024 elements | 2,581.0 | 529.8 | 4.87× faster |
| 3D vector addition | existing row, tuple as left operand | 481.9 | 98.9 | 4.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,875.0 | 1,000.0 | 4.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 480.9 | 98.6 | 4.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,271.0 | 875.0 | 4.88× faster |
| nonzero | 1,024 elements | 2,335.4 | 477.1 | 4.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 158.3 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.4 | 90.7 | 4.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,114.6 | 6,752.0 | 4.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,833.0 | 2,208.0 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.9 | 91.6 | 4.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 916.0 | 4.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| zeros like: dtype=float | 512 elements | 820.8 | 166.7 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 312.5 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 395.5 | 4.95× faster |
| std | 1,024 elements | 5,284.6 | 1,065.2 | 4.96× faster |
| vecdot | 3 elements | 462.7 | 93.1 | 4.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.4 | 91.2 | 4.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 542.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 542.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 583.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| repeat | 3 elements | 562.7 | 112.3 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 480.6 | 95.0 | 5.06× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,917.0 | 1,958.0 | 5.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 468.6 | 92.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| remainder | 1,024 elements | 5,264.4 | 1,038.5 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,831.3 | 558.3 | 5.07× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.0 | 270.5 | 5.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,459.0 | 875.0 | 5.10× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,725.0 | 5,818.7 | 5.11× faster |
| mod | 1,024 elements | 5,306.1 | 1,038.6 | 5.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 476.2 | 93.2 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 708.0 | 5.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,266.7 | 441.7 | 5.13× faster |
| sum | 1,024 elements | 1,079.2 | 210.2 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,643.8 | 318.8 | 5.16× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,104.0 | 1,958.0 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 250.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 250.0 | 5.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.5 | 625.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 480.7 | 92.9 | 5.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 916.5 | 5.18× faster |
| amax | 1,024 elements | 918.1 | 177.1 | 5.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,541.5 | 875.0 | 5.19× faster |
| amin | 1,024 elements | 917.1 | 176.6 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 498.9 | 96.0 | 5.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 520.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,470.8 | 858.3 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,275.0 | 5,791.6 | 5.23× faster |
| degrees | 1,024 elements | 1,275.4 | 243.5 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| rad2deg | 1,024 elements | 1,274.3 | 243.1 | 5.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 345.8 | 5.25× faster |
| clip | 1,024 elements | 1,881.5 | 357.9 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.5 | 459.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 458.0 | 5.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,395.5 | 833.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,520.5 | 854.5 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 302.8 | 57.2 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 542.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 541.5 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 133.3 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 125.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| Output reuse: stack | 512 × 3, float64 | 6,025.0 | 1,129.1 | 5.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,791.0 | 5.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 271.0 | 5.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,827.1 | 525.0 | 5.38× faster |
| Array method: all | 3 elements | 647.0 | 120.0 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,416.0 | 1,000.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,354.5 | 250.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 584.0 | 5.42× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,516.7 | 279.2 | 5.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,396.0 | 625.0 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 747.9 | 137.5 | 5.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,875.0 | 1,812.5 | 5.45× faster |
| zeros like: dtype=float | 8 elements | 704.2 | 129.1 | 5.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 854.5 | 5.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,416.5 | 625.0 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 129.2 | 5.48× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,533.4 | 279.2 | 5.49× faster |
| random.randint | 1,024 elements | 8,422.7 | 1,533.3 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| Array method: any | 1,024 elements | 1,094.2 | 198.3 | 5.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,416.7 | 437.5 | 5.52× faster |
| interp.unordered | 1,024 elements | 52,004.4 | 9,391.0 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 458.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.5 | 416.0 | 5.56× faster |
| linspace: dtype=float64 | 512 samples | 3,043.8 | 545.8 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.5 | 708.0 | 5.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 417.0 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,334.0 | 417.0 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,563.1 | 636.3 | 5.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 625.0 | 5.60× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,729.2 | 308.3 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.5 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 417.0 | 5.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,166.5 | 729.5 | 5.71× faster |
| Output reuse: amin | 512 × 3, float64 | 6,668.8 | 1,166.7 | 5.72× faster |
| tile | 1,024 elements | 1,865.0 | 325.4 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| inner | 3 elements | 458.5 | 79.8 | 5.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,416.7 | 766.7 | 5.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 542.0 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.5 | 5.77× faster |
| deg2rad | 1,024 elements | 1,274.1 | 220.7 | 5.77× faster |
| searchsorted | 3 elements | 557.1 | 96.3 | 5.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| fabs | 1,024 elements | 1,261.5 | 217.5 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 229.5 | 5.81× faster |
| radians | 1,024 elements | 1,274.0 | 218.5 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| argmax | 3 elements | 608.1 | 104.0 | 5.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,145.8 | 537.5 | 5.85× faster |
| argwhere | 1,024 elements | 3,746.7 | 638.3 | 5.87× faster |
| Array method: mean | 3 elements | 1,158.3 | 197.3 | 5.87× faster |
| argmin | 3 elements | 614.6 | 104.0 | 5.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 500.0 | 5.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 500.0 | 5.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,183.4 | 200.0 | 5.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.5 | 666.0 | 5.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,479.5 | 417.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,189.6 | 366.6 | 5.97× faster |
| unique: return index | 512 elements | 13,547.9 | 2,266.6 | 5.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,229.2 | 204.2 | 6.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,185.4 | 362.5 | 6.03× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,564.6 | 425.0 | 6.03× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,804.1 | 1,283.3 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,416.7 | 395.8 | 6.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,120.8 | 183.3 | 6.11× faster |
| operator.matmul | 3 elements | 506.5 | 82.5 | 6.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 947.9 | 154.2 | 6.15× faster |
| hstack | 3 elements | 830.0 | 134.9 | 6.15× faster |
| around | 3 elements | 609.0 | 98.7 | 6.17× faster |
| Output reuse: take | 8 × 3, float64 | 1,004.2 | 162.5 | 6.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,135.4 | 183.4 | 6.19× faster |
| Output reuse: radians | 512 × 3, float64 | 1,733.3 | 279.1 | 6.21× faster |
| linspace: dtype=int64 | 512 samples | 3,816.7 | 604.2 | 6.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 416.5 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 417.0 | 6.40× faster |
| mean | 1,024 elements | 1,531.9 | 239.2 | 6.40× faster |
| argsort | 3 elements, non-monotonic | 731.5 | 113.8 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,687.5 | 262.5 | 6.43× faster |
| Output reuse: logical xor | 8 × 3, float64 | 937.5 | 145.8 | 6.43× faster |
| in-place left shift | 3 elements | 541.0 | 84.0 | 6.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,375.5 | 833.0 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 458.0 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| Output reuse: amax | 8 × 3, float64 | 1,220.8 | 187.5 | 6.51× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 229.5 | 6.54× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.3 | 854.2 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,681.3 | 1,316.7 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| diagflat | 32 elements | 2,492.5 | 376.5 | 6.62× faster |
| dot | 3 elements | 363.5 | 54.9 | 6.62× faster |
| 3D vector dot product | pre-existing rows | 364.0 | 54.9 | 6.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,771.0 | 416.0 | 6.66× faster |
| unique: return index | 8 elements | 2,620.8 | 391.7 | 6.69× faster |
| 2D vector dot product | pre-existing rows | 363.4 | 54.2 | 6.70× faster |
| ones | 3 elements | 540.7 | 80.6 | 6.71× faster |
| Output reuse: all | 512 × 3, float64 | 4,425.0 | 658.4 | 6.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| Output reuse: all | 8 × 3, float64 | 1,162.5 | 170.8 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,220.8 | 179.1 | 6.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.5 | 250.0 | 6.83× faster |
| ones like | 3 elements | 689.2 | 100.8 | 6.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 941.7 | 137.5 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 291.0 | 6.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| Output reuse: any | 8 × 3, float64 | 1,181.3 | 170.8 | 6.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.5 | 500.0 | 6.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 625.0 | 6.93× faster |
| round | 3 elements | 598.6 | 85.9 | 6.97× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 417.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,084.0 | 437.5 | 7.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,727.1 | 1,804.2 | 7.05× faster |
| isclose | 1,024 elements | 9,446.7 | 1,336.2 | 7.07× faster |
| 3D vector squared length | pre-existing rows | 381.2 | 53.9 | 7.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 500.0 | 7.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 500.0 | 7.08× faster |
| squared length | 3 elements | 381.2 | 53.8 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 947.9 | 133.4 | 7.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| Arguments: unique options | 512 elements | 20,533.4 | 2,885.5 | 7.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,431.2 | 1,745.9 | 7.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,646.0 | 792.0 | 7.13× faster |
| linspace: dtype=bool | 512 samples | 3,416.6 | 479.2 | 7.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 333.0 | 7.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 437.5 | 7.14× faster |
| 2D vector squared length | pre-existing rows | 380.5 | 53.2 | 7.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.9 | 1,741.7 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.0 | 458.0 | 7.19× faster |
| argmin | 1,024 elements | 1,295.4 | 180.2 | 7.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 375.0 | 7.22× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,472.9 | 341.6 | 7.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,959.0 | 270.5 | 7.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,041.5 | 833.0 | 7.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.0 | 792.0 | 7.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,042.0 | 417.0 | 7.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 241.7 | 7.31× faster |
| outer | 3 elements | 1,068.3 | 144.4 | 7.40× faster |
| linspace: dtype=float64 | 8 samples | 2,622.9 | 354.2 | 7.41× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,472.9 | 333.3 | 7.42× faster |
| linspace: dtype=int64 | 8 samples | 3,012.5 | 404.2 | 7.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,829.2 | 379.1 | 7.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,020.5 | 270.5 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.0 | 1,584.0 | 7.47× faster |
| allclose | 1,024 elements | 10,650.0 | 1,424.4 | 7.48× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,495.8 | 200.0 | 7.48× faster |
| isposinf | 1,024 elements | 1,440.6 | 192.1 | 7.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.9 | 125.0 | 7.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,514.6 | 200.0 | 7.57× faster |
| ptp | 3 elements | 1,289.2 | 168.8 | 7.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| nansum | 1,024 elements, finite/NaN | 4,067.3 | 523.5 | 7.77× faster |
| cumsum | 3 elements | 838.5 | 107.9 | 7.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,164.5 | 149.1 | 7.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,039.6 | 2,691.6 | 7.82× faster |
| Arguments: interp period | 8 elements | 5,622.9 | 708.3 | 7.94× faster |
| Output reuse: isneginf | 8 × 3, float64 | 795.9 | 100.0 | 7.96× faster |
| random.uniform | 3 elements | 1,053.1 | 132.3 | 7.96× faster |
| isneginf | 3 elements | 781.5 | 97.7 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,108.4 | 512.5 | 8.02× faster |
| outer | 1,024 elements | 8,444.2 | 1,052.7 | 8.02× faster |
| 3D vector squared distance | pre-existing rows | 625.5 | 77.6 | 8.06× faster |
| prod | 3 elements | 825.2 | 102.3 | 8.07× faster |
| squared distance | 3 elements | 627.2 | 77.7 | 8.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 979.1 | 120.9 | 8.10× faster |
| zeros like | 3 elements | 632.7 | 77.9 | 8.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,093.7 | 133.4 | 8.20× faster |
| linspace: dtype=bool | 8 samples | 2,785.4 | 337.5 | 8.25× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,204.2 | 145.9 | 8.25× faster |
| linspace: retstep=True | 512 samples | 2,858.3 | 345.8 | 8.27× faster |
| linspace: endpoint=False | 512 samples | 2,652.0 | 320.8 | 8.27× faster |
| 2D vector squared distance | pre-existing rows | 623.4 | 74.9 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| cross | 1,024 × 3 | 14,921.0 | 1,789.8 | 8.34× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,641.6 | 195.8 | 8.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,145.5 | 375.0 | 8.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 208.0 | 8.41× faster |
| diagflat | 3 elements | 2,230.2 | 264.8 | 8.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,770.5 | 1,395.5 | 8.43× faster |
| indices | 2 × 2 | 1,462.5 | 173.3 | 8.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,091.7 | 129.2 | 8.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,650.0 | 193.8 | 8.51× faster |
| cumprod | 3 elements | 806.4 | 94.5 | 8.53× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,450.0 | 637.5 | 8.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,120.8 | 362.5 | 8.61× faster |
| any | 3 elements | 1,065.8 | 122.9 | 8.67× faster |
| linspace: retstep=True | 8 samples | 2,425.0 | 279.2 | 8.69× faster |
| linspace: endpoint=False | 8 samples | 2,225.0 | 254.2 | 8.75× faster |
| Output reuse: take | 512 × 3, float64 | 3,827.1 | 433.4 | 8.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 187.5 | 9.00× faster |
| 3D vector distance | pre-existing rows | 944.4 | 104.5 | 9.04× faster |
| interp.periodic | 3 elements | 5,137.7 | 565.0 | 9.09× faster |
| distance | 3 elements | 946.0 | 103.9 | 9.10× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,177.1 | 129.1 | 9.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,312.5 | 250.0 | 9.25× faster |
| 2D vector distance | pre-existing rows | 942.4 | 101.0 | 9.33× faster |
| amax | 3 elements | 820.2 | 87.7 | 9.35× faster |
| linspace | 1,024 elements | 2,958.1 | 313.2 | 9.44× faster |
| sum | 3 elements | 854.5 | 89.3 | 9.57× faster |
| amin | 3 elements | 821.2 | 85.8 | 9.57× faster |
| clip | 3 elements | 1,152.9 | 119.9 | 9.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,185.4 | 225.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,083.5 | 625.0 | 9.73× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.8 | 222.9 | 9.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,167.0 | 625.0 | 9.87× faster |
| roll | 1,024 elements | 3,417.1 | 340.8 | 10.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 292.0 | 10.13× faster |
| Output reuse: mean | 8 × 3, float64 | 2,070.8 | 204.1 | 10.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,145.5 | 604.5 | 10.17× faster |
| isposinf | 3 elements | 1,001.2 | 98.1 | 10.21× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,025.0 | 100.0 | 10.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,652.1 | 158.3 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 584.0 | 10.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 292.0 | 10.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,837.6 | 170.9 | 10.75× faster |
| linalg.norm | 3 elements | 672.1 | 62.3 | 10.79× faster |
| 3D vector length (norm) | pre-existing rows | 676.7 | 62.6 | 10.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,368.7 | 679.2 | 10.85× faster |
| 2D vector length (norm) | pre-existing rows | 676.2 | 61.8 | 10.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,416.5 | 584.0 | 10.99× faster |
| mean | 3 elements | 1,329.2 | 120.4 | 11.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,459.0 | 583.5 | 11.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 583.0 | 11.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 208.0 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| nansum | 3 elements, finite/NaN | 2,074.4 | 180.8 | 11.47× faster |
| random.randint | 3 elements | 2,150.4 | 186.5 | 11.53× faster |
| interp | 1,024 elements | 4,847.1 | 416.5 | 11.64× faster |
| any | 1,024 elements | 1,457.3 | 123.3 | 11.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,868.8 | 1,229.2 | 12.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.8 | 12.31× faster |
| all | 3 elements | 1,055.3 | 84.6 | 12.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,812.0 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.5 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.0 | 459.0 | 12.75× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,566.7 | 198.0 | 12.96× faster |
| unique: return counts | 8 elements | 4,500.0 | 345.8 | 13.01× faster |
| determinant | 3 × 3 | 1,446.8 | 110.8 | 13.06× faster |
| linalg.det | 3 × 3 | 1,452.7 | 111.1 | 13.08× faster |
| roll | 3 elements | 3,224.2 | 244.8 | 13.17× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,733.3 | 2,329.2 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,166.0 | 458.5 | 13.45× faster |
| argwhere | 3 elements | 1,268.6 | 93.4 | 13.58× faster |
| Output reuse: var | 8 × 3, float64 | 5,214.6 | 383.4 | 13.60× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,735.4 | 566.7 | 13.65× faster |
| tile | 3 elements | 1,610.4 | 117.5 | 13.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 417.0 | 13.79× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,254.2 | 2,254.2 | 13.86× faster |
| normalize | 3 elements | 1,067.6 | 76.9 | 13.88× faster |
| linspace | 3 elements | 2,276.3 | 162.7 | 13.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 437.5 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,146.0 | 437.5 | 14.05× faster |
| Output reuse: std | 8 × 3, float64 | 5,504.2 | 391.7 | 14.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,270.5 | 375.0 | 14.05× faster |
| Arguments: unique equal nan | 8 elements | 4,387.5 | 308.4 | 14.23× faster |
| 3D vector normalization | pre-existing rows | 1,107.0 | 76.8 | 14.41× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,175.0 | 358.4 | 14.44× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,822.9 | 2,320.9 | 14.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,883.3 | 129.2 | 14.58× faster |
| 2D vector normalization | pre-existing rows | 1,106.3 | 75.2 | 14.71× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,625.0 | 1,870.8 | 14.77× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,058.3 | 2,295.9 | 14.83× faster |
| Arguments: unique options | 8 elements | 7,650.0 | 508.4 | 15.05× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,302.1 | 1,866.7 | 15.16× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,300.0 | 1,841.7 | 15.37× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,550.0 | 816.6 | 15.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,477.1 | 1,841.7 | 15.46× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,933.3 | 448.0 | 15.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,206.3 | 333.3 | 15.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,289.5 | 145.9 | 15.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 334.0 | 16.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,154.1 | 1,620.8 | 16.14× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,210.0 | 1,681.0 | 16.19× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,233.4 | 1,618.7 | 16.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,083.0 | 312.5 | 16.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,417.0 | 333.0 | 16.27× faster |
| nanmax | 3 elements, finite/NaN | 1,514.0 | 91.7 | 16.51× faster |
| nanmin | 3 elements, finite/NaN | 1,513.8 | 91.0 | 16.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,542.0 | 333.0 | 16.64× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,562.0 | 333.0 | 16.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,170.8 | 308.4 | 16.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,487.5 | 1,575.0 | 16.82× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,645.8 | 1,575.0 | 16.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,543.8 | 325.0 | 17.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 333.0 | 17.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,729.5 | 334.0 | 17.15× faster |
| random.seed | seed value | 1,513.1 | 87.9 | 17.21× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,062.5 | 292.0 | 17.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,462.5 | 308.3 | 17.72× faster |
| Arguments: std correction | 8 × 3, float64 | 5,504.1 | 308.3 | 17.85× faster |
| Array protocol: contains | 3 int64 elements | 970.6 | 50.4 | 19.26× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,650.0 | 697.9 | 19.56× faster |
| unique | 3 elements | 3,750.0 | 183.9 | 20.39× faster |
| unique | 1,024 elements | 13,532.9 | 521.1 | 25.97× faster |
| std | 3 elements | 4,534.6 | 171.5 | 26.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,110.5 | 597.9 | 26.95× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,209.6 | 1,294.6 | 28.74× faster |
| unique: axis=0, return index | 8 × 2 | 13,133.3 | 439.6 | 29.88× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,225.0 | 597.9 | 30.48× faster |
| unique: axis=0, return counts | 512 × 2 | 126,500.0 | 3,912.5 | 32.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,256.3 | 5,302.0 | 32.49× faster |
| unique: axis=0, return counts | 8 × 2 | 14,866.7 | 441.7 | 33.66× faster |
| isclose | 3 elements | 7,264.8 | 210.8 | 34.46× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,937.5 | 3,970.9 | 35.74× faster |
| unique: axis=0, return index | 512 × 2 | 134,483.4 | 3,383.4 | 39.75× faster |
| allclose | 3 elements | 8,154.0 | 120.6 | 67.61× faster |
| cross | 3 elements | 9,518.1 | 80.8 | 117.80× faster |
| 3D vector cross product | pre-existing rows | 9,542.9 | 81.0 | 117.81× faster |
| Array protocol: repr | 3 int64 elements | 9,984.0 | 81.8 | 122.05× faster |
| coplanar | 4 points | 11,484.2 | 48.3 | 237.77× faster |
| coplanar | 1,024 points | 696,059.8 | 1,062.5 | 655.12× faster |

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
