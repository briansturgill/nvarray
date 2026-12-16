# nvarray full benchmark (arm64, darwin)

**2026-12-16 04:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,764.0 | 2,836.7 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.7 | 60.2 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 4,025.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.2 | 59.8 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.0 | 59.2 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.2 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,925.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 212.9 | 208.8 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,098.0 | 11,837.5 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 205.1 | 200.1 | 1.02× faster |
| Array method: reshape | 1,024 elements | 144.7 | 136.2 | 1.06× faster |
| Array method: tolist | 3 elements | 110.6 | 101.4 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,708.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,019.6 | 10,874.6 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,833.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,612.3 | 46,782.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,886.3 | 58,009.6 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,488.8 | 51,189.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,249.6 | 1,075.7 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,865.8 | 38,494.4 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,458.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,625.0 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 1,024 elements | 150.6 | 126.9 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 18,604.5 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,270.5 | 18,750.0 | 1.19× faster |
| Array method: transpose | 3 elements | 151.0 | 126.9 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,275.0 | 5,141.6 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.8 | 8,727.1 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 375.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,280.2 | 5,860.2 | 1.24× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 500.0 | 1.25× faster |
| Array method: reshape | 3 elements | 144.2 | 115.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,741.7 | 5,364.6 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.8 | 77.0 | 1.27× faster |
| Array method: ravel | 3 elements | 97.8 | 76.8 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 172.5 | 133.7 | 1.29× faster |
| in-place bitwise or | 1,024 elements | 645.5 | 500.0 | 1.29× faster |
| in-place bitwise xor | 1,024 elements | 645.5 | 500.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 103.3 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 7,375.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 575.0 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,264.6 | 11,300.0 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,304.2 | 11,289.6 | 1.36× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.7 | 2,777.1 | 1.36× faster |
| zeros | 1,024 elements | 243.4 | 178.3 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.6 | 1,079.1 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,667.0 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,579.2 | 11,364.6 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,812.5 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 6,959.0 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 6,791.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 7,417.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,250.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 417.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 416.0 | 1.40× faster |
| float64 | scalar 3 | 85.6 | 60.8 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,666.7 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 500.0 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 504.9 | 355.8 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 505.6 | 355.0 | 1.42× faster |
| float64 | scalar 1,024 | 85.8 | 60.2 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,051.0 | 1,435.6 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.5 | 6,208.0 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,208.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 792.0 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 816.6 | 564.5 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 216.7 | 1.46× faster |
| true divide | 1,024 elements | 487.7 | 333.7 | 1.46× faster |
| divide | 1,024 elements | 487.8 | 333.6 | 1.46× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 6,125.0 | 1.46× faster |
| nvarray | 1,024 elements | 240.9 | 164.4 | 1.47× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,212.5 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 816.7 | 554.2 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,334.0 | 1.48× faster |
| log | 1,024 elements | 3,199.2 | 2,151.9 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,606.3 | 1,079.7 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 139.6 | 93.8 | 1.49× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 179.2 | 1.49× faster |
| atleast 1d | 1,024 elements | 160.6 | 107.5 | 1.49× faster |
| atleast 1d | 3 elements | 162.7 | 108.7 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,610.8 | 1,075.3 | 1.50× faster |
| frombuffer.writable | 3 elements | 139.8 | 93.3 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,167.0 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.8 | 2,479.2 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,270.5 | 8,167.0 | 1.50× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.8 | 212.5 | 1.51× faster |
| flip | 1,024 elements | 270.2 | 178.8 | 1.51× faster |
| logical xor | 1,024 elements | 976.1 | 644.9 | 1.51× faster |
| sqrt | 1,024 elements | 596.2 | 392.6 | 1.52× faster |
| cos | 1,024 elements | 2,848.7 | 1,872.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 8,375.0 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 1,145.5 | 1.53× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 891.7 | 1.53× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.2 | 3,110.5 | 1.53× faster |
| flip | 3 elements | 271.3 | 177.5 | 1.53× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| sin | 1,024 elements | 2,771.5 | 1,799.0 | 1.54× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 417.0 | 1.55× faster |
| Output reuse: arctan | 8 × 3, float64 | 335.5 | 216.7 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| repeat | 1,024 elements | 1,248.3 | 805.4 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 7,792.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| maximum | 1,024 elements | 498.1 | 320.2 | 1.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 7,604.5 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 895.8 | 575.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 331.2 | 212.5 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.3 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.5 | 667.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,333.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 220.9 | 1.57× faster |
| iterable | 3 elements | 92.7 | 59.2 | 1.57× faster |
| log2 | 1,024 elements | 3,315.0 | 2,116.5 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 339.6 | 216.6 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 6,208.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,979.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,104.5 | 1,333.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 6,187.5 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 279.1 | 1.58× faster |
| iterable | 1,024 elements | 93.1 | 58.8 | 1.58× faster |
| minimum | 1,024 elements | 498.8 | 314.5 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 1,901.0 | 1,197.3 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,959.0 | 1.60× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.5 | 645.9 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 314.5 | 195.9 | 1.61× faster |
| var | 1,024 elements | 5,082.5 | 3,157.9 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,218.7 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,185.4 | 733.3 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| sqrt out | 512 elements | 420.9 | 258.4 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 8,292.0 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 6,333.5 | 1.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,081.2 | 1,272.9 | 1.64× faster |
| isinf | 1,024 elements | 382.3 | 233.7 | 1.64× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,762.5 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,125.0 | 1.64× faster |
| isnan | 1,024 elements | 384.2 | 233.7 | 1.64× faster |
| log10 | 1,024 elements | 3,587.3 | 2,181.7 | 1.64× faster |
| empty | 1,024 elements | 146.8 | 89.1 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 266.6 | 1.66× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,708.3 | 2,841.7 | 1.66× faster |
| power | 3 elements | 276.2 | 166.0 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.7 | 206.3 | 1.67× faster |
| pow | 3 elements | 276.4 | 165.9 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Array method: copy | 1,024 elements | 337.5 | 202.0 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 387.5 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 427.1 | 254.2 | 1.68× faster |
| nvarray | 3 elements | 126.7 | 75.3 | 1.68× faster |
| sinh | 1,024 elements | 3,512.7 | 2,085.2 | 1.68× faster |
| expm1 | 1,024 elements | 3,266.9 | 1,933.5 | 1.69× faster |
| var | 3 elements | 4,326.2 | 2,559.8 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 641.7 | 379.2 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 2,708.0 | 1.69× faster |
| array | 3 elements | 225.0 | 132.6 | 1.70× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 709.0 | 416.0 | 1.70× faster |
| Array method: flatten | 1,024 elements | 348.0 | 204.0 | 1.71× faster |
| empty | 3 elements | 119.9 | 70.2 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 258.4 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.4 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 375.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.0 | 2,645.5 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 443.8 | 258.4 | 1.72× faster |
| ndim | 3 elements | 121.0 | 70.2 | 1.72× faster |
| zeros | 3 elements | 127.4 | 73.6 | 1.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,750.0 | 6,208.0 | 1.73× faster |
| frombuffer | 3 elements | 159.0 | 91.3 | 1.74× faster |
| arccos | 1,024 elements | 4,172.8 | 2,385.5 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 277.0 | 158.3 | 1.75× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 250.0 | 1.75× faster |
| frombuffer | 1,024 elements | 159.2 | 90.8 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.9 | 3,545.8 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,042.9 | 1,726.6 | 1.76× faster |
| trunc | 3 elements | 240.6 | 135.8 | 1.77× faster |
| sin out | 512 elements | 1,772.9 | 1,000.0 | 1.77× faster |
| logical not | 1,024 elements | 638.5 | 359.6 | 1.78× faster |
| round.decimals | 1,024 elements | 1,951.9 | 1,099.0 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 375.0 | 1.78× faster |
| around.decimals | 1,024 elements | 1,952.1 | 1,097.5 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,031.3 | 5,620.9 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,489.6 | 3,064.6 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 241.7 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,645.5 | 2,583.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,187.5 | 6,208.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 2,542.0 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 3,241.7 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 320.9 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 677.1 | 375.0 | 1.81× faster |
| isfinite | 1,024 elements | 370.4 | 203.7 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 458.0 | 1.82× faster |
| arctan | 1,024 elements | 3,997.3 | 2,196.3 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.2 | 400.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 958.0 | 1.83× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.7 | 1.83× faster |
| Array method: copy | 3 elements | 170.2 | 93.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| Array method: flatten | 3 elements | 174.8 | 95.2 | 1.84× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 204.2 | 1.84× faster |
| concatenate | 1,024 elements | 685.8 | 372.7 | 1.84× faster |
| add | 1,024 elements | 460.1 | 249.7 | 1.84× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.6 | 1.85× faster |
| trunc | 1,024 elements | 430.2 | 231.7 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 145.8 | 1.86× faster |
| fmax | 1,024 elements | 498.7 | 268.5 | 1.86× faster |
| subtract | 1,024 elements | 458.6 | 246.2 | 1.86× faster |
| fmin | 1,024 elements | 498.3 | 267.5 | 1.86× faster |
| multiply | 1,024 elements | 456.9 | 245.1 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 451.9 | 242.3 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 439.6 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 439.6 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 322.9 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 818.7 | 437.5 | 1.87× faster |
| fmin.different | 1,024 elements | 472.7 | 251.3 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| operator.right shift | 1,024 elements | 502.7 | 265.4 | 1.89× faster |
| diagonal | 32 × 32 | 397.1 | 209.4 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,479.0 | 7,084.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 875.0 | 459.0 | 1.91× faster |
| right shift | 1,024 elements | 491.3 | 257.7 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,229.5 | 6,937.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.0 | 1,167.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.4 | 162.5 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 458.0 | 1.91× faster |
| tan | 1,024 elements | 3,560.0 | 1,862.3 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 318.7 | 166.6 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,481.2 | 1.91× faster |
| Arguments: empty like shape | 512 × 3, float64 | 295.9 | 154.2 | 1.92× faster |
| diagonal | 1 × 3 | 401.5 | 208.7 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 541.0 | 1.92× faster |
| sin out | 8 elements | 264.6 | 137.5 | 1.92× faster |
| remainder | 3 elements | 276.7 | 143.5 | 1.93× faster |
| bitwise or | 1,024 elements | 447.5 | 232.0 | 1.93× faster |
| empty like | 3 elements | 177.5 | 91.9 | 1.93× faster |
| bitwise xor | 1,024 elements | 447.9 | 231.7 | 1.93× faster |
| operator.left shift | 1,024 elements | 473.1 | 244.7 | 1.93× faster |
| square | 1,024 elements | 400.6 | 207.1 | 1.93× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 131.3 | 1.94× faster |
| mod | 3 elements | 278.3 | 143.6 | 1.94× faster |
| left shift | 1,024 elements | 460.8 | 237.5 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 291.7 | 1.94× faster |
| bitwise and | 1,024 elements | 449.8 | 231.4 | 1.94× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 729.5 | 375.0 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,556.3 | 800.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 839.5 | 431.1 | 1.95× faster |
| log1p | 1,024 elements | 4,599.2 | 2,361.5 | 1.95× faster |
| rint | 1,024 elements | 397.5 | 204.0 | 1.95× faster |
| fromiter | 3 elements | 355.8 | 181.9 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| atleast 2d | 1,024 elements | 304.6 | 155.2 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| atleast 2d | 3 elements | 305.2 | 155.4 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.4 | 235.9 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 239.6 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.7 | 237.5 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.1 | 129.2 | 1.97× faster |
| size | 3 elements | 146.0 | 74.0 | 1.97× faster |
| fmin | 3 elements | 261.9 | 132.7 | 1.97× faster |
| integer multiply | 1,024 elements, int64 | 722.4 | 365.9 | 1.97× faster |
| size | 1,024 elements | 146.7 | 74.2 | 1.98× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 223.0 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 1,125.0 | 1.98× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 237.5 | 1.98× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 1,500.0 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 166.6 | 1.99× faster |
| bincount | 3 elements | 237.5 | 119.4 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| copysign | 3 elements | 260.2 | 129.4 | 2.01× faster |
| fabs | 3 elements | 232.3 | 115.4 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 404.9 | 201.0 | 2.01× faster |
| abs | 1,024 elements | 409.1 | 202.7 | 2.02× faster |
| absolute | 1,024 elements | 410.1 | 203.1 | 2.02× faster |
| add | 3 elements | 262.1 | 129.7 | 2.02× faster |
| arcsinh | 3 elements | 253.3 | 125.2 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,458.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 1,458.5 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.6 | 266.6 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,441.6 | 2,185.4 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,245.2 | 1,104.3 | 2.03× faster |
| sqrt out | 8 elements | 241.7 | 118.8 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 462.0 | 227.0 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 461.9 | 226.6 | 2.04× faster |
| subtract | 3 elements | 259.5 | 127.3 | 2.04× faster |
| negative | 1,024 elements | 411.6 | 201.8 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 937.5 | 459.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 2,828.9 | 1,385.0 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.8 | 2.04× faster |
| integer divmod | 1,024 elements, int64 | 2,235.6 | 1,093.7 | 2.04× faster |
| fmax | 3 elements | 265.8 | 130.0 | 2.04× faster |
| integer operator.multiply | 1,024 elements, int64 | 737.6 | 359.7 | 2.05× faster |
| operator.xor | 1,024 elements | 465.4 | 226.9 | 2.05× faster |
| Output reuse: floor divide | 8 × 3, float64 | 522.9 | 254.2 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 279.2 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 428.5 | 207.8 | 2.06× faster |
| copy | 1,024 elements | 452.5 | 219.2 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 333.0 | 2.06× faster |
| integer less | 1,024 elements, int64 | 429.2 | 207.6 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 429.9 | 207.7 | 2.07× faster |
| divmod | 1,024 elements | 5,203.5 | 2,513.7 | 2.07× faster |
| degrees | 3 elements | 230.0 | 110.9 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,607.1 | 774.2 | 2.08× faster |
| multiply | 3 elements | 259.1 | 124.8 | 2.08× faster |
| pow | 1,024 elements | 7,682.9 | 3,699.9 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,639.8 | 789.0 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 408.1 | 196.3 | 2.08× faster |
| power | 1,024 elements | 7,683.0 | 3,692.9 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,459.0 | 2.08× faster |
| rad2deg | 3 elements | 230.1 | 110.3 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 432.9 | 207.5 | 2.09× faster |
| integer equal | 1,024 elements, int64 | 434.8 | 207.9 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 1,708.5 | 2.10× faster |
| arctan2 | 1,024 elements | 6,845.2 | 3,255.2 | 2.10× faster |
| deg2rad | 3 elements | 229.9 | 109.2 | 2.11× faster |
| reshape | 1,024 elements | 409.4 | 194.0 | 2.11× faster |
| arcsin | 3 elements | 241.9 | 114.6 | 2.11× faster |
| radians | 3 elements | 230.3 | 109.1 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 439.6 | 208.1 | 2.11× faster |
| logical xor | 3 elements | 258.9 | 122.5 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 354.5 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 354.5 | 2.12× faster |
| signbit | 1,024 elements | 361.0 | 170.6 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 334.0 | 2.12× faster |
| Array method: astype | 3 elements | 213.0 | 100.2 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,839.6 | 7,920.8 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,200.0 | 1,975.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,625.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 462.0 | 216.3 | 2.14× faster |
| floor divide | 3 elements | 274.7 | 128.6 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.1 | 107.7 | 2.14× faster |
| log1p | 3 elements | 243.8 | 114.0 | 2.14× faster |
| square | 3 elements | 231.2 | 108.1 | 2.14× faster |
| ceil | 1,024 elements | 401.9 | 187.9 | 2.14× faster |
| integer absolute | 1,024 elements, int64 | 407.5 | 190.5 | 2.14× faster |
| integer add | 1,024 elements, int64 | 448.4 | 209.5 | 2.14× faster |
| bitwise invert | 1,024 elements | 400.7 | 187.2 | 2.14× faster |
| arange | 1,024 elements | 425.4 | 198.7 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,729.5 | 2,208.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,791.5 | 5,500.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,479.5 | 2.14× faster |
| integer positive | 1,024 elements, int64 | 409.8 | 191.1 | 2.14× faster |
| bitwise not | 1,024 elements | 399.4 | 186.2 | 2.15× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 279.2 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.8 | 207.2 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 446.2 | 207.2 | 2.15× faster |
| invert | 1,024 elements | 402.7 | 186.8 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,604.5 | 2.16× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.2 | 194.3 | 2.16× faster |
| logical or | 3 elements | 264.2 | 122.3 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.5 | 5,292.0 | 2.16× faster |
| integer operator.positive | 1,024 elements, int64 | 412.9 | 191.0 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.1 | 207.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 345.9 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,812.5 | 835.5 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 449.6 | 207.2 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 958.5 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,291.5 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,500.0 | 5,291.5 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,479.5 | 5,270.5 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 451.4 | 207.2 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,812.5 | 2,208.5 | 2.18× faster |
| Output reuse: remainder | 8 × 3, float64 | 527.0 | 241.7 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| arctan | 3 elements | 241.0 | 110.4 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| log | 3 elements | 236.2 | 108.1 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.0 | 2.19× faster |
| sinh | 3 elements | 242.5 | 110.8 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 202.1 | 92.3 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 333.0 | 2.19× faster |
| rint | 3 elements | 229.6 | 104.8 | 2.19× faster |
| sign | 1,024 elements | 978.4 | 446.5 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.1 | 207.8 | 2.19× faster |
| Output reuse: abs | 8 × 3, float64 | 256.2 | 116.7 | 2.20× faster |
| integer add | 3 elements, int64 | 254.5 | 115.9 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 162.5 | 2.20× faster |
| expm1 | 3 elements | 240.6 | 109.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 792.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,583.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.5 | 175.0 | 2.21× faster |
| log10 | 3 elements | 239.6 | 108.1 | 2.22× faster |
| floor | 1,024 elements | 419.6 | 189.3 | 2.22× faster |
| exp | 3 elements | 238.1 | 107.3 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,333.0 | 2.22× faster |
| log2 | 3 elements | 240.4 | 108.3 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 4,416.5 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,084.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,762.9 | 1,686.2 | 2.23× faster |
| fmin.different | 3 elements | 241.3 | 107.9 | 2.24× faster |
| Array method: max | 1,024 elements | 472.6 | 210.9 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,437.0 | 4,208.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,437.5 | 4,208.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,812.5 | 4,375.0 | 2.24× faster |
| concatenate | 3 elements | 392.3 | 174.8 | 2.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| Array method: min | 1,024 elements | 473.4 | 210.4 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 114.6 | 2.25× faster |
| integer operator.negative | 1,024 elements, int64 | 418.2 | 185.5 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.9 | 441.7 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.8 | 408.3 | 2.26× faster |
| 3D vector addition | pre-existing rows | 277.5 | 123.0 | 2.26× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 395.5 | 2.26× faster |
| 2D vector addition | pre-existing rows | 276.4 | 121.9 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 459.0 | 2.27× faster |
| Array method: all | 1,024 elements | 1,060.7 | 466.3 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,771.0 | 5,166.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 750.0 | 2.28× faster |
| logical and | 1,024 elements | 1,064.2 | 466.8 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,208.4 | 8,858.3 | 2.28× faster |
| divide | 3 elements | 255.8 | 112.1 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 13,002.1 | 5,695.8 | 2.28× faster |
| true divide | 3 elements | 255.3 | 111.8 | 2.28× faster |
| 3D vector subtraction | pre-existing rows | 272.6 | 119.3 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 266.6 | 116.6 | 2.29× faster |
| 2D vector subtraction | pre-existing rows | 271.8 | 118.8 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,292.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,291.0 | 2.29× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 293.8 | 127.9 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,396.0 | 4,958.0 | 2.30× faster |
| 3D vector component-wise multiplication | pre-existing rows | 274.2 | 119.0 | 2.30× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.9 | 118.3 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 334.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 334.0 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 414.6 | 179.7 | 2.31× faster |
| arcsin | 1,024 elements | 4,543.3 | 1,968.8 | 2.31× faster |
| shape | 3 elements | 137.1 | 59.4 | 2.31× faster |
| integer multiply | 3 elements, int64 | 255.2 | 110.5 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 333.5 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,395.5 | 4,916.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,042.0 | 2.32× faster |
| shape | 1,024 elements | 136.9 | 59.0 | 2.32× faster |
| empty like | 1,024 elements | 210.0 | 90.4 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| vstack | 1,024 elements | 1,458.3 | 625.8 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.1 | 2,895.8 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,584.0 | 678.9 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,000.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,875.0 | 5,084.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 5,083.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| signbit | 3 elements | 228.7 | 97.9 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,585.8 | 678.4 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,792.0 | 5,041.5 | 2.34× faster |
| integer subtract | 3 elements, int64 | 258.7 | 110.5 | 2.34× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 354.5 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,458.0 | 4,875.0 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,118.7 | 5,564.6 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,468.8 | 5,712.5 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,091.6 | 5,545.8 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,208.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,562.5 | 1,083.5 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,025.0 | 5,504.2 | 2.37× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 250.0 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 334.0 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| arctan2 | 3 elements | 267.9 | 113.1 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,854.5 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 333.5 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,597.4 | 669.8 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 895.5 | 375.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 1,167.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| isnan | 3 elements | 237.9 | 99.4 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,665.0 | 9,042.3 | 2.40× faster |
| isinf | 3 elements | 236.5 | 98.7 | 2.40× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.1 | 575.0 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| isfinite | 3 elements | 237.5 | 98.8 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,750.0 | 2.41× faster |
| integer pow | 3 elements, int64 | 254.0 | 105.5 | 2.41× faster |
| operator.divmod | 3 elements | 618.2 | 256.7 | 2.41× faster |
| integer power | 3 elements, int64 | 253.3 | 104.8 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 429.2 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 604.5 | 250.0 | 2.42× faster |
| Output reuse: invert | 8 × 3, int64 | 252.1 | 104.1 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 520.8 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 106.3 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.5 | 2.43× faster |
| right shift | 3 elements | 255.2 | 104.9 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 291.0 | 2.43× faster |
| Arguments: std correction | 512 × 3, float64 | 13,535.4 | 5,558.3 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.5 | 2.44× faster |
| minimum | 3 elements | 262.0 | 107.5 | 2.44× faster |
| Output reuse: rint | 8 × 3, float64 | 254.1 | 104.2 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,235.5 | 916.7 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 333.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.0 | 2.44× faster |
| maximum | 3 elements | 262.8 | 107.7 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.1 | 104.1 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,629.1 | 5,577.1 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,167.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,792.0 | 1,958.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,083.0 | 3,709.0 | 2.45× faster |
| reshape | 3 elements | 418.5 | 170.8 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.5 | 229.5 | 2.45× faster |
| normalize | 1,024 elements | 1,479.5 | 603.0 | 2.45× faster |
| arccos | 3 elements | 233.8 | 95.2 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.0 | 1,916.0 | 2.46× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,545.9 | 5,508.3 | 2.46× faster |
| Output reuse: isnan | 8 × 3, float64 | 256.3 | 104.2 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,125.0 | 3,709.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.6 | 108.3 | 2.46× faster |
| integer divmod | 3 elements, int64 | 609.2 | 247.1 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 354.5 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| transpose | 1 × 3 | 237.7 | 96.3 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| transpose | 16 × 64 | 238.3 | 96.3 | 2.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.5 | 1,709.0 | 2.47× faster |
| copy | 3 elements | 298.3 | 120.4 | 2.48× faster |
| left shift | 3 elements | 256.5 | 103.4 | 2.48× faster |
| sin | 3 elements | 234.4 | 94.3 | 2.49× faster |
| integer operator.add | 3 elements, int64 | 270.2 | 108.7 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,709.0 | 3,500.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.7 | 237.5 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.5 | 167.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 292.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.5 | 833.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,479.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 166.5 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,477.1 | 3,779.1 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,395.5 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.5 | 2,375.0 | 2.51× faster |
| tan | 3 elements | 236.1 | 93.9 | 2.51× faster |
| hypot | 3 elements | 258.5 | 102.8 | 2.51× faster |
| Output reuse: round | 8 × 3, float64 | 618.7 | 245.9 | 2.52× faster |
| integer remainder | 3 elements, int64 | 254.2 | 100.9 | 2.52× faster |
| integer floor divide | 3 elements, int64 | 253.6 | 100.4 | 2.53× faster |
| cos | 3 elements | 236.5 | 93.4 | 2.53× faster |
| nonzero | 3 elements | 328.7 | 129.8 | 2.53× faster |
| logical not | 3 elements | 234.6 | 92.6 | 2.53× faster |
| column stack | 1,024 elements | 1,843.5 | 727.5 | 2.53× faster |
| count nonzero | 3 elements | 167.9 | 66.2 | 2.54× faster |
| squared distance | 1,024 elements | 971.5 | 382.8 | 2.54× faster |
| integer mod | 3 elements, int64 | 254.2 | 99.9 | 2.54× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,897.9 | 2,706.3 | 2.55× faster |
| unique: return counts | 512 elements | 7,581.2 | 2,972.9 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,125.0 | 833.0 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.4 | 160.5 | 2.56× faster |
| logical and | 3 elements | 264.1 | 103.2 | 2.56× faster |
| unravel index | 3 elements | 467.3 | 182.5 | 2.56× faster |
| Output reuse: clip | 512 × 3, float64 | 2,254.1 | 879.1 | 2.56× faster |
| bitwise xor | 3 elements | 256.0 | 99.8 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer negative | 3 elements, int64 | 229.6 | 89.3 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 270.5 | 105.2 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.5 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.8 | 570.9 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.3 | 158.4 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 645.9 | 250.0 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 854.0 | 2.59× faster |
| integer abs | 3 elements, int64 | 231.2 | 89.3 | 2.59× faster |
| sign | 3 elements | 236.9 | 91.4 | 2.59× faster |
| bitwise and | 3 elements | 257.4 | 99.3 | 2.59× faster |
| integer positive | 3 elements, int64 | 232.0 | 89.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| where(condition): 1d | 512 elements | 1,091.6 | 420.9 | 2.59× faster |
| bitwise or | 3 elements | 257.1 | 99.0 | 2.60× faster |
| 3D vector component-wise division | pre-existing rows | 265.8 | 102.3 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 208.5 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 104.2 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 271.5 | 103.8 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D vector component-wise division | pre-existing rows | 264.5 | 100.9 | 2.62× faster |
| result type | 3 elements | 134.5 | 51.2 | 2.63× faster |
| isscalar | 1,024 elements | 469.0 | 178.5 | 2.63× faster |
| integer absolute | 3 elements, int64 | 231.5 | 88.1 | 2.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.9 | 245.8 | 2.63× faster |
| result type | 1,024 elements | 134.6 | 51.2 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| invert | 3 elements | 231.2 | 87.9 | 2.63× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.3 | 154.2 | 2.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.7 | 262.5 | 2.64× faster |
| positive | 3 elements | 234.6 | 89.0 | 2.64× faster |
| bitwise invert | 3 elements | 231.7 | 87.8 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,750.0 | 2.64× faster |
| isscalar | 3 elements | 469.2 | 177.5 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,417.0 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 154.2 | 2.65× faster |
| bitwise not | 3 elements | 233.2 | 88.0 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,083.0 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.1 | 1,975.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,852.5 | 696.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 3,958.0 | 2.66× faster |
| integer operator.power | 3 elements, int64 | 265.2 | 99.5 | 2.67× faster |
| linalg.norm | 1,024 elements | 826.9 | 310.2 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,333.0 | 875.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,667.0 | 1,750.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 312.5 | 2.67× faster |
| operator.right shift | 3 elements | 267.7 | 100.3 | 2.67× faster |
| count nonzero | 1,024 elements | 507.9 | 190.0 | 2.67× faster |
| searchsorted | 1,024 elements | 7,973.3 | 2,976.9 | 2.68× faster |
| copysign | 1,024 elements | 701.7 | 261.9 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 91.7 | 2.68× faster |
| integer less equal | 3 elements, int64 | 255.5 | 95.2 | 2.68× faster |
| integer maximum | 3 elements, int64 | 253.2 | 94.3 | 2.69× faster |
| integer less | 3 elements, int64 | 255.6 | 95.1 | 2.69× faster |
| operator.left shift | 3 elements | 269.8 | 100.2 | 2.69× faster |
| integer greater equal | 3 elements, int64 | 255.2 | 94.7 | 2.69× faster |
| integer not equal | 3 elements, int64 | 255.3 | 94.7 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 562.5 | 208.5 | 2.70× faster |
| integer minimum | 3 elements, int64 | 254.3 | 94.2 | 2.70× faster |
| integer greater | 3 elements, int64 | 255.9 | 94.6 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| integer equal | 3 elements, int64 | 259.7 | 95.2 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,834.0 | 4,333.0 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,083.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,145.5 | 3,708.0 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,833.3 | 669.9 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 791.0 | 2.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,836.3 | 669.8 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,625.0 | 3,875.0 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| in-place power | 1,024 elements | 687.5 | 250.0 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 263.3 | 95.7 | 2.75× faster |
| less | 3 elements | 263.9 | 95.9 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,710.4 | 620.8 | 2.76× faster |
| Array method: sum | 1,024 elements | 575.4 | 208.8 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,167.0 | 3,687.5 | 2.76× faster |
| equal | 3 elements | 263.6 | 95.6 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,834.0 | 4,291.0 | 2.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,645.5 | 958.0 | 2.76× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 875.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,708.0 | 4,958.0 | 2.76× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 141.6 | 2.77× faster |
| integer power | 1,024 elements, int64 | 1,813.4 | 654.6 | 2.77× faster |
| less equal | 3 elements | 264.6 | 95.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 270.5 | 2.77× faster |
| integer pow | 1,024 elements, int64 | 1,814.5 | 653.8 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,020.5 | 3,250.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,667.0 | 4,917.0 | 2.78× faster |
| greater equal | 3 elements | 265.1 | 95.3 | 2.78× faster |
| diag | 32 elements | 930.4 | 334.4 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,704.2 | 612.5 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| greater | 3 elements | 264.7 | 95.0 | 2.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,846.9 | 662.7 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,063.0 | 3,250.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 791.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,292.0 | 4,750.0 | 2.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 312.5 | 2.80× faster |
| not equal | 3 elements | 265.2 | 94.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| operator.floordiv | 3 elements | 270.2 | 96.3 | 2.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,042.0 | 1,083.0 | 2.81× faster |
| sqrt | 3 elements | 227.7 | 81.0 | 2.81× faster |
| integer operator.power | 1,024 elements, int64 | 1,824.4 | 648.6 | 2.81× faster |
| negative | 3 elements | 234.4 | 83.3 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 917.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| arange | 3 elements | 258.3 | 91.6 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 812.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 234.5 | 83.1 | 2.82× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.1 | 2,870.8 | 2.82× faster |
| absolute | 3 elements | 236.1 | 83.6 | 2.82× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| column stack | 3 elements | 1,064.6 | 376.2 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| abs | 3 elements | 235.6 | 83.0 | 2.84× faster |
| ix  | 1,024 elements | 1,298.1 | 457.3 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.5 | 917.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,708.0 | 2.84× faster |
| vstack | 3 elements | 1,150.8 | 404.8 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 270.3 | 95.0 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 270.6 | 95.1 | 2.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 270.5 | 2.85× faster |
| Array method: astype | 1,024 elements | 652.1 | 228.6 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,100.0 | 735.5 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 238.6 | 83.5 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.9 | 94.7 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,145.5 | 750.0 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 570.8 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 270.5 | 94.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 270.8 | 94.6 | 2.86× faster |
| round.decimals | 3 elements | 1,432.5 | 499.6 | 2.87× faster |
| around.decimals | 3 elements | 1,441.2 | 501.7 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 833.0 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,750.0 | 3,041.0 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 345.9 | 2.88× faster |
| floor divide | 1,024 elements | 5,163.6 | 1,792.9 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 271.7 | 94.3 | 2.88× faster |
| stack | 1,024 elements | 1,552.4 | 538.6 | 2.88× faster |
| operator.xor | 3 elements | 272.4 | 94.5 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.5 | 93.8 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,406.2 | 487.5 | 2.88× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 229.1 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| take | 1,024 elements | 2,844.4 | 982.7 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| bool | scalar 3 | 159.4 | 55.0 | 2.90× faster |
| integer operator.equal | 3 elements, int64 | 274.4 | 94.6 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 239.7 | 82.4 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| bool | scalar 1,024 | 160.8 | 55.2 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 1,208.0 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 242.6 | 83.2 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 854.5 | 292.0 | 2.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,792.0 | 3,000.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 312.5 | 2.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 1,175.0 | 2.95× faster |
| matmul | 1,024 elements | 655.1 | 222.2 | 2.95× faster |
| random.uniform | 1,024 elements | 5,086.3 | 1,724.4 | 2.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,481.3 | 502.1 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.7 | 318.8 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 245.2 | 83.0 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 246.4 | 83.4 | 2.95× faster |
| integer operator.invert | 3 elements, int64 | 240.8 | 81.5 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.5 | 916.0 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,000.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,375.0 | 4,520.5 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,520.5 | 2.96× faster |
| squeeze | 1 × 3 | 196.7 | 66.2 | 2.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.9 | 612.5 | 2.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,604.5 | 875.0 | 2.98× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,043.7 | 350.0 | 2.98× faster |
| ix  | 3 elements | 1,296.1 | 434.4 | 2.98× faster |
| fliplr | 1,024 elements | 231.3 | 77.5 | 2.98× faster |
| dot | 1,024 elements | 506.7 | 169.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,266.7 | 420.9 | 3.01× faster |
| array | 1,024 elements | 20,023.5 | 6,652.6 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 242.4 | 80.5 | 3.01× faster |
| fliplr | 3 elements | 231.0 | 76.7 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,836.5 | 1,601.5 | 3.02× faster |
| linalg.det | 32 × 32 | 4,841.9 | 1,601.5 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,167.0 | 3.03× faster |
| Arguments: take clip | 8 × 3, float64 | 718.8 | 237.5 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,271.0 | 750.0 | 3.03× faster |
| floor | 3 elements | 234.1 | 77.3 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,062.0 | 4,312.5 | 3.03× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,396.0 | 791.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,020.5 | 4,292.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 245.8 | 3.03× faster |
| ceil | 3 elements | 235.0 | 77.4 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,729.0 | 4,521.0 | 3.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 500.0 | 3.04× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 250.4 | 82.3 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 958.0 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 958.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,029.2 | 3,950.0 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,733.3 | 1,554.2 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,708.0 | 4,500.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,145.5 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,146.0 | 3,000.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,166.0 | 3,000.0 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 133.4 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 625.0 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| inner | 1,024 elements | 600.4 | 195.2 | 3.08× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.4 | 133.4 | 3.08× faster |
| Arguments: unique equal nan | 512 elements | 7,554.2 | 2,454.1 | 3.08× faster |
| eye | 32 × 32 | 991.3 | 321.9 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,292.0 | 4,312.5 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| Array method: max | 3 elements | 379.2 | 122.8 | 3.09× faster |
| Array protocol: repr | 1,024 int64 elements | 14,117.5 | 4,566.3 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 258.4 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,292.0 | 4,292.0 | 3.10× faster |
| Array method: min | 3 elements | 380.0 | 122.6 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| diff | 1,024 elements | 1,345.6 | 433.1 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 945.8 | 304.2 | 3.11× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 958.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 750.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,667.0 | 1,500.0 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 256.2 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,679.2 | 537.5 | 3.12× faster |
| random.rand | 3 elements | 346.9 | 110.8 | 3.13× faster |
| flatnonzero | 3 elements | 573.1 | 182.5 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 583.0 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.2 | 691.7 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.3 | 708.3 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,670.8 | 529.2 | 3.16× faster |
| broadcast arrays | 1,024 elements | 772.9 | 244.8 | 3.16× faster |
| Arguments: ones like shape | 512 × 3, float64 | 968.8 | 306.3 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| hypot | 1,024 elements | 2,275.1 | 718.9 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 500.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 500.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,250.0 | 1,970.9 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.0 | 459.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 917.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 513.5 | 161.3 | 3.18× faster |
| positive | 1,024 elements | 632.3 | 198.6 | 3.18× faster |
| diag | 3 elements | 676.0 | 212.3 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 209.0 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| broadcast arrays | 3 elements | 771.9 | 241.7 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.5 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.5 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| array equiv | 3 elements | 934.4 | 291.2 | 3.21× faster |
| distance | 1,024 elements | 1,317.1 | 409.8 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 675.0 | 3.22× faster |
| Array method: prod | 3 elements | 443.1 | 137.7 | 3.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,709.0 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.2 | 304.2 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 1,208.3 | 375.0 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,125.0 | 3.22× faster |
| Arguments: take wrap | 8 × 3, float64 | 739.6 | 229.2 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 541.5 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,083.0 | 3.23× faster |
| not equal | 1,024 elements | 674.2 | 208.5 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,308.3 | 1,023.0 | 3.23× faster |
| greater equal | 1,024 elements | 675.2 | 208.6 | 3.24× faster |
| equal | 1,024 elements | 674.8 | 208.4 | 3.24× faster |
| less equal | 1,024 elements | 674.6 | 208.3 | 3.24× faster |
| moveaxis | 1 × 3 | 1,566.9 | 483.8 | 3.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.0 | 604.5 | 3.24× faster |
| less | 1,024 elements | 674.1 | 208.0 | 3.24× faster |
| greater | 1,024 elements | 674.5 | 208.1 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 314.8 | 97.1 | 3.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,650.0 | 816.7 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.0 | 166.5 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| moveaxis | 16 × 64 | 1,571.5 | 483.3 | 3.25× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,112.5 | 341.7 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.5 | 166.0 | 3.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 625.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 542.0 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 854.5 | 3.27× faster |
| squared length | 1,024 elements | 524.7 | 160.1 | 3.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,010.4 | 308.3 | 3.28× faster |
| hstack | 1,024 elements | 1,147.1 | 349.3 | 3.28× faster |
| 3D vector negation | pre-existing rows | 248.3 | 75.6 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,458.0 | 4,083.0 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,396.0 | 4,062.5 | 3.30× faster |
| frombuffer.offset | 3 elements | 320.4 | 97.1 | 3.30× faster |
| 2D vector negation | pre-existing rows | 248.7 | 75.3 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,562.5 | 3.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 541.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.0 | 917.0 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 583.5 | 3.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,604.5 | 1,083.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,125.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,472.2 | 1,341.6 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 625.0 | 3.33× faster |
| rollaxis | 16 × 64 | 391.0 | 117.1 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,083.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 958.5 | 3.35× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 350.0 | 3.36× faster |
| all | 1,024 elements | 1,457.8 | 434.0 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 424.2 | 126.0 | 3.37× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,252.1 | 370.9 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,020.5 | 3,854.5 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 1,083.0 | 3.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 541.5 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.9 | 1,393.8 | 3.39× faster |
| intp | scalar 3 | 187.1 | 55.2 | 3.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 209.0 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 541.0 | 3.39× faster |
| intp | scalar 1,024 | 186.0 | 54.8 | 3.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,270.5 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.5 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.5 | 834.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.5 | 208.5 | 3.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,229.5 | 1,833.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.0 | 208.0 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,531.2 | 3.41× faster |
| vecdot | 1,024 elements | 606.7 | 177.9 | 3.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.8 | 658.3 | 3.41× faster |
| rollaxis | 1 × 3 | 392.3 | 114.6 | 3.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 3,834.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 1,500.0 | 437.5 | 3.43× faster |
| array equiv | 1,024 elements | 1,388.7 | 404.6 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 959.0 | 3.43× faster |
| full | 1,024 elements | 631.9 | 184.0 | 3.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 145.5 | 3.44× faster |
| int64 | scalar 3 | 185.6 | 54.0 | 3.44× faster |
| array equal | 3 elements | 773.3 | 224.8 | 3.44× faster |
| int64 | scalar 1,024 | 185.8 | 54.0 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,768.7 | 2,539.6 | 3.45× faster |
| operator.matmul | 1,024 elements | 655.0 | 189.6 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.5 | 1,084.0 | 3.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,154.2 | 333.4 | 3.46× faster |
| trace | 32 × 32 | 695.2 | 200.8 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,958.0 | 2,875.0 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 875.0 | 3.48× faster |
| logical or | 1,024 elements | 1,064.3 | 305.7 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,729.4 | 496.0 | 3.49× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.8 | 270.9 | 3.49× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 250.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,083.0 | 3.50× faster |
| in-place power | 3 elements | 291.5 | 83.0 | 3.51× faster |
| eye | 2 × 2 | 683.3 | 193.7 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| Array method: any | 3 elements | 735.6 | 207.9 | 3.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 729.5 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,541.0 | 1,000.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 541.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 833.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,333.0 | 937.5 | 3.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 937.5 | 3.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 854.5 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 583.0 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,309.0 | 1,757.7 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.2 | 175.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 275.0 | 3.61× faster |
| where | 1,024 elements | 1,040.5 | 288.2 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,729.2 | 1,308.3 | 3.61× faster |
| divmod | 3 elements | 606.0 | 167.6 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,416.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,416.0 | 3.62× faster |
| full like | 1,024 elements | 741.0 | 204.6 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,150.0 | 1,970.9 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,154.2 | 1,970.9 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,583.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,208.5 | 1,709.0 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,943.8 | 6,577.1 | 3.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 637.5 | 175.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 834.0 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,968.7 | 6,566.6 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 958.5 | 3.65× faster |
| diff | 3 elements | 1,147.3 | 313.5 | 3.66× faster |
| array equal | 1,024 elements | 1,232.7 | 336.7 | 3.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 2,375.0 | 3.67× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 625.0 | 3.67× faster |
| take | 3 elements | 576.5 | 157.1 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,271.0 | 1,708.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.5 | 1,583.5 | 3.68× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 120.9 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 241.6 | 3.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 812.5 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,654.1 | 1,800.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,854.5 | 1,583.0 | 3.70× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.3 | 110.4 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 414.5 | 3.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 937.5 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,187.5 | 1,666.0 | 3.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 145.5 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.0 | 1,667.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 145.5 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,431.2 | 6,556.3 | 3.73× faster |
| trace | 1 × 3 | 688.5 | 184.4 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,527.0 | 6,547.9 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,845.9 | 491.7 | 3.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 414.6 | 110.4 | 3.76× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 814.6 | 216.7 | 3.76× faster |
| identity | 32 × 32 | 1,226.5 | 325.8 | 3.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,854.0 | 2,875.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 916.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,520.5 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,167.0 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,108.3 | 1,875.0 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,771.0 | 1,520.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 417.0 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 822.9 | 216.7 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 416.5 | 3.80× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,708.0 | 3.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,681.3 | 441.7 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 108.3 | 3.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 917.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.0 | 1,500.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 916.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 708.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,141.7 | 6,572.9 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,542.0 | 1,708.0 | 3.83× faster |
| stack | 3 elements | 1,228.3 | 320.2 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,917.0 | 1,541.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,520.5 | 916.0 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,310.4 | 6,581.2 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 417.0 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,818.7 | 991.6 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,687.5 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 270.5 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,443.8 | 1,412.5 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,450.0 | 1,412.5 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,520.5 | 3.86× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,520.5 | 1,167.0 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.5 | 1,667.0 | 3.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 875.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,417.0 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,441.7 | 6,554.2 | 3.88× faster |
| round | 1,024 elements | 756.1 | 194.3 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.0 | 1,375.0 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 521.4 | 133.8 | 3.90× faster |
| ones | 1,024 elements | 705.8 | 181.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,633.3 | 6,566.6 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| isneginf | 1,024 elements | 1,140.0 | 291.7 | 3.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 895.5 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.4 | 134.1 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 529.0 | 134.4 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,575.0 | 400.0 | 3.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,104.5 | 1,042.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,375.0 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 333.0 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 708.0 | 3.94× faster |
| expand dims | 1,024 elements | 922.9 | 233.7 | 3.95× faster |
| ravel multi index | 3 elements | 590.2 | 149.4 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.5 | 3.96× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.6 | 243.8 | 3.96× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 875.0 | 3.98× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.7 | 1,537.5 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.1 | 127.4 | 4.00× faster |
| around | 1,024 elements | 782.1 | 195.6 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 666.0 | 166.5 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,127.1 | 281.2 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 166.0 | 4.01× faster |
| bincount | 1,024 elements | 1,550.0 | 386.2 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| expand dims | 3 elements | 927.7 | 230.8 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.2 | 112.7 | 4.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,647.9 | 408.3 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.1 | 135.2 | 4.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 834.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,520.5 | 4.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 541.5 | 4.08× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 158.3 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 541.0 | 4.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.1 | 134.2 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.0 | 1,334.0 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 552.5 | 134.9 | 4.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.4 | 404.1 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,000.0 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.9 | 127.4 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,416.0 | 2,042.0 | 4.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 834.0 | 4.12× faster |
| fromiter | 1,024 elements | 11,792.3 | 2,859.2 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| broadcast shapes | 1,024 elements | 773.3 | 186.9 | 4.14× faster |
| integer divide | 3 elements, int64 | 530.6 | 128.1 | 4.14× faster |
| integer true divide | 3 elements, int64 | 540.1 | 130.2 | 4.15× faster |
| broadcast shapes | 3 elements | 775.4 | 186.7 | 4.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,250.0 | 1,500.0 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.4 | 127.5 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 524.0 | 125.7 | 4.17× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.7 | 126.6 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 458.5 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,270.5 | 1,500.0 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 458.0 | 4.18× faster |
| argmax | 1,024 elements | 1,295.2 | 309.6 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,292.0 | 1,500.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,405.4 | 1,049.6 | 4.20× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 229.1 | 4.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.0 | 1,375.0 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.3 | 500.0 | 4.22× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| ptp | 1,024 elements | 1,478.3 | 350.0 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 775.0 | 183.4 | 4.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 709.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,853.3 | 4,689.8 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,646.0 | 625.0 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,129.2 | 266.6 | 4.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.0 | 121.3 | 4.24× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,372.9 | 795.8 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,833.5 | 1,375.0 | 4.24× faster |
| Output reuse: less | 512 × 3, float64 | 972.9 | 229.2 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 487.5 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 1,458.0 | 4.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 875.0 | 4.26× faster |
| interp.unordered | 3 elements | 504.6 | 118.3 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,141.7 | 266.7 | 4.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,266.7 | 760.4 | 4.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 108.4 | 4.31× faster |
| Array method: sum | 3 elements | 380.3 | 88.3 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.4 | 127.3 | 4.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 108.3 | 4.31× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 547.3 | 126.5 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 625.0 | 4.33× faster |
| array split | 1,024 elements | 3,534.2 | 814.0 | 4.34× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,412.5 | 325.0 | 4.35× faster |
| 3D vector addition | indexed row, tuple as right operand | 553.2 | 127.2 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,083.1 | 4,614.8 | 4.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,287.5 | 754.2 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 334.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 539.1 | 123.1 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 183.4 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,166.7 | 950.0 | 4.39× faster |
| identity | 2 × 2 | 913.3 | 207.9 | 4.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,250.0 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.0 | 2,167.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 208.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 208.0 | 4.41× faster |
| interp | 3 elements | 503.3 | 114.2 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| Array method: mean | 1,024 elements | 1,384.8 | 313.8 | 4.41× faster |
| integer operator.true divide | 3 elements, int64 | 536.1 | 121.3 | 4.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 466.6 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.1 | 187.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| split | 1,024 elements | 3,770.6 | 849.4 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 917.0 | 4.45× faster |
| meshgrid | two 3-element vectors | 5,776.0 | 1,293.8 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 541.0 | 4.47× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,947.9 | 1,100.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| array split | 3 elements | 2,999.6 | 664.8 | 4.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.0 | 1,209.0 | 4.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.5 | 625.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 541.0 | 4.54× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,792.0 | 834.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 584.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.5 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,666.5 | 583.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 583.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| prod | 1,024 elements | 2,115.2 | 459.6 | 4.60× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.5 | 98.4 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 453.1 | 98.1 | 4.62× faster |
| broadcast to | 1,024 elements | 1,399.4 | 302.7 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,604.5 | 562.5 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,104.2 | 454.2 | 4.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 917.0 | 4.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 875.0 | 4.64× faster |
| 2D vector addition | existing row, tuple as left operand | 456.7 | 98.1 | 4.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 416.0 | 4.66× faster |
| broadcast to | 3 elements | 1,398.7 | 299.8 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| full | 3 elements | 472.1 | 101.0 | 4.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,770.5 | 1,020.5 | 4.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,354.0 | 2,208.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 541.5 | 4.69× faster |
| indices | 32 × 32 | 2,049.4 | 436.3 | 4.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,564.6 | 545.8 | 4.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,937.5 | 625.0 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 454.6 | 96.6 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.5 | 95.5 | 4.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,827.0 | 1,450.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| split | 3 elements | 3,304.6 | 701.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.1 | 477.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 458.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 562.5 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| ones like | 1,024 elements | 865.6 | 182.5 | 4.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 604.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 916.0 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 270.5 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.5 | 441.6 | 4.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.1 | 91.9 | 4.79× faster |
| matmul | 3 elements | 512.9 | 107.1 | 4.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 917.0 | 4.79× faster |
| full like | 3 elements | 577.1 | 120.2 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,708.5 | 562.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.9 | 93.3 | 4.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,762.5 | 6,789.6 | 4.83× faster |
| where | 3 elements | 518.5 | 107.2 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,004.2 | 4.84× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,533.3 | 316.6 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 541.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.8 | 98.5 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 3D vector subtraction | existing row, tuple as left operand | 479.3 | 98.7 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.5 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 312.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| zeros like | 1,024 elements | 805.9 | 165.3 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 666.0 | 4.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,270.5 | 875.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,645.5 | 542.0 | 4.88× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,385.5 | 283.4 | 4.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 158.4 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 625.0 | 4.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,292.0 | 875.0 | 4.91× faster |
| nonzero | 1,024 elements | 2,345.6 | 477.7 | 4.91× faster |
| flatnonzero | 1,024 elements | 2,596.3 | 528.5 | 4.91× faster |
| 3D vector addition | existing row, tuple as right operand | 477.0 | 97.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 625.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.0 | 667.0 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.4 | 89.4 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,881.3 | 583.3 | 4.94× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 475.6 | 95.8 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.0 | 93.6 | 4.97× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,897.9 | 583.3 | 4.97× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,666.0 | 937.5 | 4.98× faster |
| vecdot | 3 elements | 459.8 | 92.3 | 4.98× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,459.0 | 292.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as left operand | 480.7 | 96.2 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| sum | 1,024 elements | 1,047.9 | 209.5 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 833.4 | 166.6 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.0 | 916.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 541.0 | 5.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| remainder | 1,024 elements | 5,199.4 | 1,037.4 | 5.01× faster |
| Output reuse: stack | 512 × 3, float64 | 6,112.5 | 1,218.8 | 5.02× faster |
| std | 1,024 elements | 5,359.6 | 1,064.2 | 5.04× faster |
| repeat | 3 elements | 556.7 | 110.4 | 5.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,208.0 | 437.5 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.8 | 93.8 | 5.06× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,584.0 | 312.5 | 5.07× faster |
| mod | 1,024 elements | 5,268.2 | 1,037.7 | 5.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,745.9 | 5,812.5 | 5.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.0 | 875.0 | 5.12× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,839.6 | 554.2 | 5.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,937.5 | 1,937.5 | 5.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.1 | 90.7 | 5.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,354.5 | 458.0 | 5.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 542.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,254.2 | 437.5 | 5.15× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 866.7 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| integer operator.matmul | 3 elements, int64 | 493.5 | 95.3 | 5.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,542.0 | 875.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.5 | 833.0 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 833.0 | 5.20× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,647.9 | 316.7 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 375.0 | 5.22× faster |
| amin | 1,024 elements | 916.4 | 175.4 | 5.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,791.0 | 917.0 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,327.0 | 5,804.2 | 5.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.0 | 875.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,041.5 | 1,916.5 | 5.24× faster |
| rad2deg | 1,024 elements | 1,271.1 | 242.4 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,312.5 | 250.0 | 5.25× faster |
| amax | 1,024 elements | 919.2 | 174.8 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 459.0 | 5.26× faster |
| clip | 1,024 elements | 1,878.2 | 356.5 | 5.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,823.0 | 345.9 | 5.27× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| degrees | 1,024 elements | 1,271.7 | 240.9 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| Array method: any | 1,024 elements | 1,109.6 | 207.9 | 5.34× faster |
| 2D vector cross product | pre-existing rows | 306.1 | 57.2 | 5.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 541.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,459.0 | 458.5 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 542.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 270.5 | 5.39× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.8 | 281.2 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 292.0 | 5.42× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,850.0 | 525.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 291.5 | 5.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 583.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| Array method: all | 3 elements | 645.5 | 118.4 | 5.45× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,500.0 | 275.0 | 5.45× faster |
| zeros like: dtype=float | 8 elements | 704.2 | 129.1 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 542.0 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 542.0 | 5.46× faster |
| zeros like: dtype=int | 8 elements | 706.2 | 129.2 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,506.2 | 275.0 | 5.48× faster |
| random.randint | 1,024 elements | 8,406.5 | 1,534.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| zeros like: dtype=bool | 8 elements | 710.4 | 129.2 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 756.2 | 137.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 583.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 437.5 | 5.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,459.0 | 625.0 | 5.53× faster |
| ravel multi index | 1,024 elements | 3,541.9 | 637.3 | 5.56× faster |
| interp.unordered | 1,024 elements | 52,040.8 | 9,328.3 | 5.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 625.0 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,042.0 | 542.0 | 5.61× faster |
| linspace: dtype=float64 | 512 samples | 3,041.7 | 541.7 | 5.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,402.1 | 425.0 | 5.65× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 312.5 | 5.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 270.5 | 5.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,041.0 | 708.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 416.0 | 5.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,408.3 | 768.8 | 5.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| radians | 1,024 elements | 1,271.0 | 221.0 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 1,833.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,662.5 | 1,150.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| tile | 1,024 elements | 1,846.9 | 318.1 | 5.81× faster |
| fabs | 1,024 elements | 1,270.0 | 218.5 | 5.81× faster |
| deg2rad | 1,024 elements | 1,271.0 | 218.4 | 5.82× faster |
| argmax | 3 elements | 604.2 | 103.7 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.5 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 417.0 | 5.85× faster |
| argmin | 3 elements | 602.7 | 102.9 | 5.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 200.0 | 5.88× faster |
| argwhere | 1,024 elements | 3,785.8 | 638.9 | 5.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,208.5 | 708.0 | 5.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 417.0 | 5.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 584.0 | 5.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 500.0 | 5.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,193.7 | 366.6 | 5.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,831.3 | 1,304.1 | 6.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 666.0 | 6.01× faster |
| searchsorted | 3 elements | 569.4 | 94.6 | 6.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,195.8 | 198.0 | 6.04× faster |
| Array method: mean | 3 elements | 1,179.0 | 195.0 | 6.05× faster |
| unique: return index | 512 elements | 13,666.7 | 2,256.3 | 6.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,175.0 | 358.4 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,541.0 | 417.0 | 6.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,416.7 | 395.9 | 6.10× faster |
| inner | 3 elements | 463.1 | 75.4 | 6.14× faster |
| operator.matmul | 3 elements | 514.4 | 83.5 | 6.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 154.2 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.0 | 6.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,623.0 | 262.5 | 6.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,568.7 | 412.5 | 6.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,141.7 | 183.3 | 6.23× faster |
| hstack | 3 elements | 829.7 | 133.2 | 6.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.0 | 458.0 | 6.23× faster |
| around | 3 elements | 609.4 | 97.7 | 6.24× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.8 | 283.4 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,097.9 | 175.0 | 6.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| argsort | 3 elements, non-monotonic | 734.6 | 116.0 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,437.5 | 541.0 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 416.0 | 6.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,681.2 | 1,360.5 | 6.38× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,381.2 | 529.1 | 6.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,062.5 | 792.0 | 6.39× faster |
| linspace: dtype=int64 | 512 samples | 3,795.8 | 593.7 | 6.39× faster |
| Output reuse: amax | 8 × 3, float64 | 1,225.0 | 191.6 | 6.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 416.0 | 6.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 542.0 | 6.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 929.2 | 141.7 | 6.56× faster |
| mean | 1,024 elements | 1,564.4 | 238.1 | 6.57× faster |
| Output reuse: take | 8 × 3, float64 | 1,012.5 | 154.1 | 6.57× faster |
| dot | 3 elements | 363.3 | 55.2 | 6.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 850.0 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 363.9 | 55.2 | 6.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D vector dot product | pre-existing rows | 363.1 | 54.5 | 6.66× faster |
| unique: return index | 8 elements | 2,629.2 | 393.8 | 6.68× faster |
| Output reuse: logical xor | 8 × 3, float64 | 918.7 | 137.5 | 6.68× faster |
| ones | 3 elements | 540.4 | 80.3 | 6.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.5 | 291.0 | 6.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,166.7 | 172.9 | 6.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,104.5 | 458.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,222.9 | 179.2 | 6.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 250.0 | 6.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,168.7 | 170.9 | 6.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,504.1 | 656.2 | 6.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,145.5 | 458.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,262.5 | 2,950.0 | 6.87× faster |
| diagflat | 32 elements | 2,516.5 | 365.2 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,459.0 | 500.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,020.5 | 292.0 | 6.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 417.0 | 6.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.5 | 792.0 | 6.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,583.3 | 1,804.2 | 6.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.5 | 667.0 | 7.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.0 | 458.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 291.5 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 697.5 | 99.4 | 7.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,563.0 | 792.0 | 7.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,262.5 | 1,743.8 | 7.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,260.5 | 1,737.5 | 7.06× faster |
| isclose | 1,024 elements | 9,432.9 | 1,336.3 | 7.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| linspace: dtype=bool | 512 samples | 3,431.3 | 483.3 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 416.0 | 7.11× faster |
| round | 3 elements | 599.2 | 84.1 | 7.12× faster |
| argmin | 1,024 elements | 1,272.3 | 178.5 | 7.13× faster |
| 3D vector squared length | pre-existing rows | 382.8 | 53.7 | 7.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 625.0 | 7.13× faster |
| squared length | 3 elements | 383.0 | 53.6 | 7.15× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,164.6 | 302.1 | 7.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 500.0 | 7.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 927.1 | 129.2 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 458.0 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 381.6 | 53.0 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 375.0 | 7.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,520.5 | 208.0 | 7.31× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,481.3 | 337.5 | 7.35× faster |
| linspace: dtype=float64 | 8 samples | 2,610.4 | 354.2 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 209.0 | 7.38× faster |
| ptp | 3 elements | 1,281.9 | 173.5 | 7.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,729.5 | 1,583.0 | 7.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,541.5 | 208.0 | 7.41× faster |
| allclose | 1,024 elements | 10,378.7 | 1,397.3 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,460.4 | 331.2 | 7.43× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,089.6 | 6,735.5 | 7.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 375.0 | 7.44× faster |
| outer | 3 elements | 1,060.0 | 141.9 | 7.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,495.8 | 200.0 | 7.48× faster |
| linspace: dtype=int64 | 8 samples | 3,020.8 | 400.0 | 7.55× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.9 | 125.0 | 7.57× faster |
| cumsum | 3 elements | 841.0 | 110.4 | 7.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 459.0 | 7.63× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,829.2 | 370.9 | 7.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 458.5 | 7.68× faster |
| isposinf | 1,024 elements | 1,464.2 | 190.2 | 7.70× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,508.3 | 195.8 | 7.70× faster |
| Arguments: interp period | 8 elements | 5,429.2 | 697.9 | 7.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,895.5 | 500.0 | 7.79× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 104.2 | 7.80× faster |
| nansum | 1,024 elements, finite/NaN | 4,081.5 | 522.7 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,172.4 | 149.6 | 7.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,014.6 | 2,681.3 | 7.84× faster |
| random.uniform | 3 elements | 1,063.8 | 133.7 | 7.96× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.8 | 120.8 | 8.04× faster |
| outer | 1,024 elements | 8,443.3 | 1,047.3 | 8.06× faster |
| isneginf | 3 elements | 777.1 | 96.3 | 8.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 375.0 | 8.11× faster |
| zeros like | 3 elements | 641.0 | 78.4 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 626.1 | 76.5 | 8.18× faster |
| squared distance | 3 elements | 626.5 | 76.5 | 8.19× faster |
| linspace: retstep=True | 512 samples | 2,833.4 | 345.9 | 8.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 395.5 | 8.22× faster |
| prod | 3 elements | 826.9 | 100.6 | 8.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,645.8 | 200.0 | 8.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 292.0 | 8.28× faster |
| linspace: dtype=bool | 8 samples | 2,775.0 | 333.4 | 8.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,183.4 | 502.1 | 8.33× faster |
| cross | 1,024 × 3 | 15,002.9 | 1,795.9 | 8.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| linspace: endpoint=False | 512 samples | 2,627.0 | 312.5 | 8.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.0 | 375.0 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 375.0 | 8.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,091.7 | 129.2 | 8.45× faster |
| 2D vector squared distance | pre-existing rows | 623.7 | 73.8 | 8.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,646.0 | 1,375.0 | 8.47× faster |
| diagflat | 3 elements | 2,240.2 | 264.4 | 8.47× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,508.4 | 650.0 | 8.47× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,237.5 | 145.9 | 8.48× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,662.5 | 195.9 | 8.49× faster |
| indices | 2 × 2 | 1,483.1 | 174.4 | 8.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,916.5 | 458.0 | 8.55× faster |
| cumprod | 3 elements | 811.8 | 93.6 | 8.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,168.7 | 133.4 | 8.76× faster |
| Output reuse: take | 512 × 3, float64 | 3,908.3 | 445.9 | 8.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.0 | 375.0 | 8.78× faster |
| any | 3 elements | 1,085.4 | 123.3 | 8.80× faster |
| linspace: retstep=True | 8 samples | 2,414.5 | 270.8 | 8.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| linspace: endpoint=False | 8 samples | 2,212.5 | 245.8 | 9.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,041.0 | 667.0 | 9.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 458.0 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 458.0 | 9.19× faster |
| interp.periodic | 3 elements | 5,191.7 | 560.6 | 9.26× faster |
| 3D vector distance | pre-existing rows | 959.4 | 103.4 | 9.28× faster |
| distance | 3 elements | 962.8 | 103.3 | 9.32× faster |
| linspace | 1,024 elements | 2,985.1 | 314.2 | 9.50× faster |
| amax | 3 elements | 821.5 | 86.4 | 9.51× faster |
| sum | 3 elements | 846.9 | 88.9 | 9.53× faster |
| 2D vector distance | pre-existing rows | 956.7 | 100.1 | 9.56× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,195.8 | 125.0 | 9.57× faster |
| amin | 3 elements | 821.4 | 85.2 | 9.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,170.8 | 225.0 | 9.65× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,381.2 | 350.0 | 9.66× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.3 | 220.9 | 9.77× faster |
| clip | 3 elements | 1,166.0 | 117.0 | 9.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,229.5 | 625.0 | 9.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 167.0 | 10.10× faster |
| roll | 1,024 elements | 3,474.4 | 342.1 | 10.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,037.5 | 102.1 | 10.16× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 292.0 | 10.27× faster |
| Output reuse: mean | 8 × 3, float64 | 2,081.3 | 200.0 | 10.41× faster |
| isposinf | 3 elements | 1,001.2 | 96.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,542.0 | 625.0 | 10.47× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.7 | 173.0 | 10.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 583.0 | 10.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,208.5 | 584.0 | 10.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,229.5 | 583.0 | 10.69× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,675.0 | 156.2 | 10.72× faster |
| linalg.norm | 3 elements | 678.3 | 61.7 | 10.99× faster |
| 3D vector length (norm) | pre-existing rows | 679.5 | 61.7 | 11.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,343.8 | 662.5 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 584.0 | 11.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,541.5 | 584.0 | 11.20× faster |
| mean | 3 elements | 1,359.6 | 121.3 | 11.21× faster |
| 2D vector length (norm) | pre-existing rows | 682.9 | 60.7 | 11.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,562.5 | 583.0 | 11.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,396.0 | 208.0 | 11.52× faster |
| interp | 1,024 elements | 4,865.0 | 417.5 | 11.65× faster |
| nansum | 3 elements, finite/NaN | 2,102.9 | 179.8 | 11.70× faster |
| random.randint | 3 elements | 2,159.6 | 184.6 | 11.70× faster |
| any | 1,024 elements | 1,451.5 | 123.3 | 11.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 208.0 | 11.82× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,479.2 | 120.8 | 12.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,908.3 | 1,212.5 | 12.30× faster |
| all | 3 elements | 1,064.4 | 84.6 | 12.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,792.0 | 458.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,387.5 | 345.9 | 12.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,550.0 | 200.0 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 292.0 | 12.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,937.5 | 458.0 | 12.96× faster |
| determinant | 3 × 3 | 1,453.7 | 111.0 | 13.10× faster |
| linalg.det | 3 × 3 | 1,457.5 | 111.0 | 13.13× faster |
| Output reuse: var | 8 × 3, float64 | 5,114.6 | 387.5 | 13.20× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,718.7 | 2,320.9 | 13.24× faster |
| roll | 3 elements | 3,253.5 | 245.2 | 13.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.0 | 458.0 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.5 | 458.0 | 13.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,229.5 | 458.0 | 13.60× faster |
| Output reuse: std | 8 × 3, float64 | 5,395.9 | 395.8 | 13.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,685.4 | 558.3 | 13.77× faster |
| argwhere | 3 elements | 1,263.5 | 91.1 | 13.87× faster |
| tile | 3 elements | 1,590.2 | 114.6 | 13.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,277.1 | 2,252.1 | 13.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,271.0 | 375.0 | 14.06× faster |
| linspace | 3 elements | 2,277.8 | 160.9 | 14.16× faster |
| Arguments: unique equal nan | 8 elements | 4,360.5 | 304.2 | 14.33× faster |
| normalize | 3 elements | 1,096.5 | 76.4 | 14.35× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,875.0 | 129.2 | 14.51× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,725.0 | 2,320.8 | 14.53× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,277.0 | 1,873.0 | 14.56× faster |
| 3D vector normalization | pre-existing rows | 1,116.3 | 76.5 | 14.59× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,366.7 | 1,875.0 | 14.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,979.5 | 333.0 | 14.95× faster |
| Arguments: unique options | 8 elements | 7,608.3 | 508.3 | 14.97× faster |
| 2D vector normalization | pre-existing rows | 1,120.8 | 74.8 | 14.98× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,083.0 | 333.0 | 15.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 375.0 | 15.33× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,339.6 | 1,845.8 | 15.35× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,404.2 | 1,845.8 | 15.39× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,875.0 | 445.8 | 15.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,775.0 | 812.5 | 15.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,277.1 | 333.3 | 15.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,335.4 | 145.9 | 16.01× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,683.3 | 1,604.2 | 16.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,417.0 | 333.0 | 16.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,437.5 | 333.0 | 16.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,175.0 | 316.6 | 16.35× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,295.8 | 1,595.9 | 16.48× faster |
| nanmin | 3 elements, finite/NaN | 1,523.1 | 91.9 | 16.57× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,261.0 | 1,644.8 | 16.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,537.5 | 1,575.0 | 16.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,635.4 | 1,575.0 | 16.91× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,075.0 | 300.0 | 16.92× faster |
| nanmax | 3 elements, finite/NaN | 1,521.5 | 89.8 | 16.94× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 333.0 | 16.95× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,708.0 | 333.0 | 17.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,575.0 | 325.0 | 17.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,792.0 | 334.0 | 17.34× faster |
| random.seed | seed value | 1,516.3 | 86.3 | 17.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,389.6 | 306.3 | 17.60× faster |
| Arguments: std correction | 8 × 3, float64 | 5,466.6 | 304.2 | 17.97× faster |
| Array protocol: contains | 3 int64 elements | 968.4 | 51.7 | 18.73× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,585.5 | 700.0 | 19.41× faster |
| unique | 3 elements | 3,708.0 | 182.7 | 20.30× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,443.7 | 2,295.8 | 22.41× faster |
| unique | 1,024 elements | 13,638.8 | 518.9 | 26.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,900.1 | 587.5 | 27.06× faster |
| std | 3 elements | 4,630.2 | 169.6 | 27.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,173.8 | 1,296.0 | 28.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,045.9 | 595.8 | 30.29× faster |
| unique: axis=0, return index | 8 × 2 | 13,035.4 | 429.2 | 30.37× faster |
| unique: axis=0, return counts | 512 × 2 | 127,366.6 | 3,962.5 | 32.14× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 177,060.4 | 5,404.2 | 32.76× faster |
| unique: axis=0, return counts | 8 × 2 | 14,591.7 | 441.7 | 33.04× faster |
| isclose | 3 elements | 7,226.0 | 210.8 | 34.28× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,291.6 | 4,025.0 | 35.35× faster |
| unique: axis=0, return index | 512 × 2 | 135,541.6 | 3,437.5 | 39.43× faster |
| allclose | 3 elements | 8,116.0 | 120.8 | 67.19× faster |
| 3D vector cross product | pre-existing rows | 9,537.5 | 81.5 | 117.02× faster |
| cross | 3 elements | 9,589.7 | 81.5 | 117.67× faster |
| Array protocol: repr | 3 int64 elements | 9,967.5 | 82.7 | 120.53× faster |
| coplanar | 4 points | 11,637.5 | 48.3 | 240.94× faster |
| coplanar | 1,024 points | 693,860.0 | 1,081.3 | 641.69× faster |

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
