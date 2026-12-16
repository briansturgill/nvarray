# nvarray full benchmark (arm64, darwin)

**2026-12-16 02:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.02× faster** · Average nvarray vs NumPy: **4.68× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 300.0 | 316.7 | 1.06× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.0 | 2,836.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.4 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 4,037.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.2 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.1 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.1 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| asarray | 3 elements | 59.4 | 59.4 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,943.7 | 1.01× faster |
| asarray | 1,024 elements | 59.4 | 58.5 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,112.5 | 11,850.0 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 201.6 | 192.8 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 218.9 | 206.1 | 1.06× faster |
| Array method: tolist | 3 elements | 110.4 | 100.8 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,250.0 | 6,562.5 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,862.5 | 10,711.2 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,500.0 | 6,687.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,743.5 | 46,892.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,933.5 | 58,138.7 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,649.4 | 51,339.0 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,333.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,948.3 | 38,555.8 | 1.17× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 404.2 | 345.8 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,479.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 153.8 | 130.4 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 18,645.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.5 | 1,053.2 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 18,792.0 | 1.19× faster |
| Array method: transpose | 3 elements | 154.6 | 130.2 | 1.19× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.8 | 8,741.7 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,183.4 | 5,041.7 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,261.7 | 5,858.3 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 166.9 | 134.6 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.3 | 1.26× faster |
| Array method: ravel | 3 elements | 97.2 | 77.2 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,641.6 | 5,264.6 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,757.1 | 1,392.1 | 1.26× faster |
| Array method: reshape | 1,024 elements | 144.5 | 112.5 | 1.28× faster |
| arctan2 | 1,024 elements | 6,826.5 | 5,314.6 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 591.7 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 104.2 | 1.29× faster |
| vecdot | 1,024 elements | 612.9 | 474.6 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 7,291.0 | 1.29× faster |
| concatenate | 3 elements | 386.0 | 297.1 | 1.30× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 541.0 | 1.31× faster |
| remainder | 1,024 elements | 5,202.3 | 3,962.4 | 1.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,417.0 | 4,125.0 | 1.31× faster |
| mod | 1,024 elements | 5,235.5 | 3,975.5 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| squeeze | 1 × 3 | 195.0 | 145.6 | 1.34× faster |
| Output reuse: log | 8 × 3, float64 | 308.4 | 229.1 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,172.9 | 11,254.1 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,195.8 | 11,258.4 | 1.35× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,787.5 | 1.35× faster |
| Output reuse: square | 512 × 3, float64 | 439.6 | 325.0 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,458.4 | 11,400.0 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 8,958.0 | 6,541.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,485.3 | 1,077.3 | 1.38× faster |
| zeros | 1,024 elements | 239.2 | 173.4 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 264.5 | 191.7 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,208.0 | 6,667.0 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,209.0 | 3,042.0 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,458.0 | 6,833.0 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,209.0 | 6,645.5 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.2 | 850.0 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,708.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,708.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,083.0 | 7,250.0 | 1.39× faster |
| concatenate | 1,024 elements | 685.2 | 491.5 | 1.39× faster |
| Output reuse: log10 | 8 × 3, float64 | 316.7 | 227.1 | 1.39× faster |
| float64 | scalar 3 | 86.9 | 62.3 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.5 | 7,417.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 416.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.7 | 61.7 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,768.8 | 2,677.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 183.4 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,708.0 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 562.5 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 507.5 | 356.4 | 1.42× faster |
| left shift | 1,024 elements | 470.8 | 330.2 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,854.5 | 6,208.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 507.4 | 355.5 | 1.43× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 175.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,054.7 | 1,434.3 | 1.43× faster |
| right shift | 1,024 elements | 499.8 | 348.8 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 316.7 | 220.8 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 1,709.0 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,770.5 | 6,083.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 556.2 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,209.0 | 1.45× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 229.2 | 1.45× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 214.5 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,712.5 | 3,225.0 | 1.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,834.0 | 6,042.0 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 233.4 | 1.46× faster |
| true divide | 1,024 elements | 485.9 | 330.8 | 1.47× faster |
| divide | 1,024 elements | 485.3 | 330.2 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,167.0 | 6,229.5 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 812.5 | 552.0 | 1.47× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 395.5 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 140.0 | 94.8 | 1.48× faster |
| frombuffer.writable | 3 elements | 139.8 | 94.6 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,000.0 | 1.48× faster |
| operator.right shift | 1,024 elements | 509.8 | 344.5 | 1.48× faster |
| operator.left shift | 1,024 elements | 482.7 | 325.4 | 1.48× faster |
| log | 1,024 elements | 3,245.6 | 2,184.2 | 1.49× faster |
| Array method: reshape | 3 elements | 144.4 | 96.9 | 1.49× faster |
| atleast 1d | 3 elements | 160.0 | 107.3 | 1.49× faster |
| atleast 1d | 1,024 elements | 159.2 | 106.5 | 1.49× faster |
| Output reuse: arccos | 8 × 3, float64 | 339.6 | 227.1 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 334.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 167.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 208.3 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 208.3 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,714.6 | 2,472.9 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,591.9 | 1,058.5 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 8,167.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| sqrt | 1,024 elements | 592.8 | 392.6 | 1.51× faster |
| flip | 3 elements | 268.8 | 177.9 | 1.51× faster |
| flip | 1,024 elements | 268.5 | 177.7 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,594.2 | 1,053.8 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,754.2 | 3,129.2 | 1.52× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 287.5 | 1.52× faster |
| cos | 1,024 elements | 2,849.3 | 1,871.9 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,375.0 | 2,209.0 | 1.53× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 8,312.5 | 1.53× faster |
| nvarray | 1,024 elements | 241.6 | 157.5 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 214.5 | 1.53× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 287.5 | 1.54× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 287.5 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 216.6 | 1.54× faster |
| repeat | 1,024 elements | 1,263.7 | 820.8 | 1.54× faster |
| sin | 1,024 elements | 2,773.4 | 1,799.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,416.5 | 2,208.0 | 1.55× faster |
| logical xor | 1,024 elements | 978.7 | 632.0 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,350.0 | 870.9 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 7,604.5 | 1.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 7,791.0 | 1.56× faster |
| prod | 1,024 elements | 2,153.3 | 1,383.5 | 1.56× faster |
| log2 | 1,024 elements | 3,307.5 | 2,118.1 | 1.56× faster |
| iterable | 1,024 elements | 92.5 | 59.2 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.0 | 2,209.0 | 1.57× faster |
| maximum | 1,024 elements | 499.9 | 319.0 | 1.57× faster |
| iterable | 3 elements | 93.1 | 59.4 | 1.57× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 658.4 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,479.5 | 2,208.0 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.6 | 216.7 | 1.58× faster |
| nvarray | 3 elements | 120.4 | 76.2 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,020.5 | 645.5 | 1.58× faster |
| in-place mod | 1,024 elements | 2,041.0 | 1,291.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,187.5 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,104.5 | 1.58× faster |
| minimum | 1,024 elements | 500.3 | 314.8 | 1.59× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 417.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,625.0 | 6,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.5 | 2,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,917.0 | 1.61× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 266.7 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,708.0 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,204.2 | 3,229.2 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,292.0 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,375.0 | 3,333.5 | 1.61× faster |
| Output reuse: radians | 8 × 3, float64 | 262.5 | 162.5 | 1.62× faster |
| empty | 1,024 elements | 145.1 | 89.8 | 1.62× faster |
| isinf | 1,024 elements | 380.8 | 234.8 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,770.5 | 1,708.0 | 1.62× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 2,779.2 | 1.63× faster |
| isnan | 1,024 elements | 380.6 | 233.5 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,917.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 1,898.1 | 1,163.5 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.5 | 6,333.0 | 1.63× faster |
| log10 | 1,024 elements | 3,574.8 | 2,190.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,333.0 | 8,166.0 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 912.5 | 558.4 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.5 | 1,708.0 | 1.63× faster |
| sqrt out | 512 elements | 416.7 | 254.2 | 1.64× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,077.1 | 1,264.6 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,083.0 | 7,958.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,292.0 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 270.9 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 445.9 | 270.8 | 1.65× faster |
| var | 1,024 elements | 5,188.5 | 3,150.6 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,854.2 | 1.65× faster |
| var | 3 elements | 4,417.5 | 2,676.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,834.0 | 1,708.0 | 1.66× faster |
| power | 3 elements | 272.2 | 163.8 | 1.66× faster |
| pow | 3 elements | 272.3 | 163.8 | 1.66× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| zeros | 3 elements | 123.5 | 73.9 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,417.0 | 6,229.5 | 1.67× faster |
| expm1 | 1,024 elements | 3,240.8 | 1,936.9 | 1.67× faster |
| sinh | 1,024 elements | 3,497.1 | 2,089.8 | 1.67× faster |
| square | 3 elements | 236.5 | 141.2 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 387.5 | 1.68× faster |
| array | 3 elements | 222.6 | 132.7 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,208.0 | 6,083.0 | 1.68× faster |
| Output reuse: power | 8 × 3, float64 | 566.7 | 337.5 | 1.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 383.3 | 1.69× faster |
| Array method: flatten | 1,024 elements | 337.5 | 200.2 | 1.69× faster |
| empty | 3 elements | 118.3 | 70.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 1,750.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 258.4 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 383.3 | 1.70× faster |
| square | 1,024 elements | 405.0 | 238.7 | 1.70× faster |
| frombuffer | 3 elements | 157.1 | 92.3 | 1.70× faster |
| ndim | 1,024 elements | 120.6 | 70.8 | 1.70× faster |
| Array method: copy | 1,024 elements | 340.3 | 199.1 | 1.71× faster |
| frombuffer | 1,024 elements | 157.1 | 91.9 | 1.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,812.0 | 1,058.6 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,750.0 | 1.71× faster |
| integer remainder | 1,024 elements, int64 | 1,800.5 | 1,049.1 | 1.72× faster |
| ndim | 3 elements | 120.4 | 70.0 | 1.72× faster |
| Output reuse: signbit | 512 × 3, float64 | 373.0 | 216.7 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,044.5 | 1,765.6 | 1.72× faster |
| integer mod | 1,024 elements, int64 | 1,813.8 | 1,044.3 | 1.74× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 158.3 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 979.5 | 1.74× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,229.1 | 3,562.5 | 1.75× faster |
| arccos | 1,024 elements | 4,174.8 | 2,387.3 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 737.5 | 420.9 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 387.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 729.5 | 416.0 | 1.75× faster |
| trunc | 1,024 elements | 408.8 | 232.9 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.5 | 2,583.0 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,979.1 | 5,660.5 | 1.76× faster |
| around.decimals | 1,024 elements | 1,955.0 | 1,108.8 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 141.6 | 1.77× faster |
| trunc | 3 elements | 238.3 | 134.8 | 1.77× faster |
| round.decimals | 1,024 elements | 1,963.5 | 1,108.5 | 1.77× faster |
| sin out | 512 elements | 1,741.6 | 981.3 | 1.77× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.2 | 3,077.1 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 431.3 | 241.7 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,542.0 | 2,542.0 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| multiply | 3 elements | 255.2 | 141.5 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,847.9 | 3,241.6 | 1.80× faster |
| isfinite | 1,024 elements | 367.5 | 203.5 | 1.81× faster |
| arctan | 1,024 elements | 3,982.3 | 2,199.4 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 739.5 | 408.3 | 1.81× faster |
| add | 3 elements | 260.0 | 143.2 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.4 | 183.4 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 458.0 | 1.82× faster |
| linalg.norm | 1,024 elements | 824.1 | 452.0 | 1.82× faster |
| subtract | 3 elements | 258.1 | 141.5 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 191.6 | 1.83× faster |
| logical not | 1,024 elements | 638.6 | 349.5 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 375.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,000.0 | 5,437.5 | 1.84× faster |
| add | 1,024 elements | 458.1 | 248.1 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,979.5 | 5,395.5 | 1.85× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 462.5 | 250.0 | 1.85× faster |
| integer add | 1,024 elements, int64 | 450.7 | 242.6 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,166.0 | 1.86× faster |
| multiply | 1,024 elements | 457.3 | 245.6 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,395.5 | 5,583.0 | 1.86× faster |
| subtract | 1,024 elements | 456.8 | 245.2 | 1.86× faster |
| where(condition): 1d | 8 elements | 256.2 | 137.5 | 1.86× faster |
| diagonal | 1 × 3 | 403.5 | 216.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 916.5 | 1.86× faster |
| fmax | 1,024 elements | 504.8 | 270.6 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,416.5 | 5,583.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 818.7 | 437.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 818.8 | 437.5 | 1.87× faster |
| fmin | 1,024 elements | 507.5 | 271.0 | 1.87× faster |
| floor | 1,024 elements | 405.2 | 216.3 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 450.1 | 240.0 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| ceil | 1,024 elements | 400.1 | 213.0 | 1.88× faster |
| Array method: flatten | 3 elements | 178.5 | 95.0 | 1.88× faster |
| rint | 1,024 elements | 391.3 | 208.1 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 462.5 | 245.8 | 1.88× faster |
| Array method: copy | 3 elements | 172.9 | 91.7 | 1.89× faster |
| diagonal | 32 × 32 | 408.7 | 216.0 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 516.6 | 273.0 | 1.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 529.2 | 279.1 | 1.90× faster |
| mod | 3 elements | 269.5 | 142.1 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,208.0 | 6,937.5 | 1.90× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,666.7 | 3,500.0 | 1.90× faster |
| arange | 1,024 elements | 430.0 | 225.7 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,541.7 | 808.4 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,458.5 | 2,333.0 | 1.91× faster |
| remainder | 3 elements | 270.2 | 141.3 | 1.91× faster |
| tan | 1,024 elements | 3,561.9 | 1,861.7 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,958.5 | 6,770.5 | 1.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.9 | 245.9 | 1.92× faster |
| fmin.different | 1,024 elements | 480.4 | 250.8 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 208.3 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 158.3 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,167.0 | 1,125.0 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 441.6 | 229.2 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,166.0 | 1.93× faster |
| atleast 2d | 3 elements | 305.2 | 157.9 | 1.93× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| log1p | 1,024 elements | 4,581.9 | 2,361.7 | 1.94× faster |
| atleast 2d | 1,024 elements | 306.5 | 157.7 | 1.94× faster |
| fromiter | 3 elements | 349.2 | 179.6 | 1.94× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,458.5 | 2,291.0 | 1.95× faster |
| size | 1,024 elements | 144.8 | 74.4 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.2 | 387.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,333.5 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.6 | 162.5 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 316.7 | 162.5 | 1.95× faster |
| normalize | 1,024 elements | 1,467.6 | 752.9 | 1.95× faster |
| size | 3 elements | 145.4 | 74.4 | 1.95× faster |
| bincount | 3 elements | 234.6 | 120.0 | 1.95× faster |
| 3D vector subtraction | pre-existing rows | 267.3 | 136.7 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 467.7 | 239.0 | 1.96× faster |
| empty like | 3 elements | 177.3 | 90.6 | 1.96× faster |
| bitwise or | 1,024 elements | 451.4 | 230.6 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,042.0 | 1.96× faster |
| bitwise and | 1,024 elements | 451.7 | 230.6 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.5 | 1,042.0 | 1.96× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.0 | 428.5 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 465.4 | 236.7 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,792.0 | 1,917.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 725.4 | 365.8 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 267.6 | 134.6 | 1.99× faster |
| fabs | 3 elements | 235.0 | 117.9 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 272.2 | 136.4 | 2.00× faster |
| bitwise xor | 1,024 elements | 460.1 | 230.5 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 458.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 258.4 | 129.2 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,083.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 258.4 | 129.1 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 833.0 | 416.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.5 | 416.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 568.7 | 283.3 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.5 | 279.2 | 2.01× faster |
| copysign | 3 elements | 256.9 | 127.9 | 2.01× faster |
| rad2deg | 3 elements | 224.0 | 111.3 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 5,583.0 | 2.02× faster |
| Output reuse: remainder | 8 × 3, float64 | 512.5 | 254.2 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,362.5 | 2,158.3 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,792.0 | 1,875.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.5 | 1,750.0 | 2.02× faster |
| 2D vector addition | pre-existing rows | 272.1 | 134.2 | 2.03× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 295.8 | 2.03× faster |
| divide | 3 elements | 252.6 | 124.4 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,896.0 | 1,916.5 | 2.03× faster |
| abs | 1,024 elements | 406.5 | 199.9 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,271.0 | 5,542.0 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,166.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,084.0 | 2.04× faster |
| fmax | 3 elements | 266.5 | 130.8 | 2.04× faster |
| negative | 1,024 elements | 408.1 | 200.2 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 1,083.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,083.0 | 2.04× faster |
| true divide | 3 elements | 252.4 | 123.7 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 3D vector addition | pre-existing rows | 272.9 | 133.7 | 2.04× faster |
| copy | 1,024 elements | 441.7 | 216.3 | 2.04× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.9 | 291.6 | 2.04× faster |
| arcsinh | 3 elements | 252.7 | 123.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,750.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,708.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.0 | 1,604.5 | 2.05× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.1 | 360.8 | 2.05× faster |
| fmin | 3 elements | 267.1 | 130.2 | 2.05× faster |
| degrees | 3 elements | 228.8 | 111.5 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 270.7 | 131.9 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 403.9 | 196.7 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,624.2 | 789.4 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 334.0 | 2.06× faster |
| integer divmod | 1,024 elements, int64 | 2,215.1 | 1,075.6 | 2.06× faster |
| absolute | 1,024 elements | 409.2 | 198.6 | 2.06× faster |
| signbit | 1,024 elements | 349.6 | 169.6 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,312.5 | 1,604.5 | 2.06× faster |
| operator.divmod | 1,024 elements | 2,248.0 | 1,088.8 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.5 | 1,917.0 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 405.6 | 196.4 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.3 | 224.8 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,630.2 | 788.8 | 2.07× faster |
| arcsin | 3 elements | 240.2 | 116.2 | 2.07× faster |
| arange | 3 elements | 261.1 | 126.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,625.0 | 5,604.5 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 2,805.7 | 1,352.1 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 466.1 | 224.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 1,062.5 | 2.08× faster |
| Array method: astype | 3 elements | 209.7 | 100.8 | 2.08× faster |
| power | 1,024 elements | 7,681.8 | 3,691.2 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,708.5 | 5,625.0 | 2.08× faster |
| pow | 1,024 elements | 7,686.5 | 3,690.4 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 400.2 | 192.1 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 1,458.0 | 2.09× faster |
| radians | 3 elements | 227.2 | 108.9 | 2.09× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 289.6 | 2.09× faster |
| integer equal | 1,024 elements, int64 | 432.2 | 207.1 | 2.09× faster |
| divmod | 1,024 elements | 5,256.7 | 2,518.4 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,417.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,229.0 | 5,375.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 2,250.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 2,208.5 | 2.09× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.1 | 287.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,709.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.5 | 109.9 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,583.0 | 1,708.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 120.8 | 2.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.1 | 120.8 | 2.10× faster |
| integer less | 1,024 elements, int64 | 435.6 | 207.0 | 2.10× faster |
| Output reuse: rint | 8 × 3, float64 | 245.8 | 116.7 | 2.11× faster |
| integer greater | 1,024 elements, int64 | 437.3 | 207.6 | 2.11× faster |
| integer less equal | 1,024 elements, int64 | 436.6 | 207.0 | 2.11× faster |
| integer greater equal | 1,024 elements, int64 | 436.4 | 206.9 | 2.11× faster |
| logical xor | 3 elements | 253.8 | 120.3 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| operator.xor | 1,024 elements | 478.7 | 226.6 | 2.11× faster |
| deg2rad | 3 elements | 230.8 | 108.9 | 2.12× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 708.0 | 334.0 | 2.12× faster |
| floor divide | 3 elements | 269.5 | 127.1 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.5 | 333.5 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| Output reuse: signbit | 8 × 3, float64 | 248.0 | 116.6 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,395.5 | 1,583.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,625.0 | 5,416.5 | 2.15× faster |
| sqrt out | 8 elements | 241.6 | 112.5 | 2.15× faster |
| bitwise not | 1,024 elements | 402.1 | 187.2 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.4 | 166.7 | 2.15× faster |
| bitwise invert | 1,024 elements | 402.7 | 187.0 | 2.15× faster |
| rint | 3 elements | 227.1 | 105.4 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,667.0 | 2,166.0 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 448.8 | 208.2 | 2.16× faster |
| integer not equal | 1,024 elements, int64 | 447.6 | 207.5 | 2.16× faster |
| integer abs | 1,024 elements, int64 | 407.0 | 188.6 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,625.0 | 4,458.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,625.0 | 4,458.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,270.5 | 4,292.0 | 2.16× faster |
| log1p | 3 elements | 240.4 | 111.2 | 2.16× faster |
| integer operator.positive | 1,024 elements, int64 | 413.7 | 191.3 | 2.16× faster |
| Output reuse: sum | 512 × 3, float64 | 4,266.6 | 1,970.9 | 2.16× faster |
| Arguments: index range | 512 × 3, float64 | 17,183.3 | 7,925.0 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 345.9 | 2.17× faster |
| logical or | 3 elements | 260.9 | 120.1 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,687.5 | 5,375.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,250.0 | 4,250.0 | 2.18× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.1 | 116.7 | 2.18× faster |
| invert | 1,024 elements | 408.4 | 187.3 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,270.5 | 5,167.0 | 2.18× faster |
| integer operator.negative | 1,024 elements, int64 | 417.2 | 191.1 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| sinh | 3 elements | 240.2 | 110.0 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.2 | 208.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,583.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,417.0 | 1,562.5 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,208.0 | 5,125.0 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 455.1 | 208.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.0 | 2.19× faster |
| integer operator.less | 1,024 elements, int64 | 455.3 | 208.0 | 2.19× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| integer operator.less equal | 1,024 elements, int64 | 456.9 | 208.5 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,798.0 | 818.8 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| arctan | 3 elements | 241.5 | 109.8 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,208.0 | 1,458.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,208.0 | 1,458.0 | 2.20× faster |
| sign | 1,024 elements | 975.7 | 443.3 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| Output reuse: invert | 8 × 3, int64 | 248.0 | 112.5 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,500.0 | 3,854.0 | 2.21× faster |
| log | 3 elements | 238.3 | 107.9 | 2.21× faster |
| expm1 | 3 elements | 237.9 | 107.7 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,584.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,334.0 | 5,125.0 | 2.21× faster |
| log10 | 3 elements | 239.6 | 108.3 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,125.0 | 2.22× faster |
| fmin.different | 3 elements | 242.5 | 109.4 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,500.0 | 3,834.0 | 2.22× faster |
| log2 | 3 elements | 239.4 | 107.9 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,333.0 | 2.22× faster |
| integer operator.not equal | 1,024 elements, int64 | 463.2 | 208.6 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 375.0 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 201.3 | 90.4 | 2.23× faster |
| Array method: max | 1,024 elements | 468.6 | 210.0 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 354.5 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 354.5 | 2.23× faster |
| random.rand | 1,024 elements | 3,773.1 | 1,686.9 | 2.24× faster |
| integer operator.absolute | 1,024 elements, int64 | 418.1 | 186.6 | 2.24× faster |
| exp | 3 elements | 236.7 | 105.6 | 2.24× faster |
| Array method: min | 1,024 elements | 469.0 | 209.0 | 2.24× faster |
| logical and | 1,024 elements | 1,043.6 | 465.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 750.0 | 333.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,291.0 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 166.0 | 2.26× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 288.1 | 127.3 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,604.5 | 5,125.0 | 2.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 312.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,875.0 | 3,916.0 | 2.27× faster |
| shape | 1,024 elements | 135.4 | 59.6 | 2.27× faster |
| unique | 1,024 elements | 13,602.5 | 5,985.6 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,812.5 | 3,875.0 | 2.27× faster |
| empty like | 1,024 elements | 206.5 | 90.8 | 2.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,150.0 | 8,854.2 | 2.28× faster |
| shape | 3 elements | 135.2 | 59.4 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,583.0 | 5,084.0 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 750.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,208.0 | 4,917.0 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 292.0 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 410.9 | 180.1 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 292.0 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 292.0 | 2.28× faster |
| Output reuse: fabs | 8 × 3, float64 | 266.6 | 116.7 | 2.28× faster |
| integer add | 3 elements, int64 | 249.7 | 109.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,517.1 | 1,970.8 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,250.0 | 2.30× faster |
| Output reuse: var | 512 × 3, float64 | 13,150.0 | 5,712.5 | 2.30× faster |
| vstack | 1,024 elements | 1,434.0 | 621.9 | 2.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,029.2 | 445.8 | 2.31× faster |
| isinf | 3 elements | 234.4 | 101.0 | 2.32× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,762.5 | 2,912.5 | 2.32× faster |
| signbit | 3 elements | 226.9 | 97.7 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,333.0 | 4,875.0 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 875.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 729.5 | 312.5 | 2.33× faster |
| Output reuse: vecdot | 8 × 3, float64 | 593.8 | 254.2 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Array method: all | 1,024 elements | 1,070.3 | 457.3 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,541.0 | 1,083.5 | 2.35× faster |
| arctan2 | 3 elements | 267.2 | 113.8 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,596.5 | 679.6 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,791.0 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 263.8 | 112.2 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,601.7 | 680.4 | 2.35× faster |
| isnan | 3 elements | 234.2 | 99.4 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,158.3 | 5,573.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 229.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| copy | 3 elements | 280.4 | 118.5 | 2.37× faster |
| isfinite | 3 elements | 233.7 | 98.7 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 1,750.0 | 2.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,250.0 | 5,591.7 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 333.5 | 2.37× faster |
| operator.divmod | 3 elements | 616.6 | 259.8 | 2.37× faster |
| integer multiply | 3 elements, int64 | 257.3 | 108.4 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,285.5 | 5,595.8 | 2.37× faster |
| integer divmod | 3 elements, int64 | 591.0 | 248.9 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,563.1 | 9,058.8 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 262.0 | 110.0 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,652.0 | 5,720.8 | 2.39× faster |
| integer subtract | 3 elements, int64 | 255.4 | 107.0 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,606.0 | 671.6 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 1,167.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 500.0 | 209.0 | 2.39× faster |
| in-place mod | 3 elements | 500.0 | 209.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,166.0 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| Arguments: reshape copy | 512 × 3, float64 | 916.6 | 379.2 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,875.0 | 3,666.0 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,385.4 | 570.8 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,167.0 | 2.43× faster |
| integer power | 3 elements, int64 | 255.5 | 105.2 | 2.43× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.4 | 529.2 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,166.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,729.5 | 2.43× faster |
| maximum | 3 elements | 258.6 | 105.6 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 833.5 | 2.45× faster |
| cos | 3 elements | 233.6 | 95.3 | 2.45× faster |
| integer pow | 3 elements, int64 | 256.2 | 104.5 | 2.45× faster |
| minimum | 3 elements | 263.6 | 107.5 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 917.0 | 2.45× faster |
| Arguments: std correction | 512 × 3, float64 | 13,689.6 | 5,579.1 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,658.3 | 5,560.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,500.0 | 3,458.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,500.0 | 3,458.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,202.1 | 895.8 | 2.46× faster |
| tan | 3 elements | 232.8 | 94.7 | 2.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.9 | 100.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,916.0 | 3,625.0 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,752.0 | 5,587.5 | 2.46× faster |
| ceil | 3 elements | 231.2 | 93.9 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.0 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 608.3 | 245.9 | 2.47× faster |
| arccos | 3 elements | 235.5 | 95.1 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.8 | 108.3 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,417.0 | 1,375.0 | 2.49× faster |
| transpose | 16 × 64 | 238.1 | 95.8 | 2.49× faster |
| transpose | 1 × 3 | 237.3 | 95.4 | 2.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 1,708.0 | 2.49× faster |
| floor | 3 elements | 234.9 | 94.3 | 2.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,959.0 | 1,187.5 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 334.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.8 | 158.4 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 917.0 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 604.2 | 241.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| sin | 3 elements | 233.0 | 93.2 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,917.0 | 1,166.0 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,479.1 | 3,787.5 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.0 | 2.50× faster |
| unravel index | 3 elements | 467.3 | 186.5 | 2.51× faster |
| integer positive | 3 elements, int64 | 230.3 | 91.8 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,791.0 | 2.51× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,068.8 | 425.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,458.0 | 1,375.0 | 2.51× faster |
| sign | 3 elements | 232.7 | 92.4 | 2.52× faster |
| hypot | 3 elements | 258.9 | 102.8 | 2.52× faster |
| count nonzero | 3 elements | 169.6 | 67.3 | 2.52× faster |
| nonzero | 3 elements | 335.0 | 132.9 | 2.52× faster |
| column stack | 1,024 elements | 1,873.1 | 741.9 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 583.3 | 2.53× faster |
| integer floor divide | 3 elements, int64 | 251.2 | 99.3 | 2.53× faster |
| positive | 3 elements | 232.5 | 91.8 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 258.3 | 2.53× faster |
| unique: return counts | 512 elements | 7,402.0 | 2,920.8 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 312.5 | 2.53× faster |
| bitwise and | 3 elements | 249.4 | 98.4 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 2,333.0 | 2.54× faster |
| squared distance | 1,024 elements | 971.7 | 383.1 | 2.54× faster |
| integer mod | 3 elements, int64 | 251.8 | 98.9 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.2 | 875.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.1 | 158.4 | 2.55× faster |
| integer negative | 3 elements, int64 | 230.2 | 90.2 | 2.55× faster |
| logical and | 3 elements | 261.4 | 102.3 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 254.2 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 1,792.0 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 362.5 | 141.6 | 2.56× faster |
| integer operator.subtract | 3 elements, int64 | 268.6 | 104.7 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 274.3 | 106.5 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| integer operator.add | 3 elements, int64 | 273.2 | 105.9 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| Output reuse: divide | 8 × 3, float64 | 387.5 | 150.0 | 2.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,981.3 | 2,702.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,066.7 | 412.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 230.2 | 89.0 | 2.59× faster |
| result type | 3 elements | 132.2 | 51.1 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 154.2 | 2.59× faster |
| invert | 3 elements | 231.3 | 89.1 | 2.60× faster |
| bitwise invert | 3 elements | 229.6 | 88.4 | 2.60× faster |
| integer remainder | 3 elements, int64 | 256.1 | 98.6 | 2.60× faster |
| integer abs | 3 elements, int64 | 231.6 | 89.1 | 2.60× faster |
| bitwise not | 3 elements | 231.7 | 89.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,937.5 | 4,958.5 | 2.61× faster |
| Output reuse: add | 8 × 3, float64 | 391.7 | 150.0 | 2.61× faster |
| Output reuse: subtract | 8 × 3, float64 | 391.7 | 150.0 | 2.61× faster |
| bitwise or | 3 elements | 256.5 | 98.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,416.5 | 5,125.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,750.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,416.0 | 5,104.5 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,979.5 | 4,937.5 | 2.63× faster |
| result type | 1,024 elements | 134.7 | 51.2 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,708.5 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 604.5 | 229.5 | 2.63× faster |
| isscalar | 1,024 elements | 469.2 | 177.9 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 291.0 | 2.65× faster |
| logical not | 3 elements | 232.9 | 87.9 | 2.65× faster |
| isscalar | 3 elements | 469.4 | 177.1 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,084.0 | 2.65× faster |
| reshape | 1,024 elements | 406.0 | 152.9 | 2.66× faster |
| integer operator.power | 3 elements, int64 | 262.8 | 98.9 | 2.66× faster |
| around.decimals | 3 elements | 1,429.2 | 537.7 | 2.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 366.6 | 2.66× faster |
| Output reuse: multiply | 8 × 3, float64 | 393.8 | 148.0 | 2.66× faster |
| right shift | 3 elements | 258.9 | 97.3 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 312.5 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| unravel index | 1,024 elements | 1,884.8 | 706.9 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 375.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| left shift | 3 elements | 265.0 | 99.3 | 2.67× faster |
| count nonzero | 1,024 elements | 513.8 | 191.9 | 2.68× faster |
| integer minimum | 3 elements, int64 | 256.2 | 95.6 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,520.5 | 4,291.0 | 2.68× faster |
| round.decimals | 3 elements | 1,438.5 | 535.2 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 895.5 | 333.0 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 333.0 | 2.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 362.5 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.0 | 959.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,584.0 | 959.0 | 2.69× faster |
| copysign | 1,024 elements | 702.3 | 260.6 | 2.69× faster |
| Output reuse: mean | 512 × 3, float64 | 5,325.0 | 1,975.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 834.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 834.0 | 2.70× faster |
| integer maximum | 3 elements, int64 | 256.7 | 94.9 | 2.70× faster |
| searchsorted | 1,024 elements | 8,119.4 | 2,997.9 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.5 | 2.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 875.0 | 2.71× faster |
| negative | 3 elements | 228.0 | 84.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,250.0 | 4,875.0 | 2.72× faster |
| column stack | 3 elements | 1,051.7 | 386.9 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 1,042.0 | 2.72× faster |
| integer equal | 3 elements, int64 | 256.9 | 94.4 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 229.5 | 2.72× faster |
| Array method: sum | 1,024 elements | 570.6 | 209.2 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,667.0 | 4,270.5 | 2.73× faster |
| bitwise xor | 3 elements | 264.0 | 96.5 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| sqrt | 3 elements | 225.0 | 82.2 | 2.74× faster |
| integer greater equal | 3 elements, int64 | 258.4 | 94.3 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,791.0 | 4,666.5 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,312.0 | 4,854.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer greater | 3 elements, int64 | 257.6 | 93.9 | 2.74× faster |
| greater | 3 elements | 258.4 | 94.1 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.0 | 333.5 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,708.5 | 4,625.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 333.0 | 2.75× faster |
| Output reuse: minimum | 8 × 3, float64 | 402.1 | 145.8 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D vector absolute value | pre-existing rows | 229.6 | 83.2 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,917.0 | 4,667.0 | 2.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.9 | 341.6 | 2.77× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.1 | 145.9 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 916.0 | 2.78× faster |
| integer not equal | 3 elements, int64 | 262.0 | 94.3 | 2.78× faster |
| integer less | 3 elements, int64 | 262.0 | 94.3 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| greater equal | 3 elements | 263.2 | 94.7 | 2.78× faster |
| equal | 3 elements | 264.1 | 95.0 | 2.78× faster |
| less | 3 elements | 264.5 | 95.0 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 233.6 | 83.9 | 2.78× faster |
| diag | 32 elements | 919.2 | 330.0 | 2.79× faster |
| integer less equal | 3 elements, int64 | 261.6 | 93.9 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 4,709.0 | 2.79× faster |
| in-place power | 3 elements | 291.5 | 104.5 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,083.0 | 4,687.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,104.0 | 4,687.5 | 2.80× faster |
| integer operator.remainder | 3 elements, int64 | 261.7 | 93.6 | 2.80× faster |
| less equal | 3 elements | 265.3 | 94.8 | 2.80× faster |
| operator.floordiv | 3 elements | 269.0 | 96.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,917.0 | 1,041.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,083.0 | 4,667.0 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,780.9 | 634.9 | 2.81× faster |
| not equal | 3 elements | 264.7 | 94.3 | 2.81× faster |
| integer power | 1,024 elements, int64 | 1,780.7 | 633.8 | 2.81× faster |
| abs | 3 elements | 235.3 | 83.7 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 229.5 | 2.81× faster |
| vstack | 3 elements | 1,132.7 | 402.3 | 2.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 891.7 | 316.6 | 2.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,691.6 | 600.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 608.4 | 2.82× faster |
| absolute | 3 elements | 234.9 | 83.1 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,417.0 | 1,208.0 | 2.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,112.5 | 2,866.6 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| integer operator.power | 1,024 elements, int64 | 1,793.3 | 630.2 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 272.2 | 95.6 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 235.9 | 82.8 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.greater equal | 3 elements, int64 | 273.6 | 95.8 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,145.5 | 750.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| bool | scalar 1,024 | 162.9 | 56.9 | 2.86× faster |
| bool | scalar 3 | 163.5 | 57.1 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 916.0 | 2.87× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.0 | 2.87× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,518.7 | 529.2 | 2.87× faster |
| floor divide | 1,024 elements | 5,158.4 | 1,795.2 | 2.87× faster |
| matmul | 1,024 elements | 656.7 | 228.5 | 2.87× faster |
| Arguments: bincount weights | 512 elements | 1,641.7 | 570.8 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 274.3 | 95.3 | 2.88× faster |
| Array method: astype | 1,024 elements | 657.8 | 228.5 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 345.9 | 2.88× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| integer operator.positive | 3 elements, int64 | 241.2 | 83.7 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.0 | 792.0 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 277.6 | 95.9 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 791.5 | 2.90× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,087.5 | 720.8 | 2.90× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.9 | 93.8 | 2.90× faster |
| stack | 1,024 elements | 1,563.7 | 539.1 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 277.4 | 95.6 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 243.2 | 83.8 | 2.90× faster |
| 3D vector unary plus | pre-existing rows | 244.2 | 84.1 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,541.5 | 875.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 875.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 875.0 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.0 | 93.9 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,458.0 | 1,187.5 | 2.91× faster |
| integer operator.less equal | 3 elements, int64 | 278.4 | 95.6 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,414.5 | 483.3 | 2.93× faster |
| Arguments: searchsorted right | 512 elements | 664.6 | 227.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 270.5 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,417.0 | 1,167.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,667.0 | 1,250.0 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 270.8 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| take | 1,024 elements | 2,841.5 | 965.0 | 2.94× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,177.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,270.5 | 770.5 | 2.95× faster |
| fliplr | 3 elements | 229.0 | 77.7 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.5 | 791.0 | 2.95× faster |
| integer operator.invert | 3 elements, int64 | 241.6 | 81.8 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.0 | 4,417.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,125.0 | 1,727.7 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,229.5 | 750.0 | 2.97× faster |
| dot | 1,024 elements | 504.3 | 169.2 | 2.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 244.8 | 82.1 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,687.5 | 4,250.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,709.0 | 4,250.0 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 209.0 | 2.99× faster |
| operator.xor | 3 elements | 278.2 | 93.0 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 241.9 | 80.8 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| reshape | 3 elements | 418.1 | 139.6 | 2.99× faster |
| fliplr | 1,024 elements | 231.0 | 77.1 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| operator.left shift | 3 elements | 282.1 | 94.1 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.5 | 320.8 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 233.3 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 791.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.8 | 422.9 | 3.00× faster |
| operator.right shift | 3 elements | 279.5 | 93.0 | 3.01× faster |
| array | 1,024 elements | 20,035.8 | 6,652.3 | 3.01× faster |
| diff | 1,024 elements | 1,320.0 | 436.9 | 3.02× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,645.5 | 875.0 | 3.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.5 | 491.7 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,729.5 | 3,208.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 245.8 | 3.03× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,062.5 | 350.0 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,745.8 | 1,556.2 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 792.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,066.7 | 3,954.2 | 3.05× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.7 | 316.7 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.7 | 595.8 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,417.0 | 3,084.0 | 3.05× faster |
| Array method: max | 3 elements | 375.7 | 122.7 | 3.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 312.5 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,458.0 | 3,083.0 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 854.5 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,666.7 | 541.7 | 3.08× faster |
| array equiv | 3 elements | 935.4 | 304.0 | 3.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| broadcast arrays | 1,024 elements | 762.7 | 247.3 | 3.08× faster |
| determinant | 32 × 32 | 4,825.5 | 1,563.6 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,791.5 | 3,166.5 | 3.09× faster |
| linalg.det | 32 × 32 | 4,834.0 | 1,563.2 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,675.0 | 541.6 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 916.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,583.5 | 834.0 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,229.5 | 1,041.0 | 3.10× faster |
| in-place bitwise xor | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| random.rand | 3 elements | 348.7 | 112.3 | 3.11× faster |
| sort | 3 elements, non-monotonic | 519.6 | 167.3 | 3.11× faster |
| broadcast arrays | 3 elements | 767.3 | 246.7 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,041.5 | 3.12× faster |
| diag | 3 elements | 667.3 | 213.7 | 3.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 792.0 | 3.13× faster |
| Array method: min | 3 elements | 376.3 | 120.1 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 916.0 | 3.14× faster |
| hstack | 1,024 elements | 1,143.1 | 363.8 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 792.0 | 3.16× faster |
| flatnonzero | 3 elements | 584.8 | 185.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| frombuffer.offset | 3 elements | 312.3 | 98.7 | 3.16× faster |
| distance | 1,024 elements | 1,305.9 | 412.7 | 3.16× faster |
| inner | 1,024 elements | 608.5 | 192.3 | 3.16× faster |
| hypot | 1,024 elements | 2,277.7 | 719.7 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 435.5 | 137.5 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,006.2 | 316.6 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,550.0 | 2,370.9 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,583.0 | 1,125.0 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| in-place left shift | 1,024 elements | 666.0 | 209.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.1 | 683.3 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 1,167.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 208.5 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 834.0 | 3.20× faster |
| 3D vector negation | pre-existing rows | 243.3 | 76.1 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.5 | 3.20× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 125.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 308.3 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 916.0 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.0 | 1,000.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,792.0 | 3.21× faster |
| 2D vector negation | pre-existing rows | 243.5 | 75.7 | 3.22× faster |
| Output reuse: equal | 8 × 3, float64 | 402.1 | 125.0 | 3.22× faster |
| positive | 1,024 elements | 629.0 | 195.4 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 316.0 | 98.1 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 917.0 | 3.23× faster |
| greater equal | 1,024 elements | 674.9 | 209.1 | 3.23× faster |
| eye | 32 × 32 | 973.3 | 301.5 | 3.23× faster |
| greater | 1,024 elements | 675.7 | 209.3 | 3.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,364.6 | 1,970.8 | 3.23× faster |
| moveaxis | 1 × 3 | 1,555.2 | 481.5 | 3.23× faster |
| less equal | 1,024 elements | 675.7 | 209.2 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,020.5 | 2,792.0 | 3.23× faster |
| less | 1,024 elements | 675.6 | 209.1 | 3.23× faster |
| equal | 1,024 elements | 676.1 | 209.2 | 3.23× faster |
| Output reuse: not equal | 8 × 3, float64 | 404.1 | 125.0 | 3.23× faster |
| Output reuse: greater | 8 × 3, float64 | 404.1 | 125.0 | 3.23× faster |
| Output reuse: greater equal | 8 × 3, float64 | 404.2 | 125.0 | 3.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,316.6 | 1,025.0 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 437.5 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 437.5 | 3.24× faster |
| moveaxis | 16 × 64 | 1,559.4 | 480.8 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.0 | 166.5 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 833.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 833.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 664.6 | 3.25× faster |
| Output reuse: clip | 8 × 3, float64 | 1,195.8 | 366.7 | 3.26× faster |
| not equal | 1,024 elements | 676.4 | 207.4 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 658.4 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 459.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 917.0 | 3.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,145.8 | 350.0 | 3.27× faster |
| Array method: prod | 3 elements | 440.2 | 134.4 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.5 | 833.0 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,041.5 | 3.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.5 | 520.5 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.5 | 3.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 583.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.5 | 1,083.0 | 3.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,646.0 | 500.0 | 3.29× faster |
| cumprod | 1,024 elements | 4,418.0 | 1,341.7 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 917.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,125.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,958.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.5 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.8 | 1,566.7 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,656.3 | 804.2 | 3.30× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 120.9 | 3.31× faster |
| diff | 3 elements | 1,125.8 | 339.6 | 3.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 458.5 | 3.32× faster |
| squared length | 1,024 elements | 531.2 | 160.0 | 3.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,187.5 | 958.0 | 3.33× faster |
| array equal | 3 elements | 779.8 | 233.7 | 3.34× faster |
| intp | scalar 3 | 189.2 | 56.5 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,208.5 | 958.0 | 3.35× faster |
| ix  | 1,024 elements | 1,297.8 | 385.9 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,170.9 | 347.9 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 458.0 | 3.37× faster |
| intp | scalar 1,024 | 188.5 | 55.8 | 3.38× faster |
| array equiv | 1,024 elements | 1,404.8 | 415.8 | 3.38× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,281.2 | 379.2 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.0 | 541.5 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 541.0 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.5 | 209.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| Array protocol: repr | 1,024 int64 elements | 14,212.5 | 4,186.3 | 3.40× faster |
| Output reuse: stack | 8 × 3, float64 | 1,472.9 | 433.3 | 3.40× faster |
| int64 | scalar 3 | 190.6 | 56.0 | 3.40× faster |
| rollaxis | 1 × 3 | 389.6 | 114.4 | 3.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,743.8 | 1,391.7 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,529.1 | 3.41× faster |
| rollaxis | 16 × 64 | 390.2 | 114.2 | 3.42× faster |
| full | 1,024 elements | 630.6 | 184.2 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,708.0 | 1,083.0 | 3.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,141.7 | 333.4 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,554.1 | 3.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 875.0 | 3.43× faster |
| Arguments: index tuple | 8 × 3, float64 | 958.4 | 279.2 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 291.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,437.5 | 1,000.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,437.5 | 1,000.0 | 3.44× faster |
| eye | 2 × 2 | 678.3 | 197.3 | 3.44× faster |
| int64 | scalar 1,024 | 189.6 | 55.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,667.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,167.0 | 917.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 458.5 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,625.0 | 1,625.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,541.0 | 1,020.5 | 3.47× faster |
| all | 1,024 elements | 1,478.9 | 425.8 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 608.4 | 175.0 | 3.48× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 275.0 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,395.5 | 2,979.0 | 3.49× faster |
| trace | 32 × 32 | 696.7 | 199.4 | 3.49× faster |
| logical or | 1,024 elements | 1,064.0 | 304.2 | 3.50× faster |
| operator.matmul | 1,024 elements | 663.5 | 189.4 | 3.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.8 | 633.3 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 614.5 | 175.0 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 426.8 | 121.2 | 3.52× faster |
| Array method: any | 3 elements | 729.6 | 207.1 | 3.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,000.0 | 1,416.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 542.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 531.7 | 150.1 | 3.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 916.0 | 3.55× faster |
| ix  | 3 elements | 1,307.1 | 368.4 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.0 | 143.1 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 993.7 | 279.2 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,229.5 | 1,750.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,083.0 | 1,708.5 | 3.56× faster |
| divmod | 3 elements | 612.0 | 171.5 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 583.0 | 3.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 542.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 833.0 | 3.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,729.5 | 1,041.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,709.0 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| full like | 1,024 elements | 733.1 | 204.0 | 3.59× faster |
| array equal | 1,024 elements | 1,242.9 | 345.6 | 3.60× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,791.6 | 6,614.5 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 833.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 959.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,727.1 | 1,308.4 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 542.0 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 833.0 | 3.63× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.8 | 139.0 | 3.63× faster |
| where | 1,024 elements | 1,045.1 | 287.6 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,000.0 | 1,375.0 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,181.2 | 1,972.9 | 3.64× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,679.2 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 834.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,479.0 | 1,500.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,541.5 | 2,333.0 | 3.66× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 458.0 | 125.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as left operand | 537.9 | 146.7 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,562.5 | 2,333.0 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.0 | 834.0 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 241.7 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,667.0 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 537.5 | 146.2 | 3.68× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 220.8 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,510.4 | 410.4 | 3.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,256.2 | 1,970.8 | 3.68× faster |
| trace | 1 × 3 | 682.5 | 185.2 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,297.9 | 6,562.5 | 3.70× faster |
| Output reuse: amax | 512 × 3, float64 | 6,702.1 | 1,808.3 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,368.8 | 6,572.9 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.0 | 141.3 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.8 | 141.2 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,333.5 | 1,167.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 875.0 | 3.71× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 820.8 | 220.8 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.2 | 139.3 | 3.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,416.0 | 917.0 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,450.0 | 6,562.4 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,542.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,541.5 | 3.73× faster |
| Output reuse: not equal | 512 × 3, float64 | 964.6 | 258.3 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,837.5 | 491.6 | 3.74× faster |
| take | 3 elements | 581.3 | 155.2 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,417.0 | 1,708.0 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 514.4 | 136.9 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.7 | 136.7 | 3.76× faster |
| meshgrid | two 32-element vectors | 6,419.6 | 1,708.1 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.7 | 140.9 | 3.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.5 | 139.7 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.5 | 1,417.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 708.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,437.5 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,666.5 | 1,500.0 | 3.78× faster |
| fromiter | 1,024 elements | 11,811.5 | 3,122.9 | 3.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,312.0 | 1,667.0 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.8 | 140.6 | 3.79× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,108.4 | 1,875.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,479.0 | 1,708.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 416.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,183.3 | 835.4 | 3.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 792.0 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 895.5 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.4 | 140.8 | 3.82× faster |
| Output reuse: left shift | 8 × 3, int64 | 462.5 | 120.8 | 3.83× faster |
| identity | 32 × 32 | 1,218.1 | 318.1 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 125.0 | 3.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,679.2 | 437.5 | 3.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 792.0 | 3.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 792.0 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,458.3 | 1,420.8 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,464.6 | 1,420.8 | 3.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,422.9 | 6,602.1 | 3.85× faster |
| ravel multi index | 3 elements | 598.8 | 155.2 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 787.5 | 204.1 | 3.86× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 120.8 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 333.0 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,042.0 | 1,041.0 | 3.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,637.5 | 6,595.8 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.8 | 138.3 | 3.89× faster |
| stack | 3 elements | 1,238.1 | 318.2 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.1 | 140.8 | 3.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,697.9 | 6,595.8 | 3.90× faster |
| Output reuse: prod | 512 × 3, float64 | 3,866.7 | 991.7 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,667.0 | 3.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.0 | 875.0 | 3.90× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.5 | 875.0 | 3.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.5 | 875.0 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 416.0 | 3.91× faster |
| round | 1,024 elements | 763.8 | 195.4 | 3.91× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,225.0 | 825.0 | 3.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,108.3 | 283.3 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,500.0 | 3.92× faster |
| isneginf | 1,024 elements | 1,138.1 | 290.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,291.5 | 583.0 | 3.93× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.1 | 204.2 | 3.94× faster |
| expand dims | 3 elements | 915.4 | 231.7 | 3.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,868.7 | 6,545.9 | 3.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,564.6 | 395.8 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,104.5 | 1,541.5 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,042.0 | 1,020.5 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,104.5 | 1,541.0 | 3.96× faster |
| expand dims | 1,024 elements | 917.3 | 231.2 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.0 | 1,375.0 | 3.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 448.2 | 112.9 | 3.97× faster |
| ones | 1,024 elements | 705.9 | 177.7 | 3.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 964.6 | 241.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.0 | 834.0 | 4.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.0 | 854.5 | 4.00× faster |
| Output reuse: equal | 512 × 3, float64 | 966.6 | 241.7 | 4.00× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| around | 1,024 elements | 791.7 | 197.9 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,167.0 | 1,541.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 241.6 | 4.02× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 241.7 | 4.03× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,042.0 | 1,000.0 | 4.04× faster |
| broadcast shapes | 3 elements | 754.4 | 186.5 | 4.05× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,191.7 | 541.7 | 4.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 833.0 | 4.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,417.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 443.3 | 109.2 | 4.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,395.5 | 834.0 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,645.8 | 404.2 | 4.07× faster |
| broadcast shapes | 1,024 elements | 762.3 | 186.7 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,146.0 | 1,500.0 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,042.0 | 1,959.0 | 4.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,129.1 | 275.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 434.0 | 105.7 | 4.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,633.4 | 395.8 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 455.3 | 109.9 | 4.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,625.0 | 875.0 | 4.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,625.0 | 875.0 | 4.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,625.0 | 875.0 | 4.14× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,291.0 | 2,000.0 | 4.15× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,122.9 | 270.8 | 4.15× faster |
| 2D vector addition | existing row, tuple as left operand | 451.4 | 108.8 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 814.6 | 195.9 | 4.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,375.0 | 4.18× faster |
| argmax | 1,024 elements | 1,301.9 | 311.3 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 458.0 | 4.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 458.0 | 4.19× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 154.2 | 4.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 804.2 | 4.20× faster |
| integer divide | 3 elements, int64 | 541.6 | 128.1 | 4.23× faster |
| integer true divide | 3 elements, int64 | 540.7 | 127.8 | 4.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,859.6 | 4,685.5 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,395.9 | 329.2 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 445.1 | 104.8 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 166.5 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 708.0 | 166.5 | 4.25× faster |
| Arguments: take clip | 512 × 3, float64 | 4,460.4 | 1,047.9 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,209.0 | 1,458.0 | 4.26× faster |
| Array method: sum | 3 elements | 377.9 | 88.6 | 4.27× faster |
| interp.unordered | 3 elements | 497.1 | 116.5 | 4.27× faster |
| cumsum | 1,024 elements | 4,461.9 | 1,044.6 | 4.27× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 587.5 | 137.5 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 441.5 | 103.3 | 4.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,604.5 | 375.0 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 458.1 | 106.7 | 4.29× faster |
| 3D vector addition | existing row, tuple as left operand | 471.9 | 109.9 | 4.29× faster |
| 2D vector addition | existing row, tuple as right operand | 446.2 | 103.9 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| array split | 1,024 elements | 3,491.9 | 810.8 | 4.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 471.2 | 109.3 | 4.31× faster |
| ptp | 1,024 elements | 1,482.1 | 343.3 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,392.3 | 322.1 | 4.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 485.5 | 4.33× faster |
| identity | 2 × 2 | 902.9 | 208.5 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,416.5 | 1,250.0 | 4.33× faster |
| bincount | 1,024 elements | 1,550.4 | 357.7 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,333.5 | 1,229.5 | 4.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,979.5 | 916.0 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 467.9 | 107.6 | 4.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 472.9 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 583.5 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,116.7 | 4,614.7 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,917.0 | 667.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.3 | 101.3 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,334.0 | 2,125.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,292.0 | 292.0 | 4.42× faster |
| interp | 3 elements | 500.4 | 112.9 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.0 | 834.0 | 4.45× faster |
| split | 1,024 elements | 3,849.8 | 864.4 | 4.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,041.5 | 458.0 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 500.0 | 4.46× faster |
| 3D vector addition | existing row, tuple as right operand | 470.1 | 105.2 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 469.5 | 104.9 | 4.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 460.4 | 102.8 | 4.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.5 | 604.5 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,268.8 | 945.9 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 454.1 | 4.51× faster |
| integer operator.true divide | 3 elements, int64 | 552.7 | 121.4 | 4.55× faster |
| array split | 3 elements | 3,047.1 | 668.7 | 4.56× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.9 | 104.2 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,983.3 | 1,091.7 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,667.0 | 583.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 312.5 | 4.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.0 | 916.0 | 4.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 875.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| broadcast to | 3 elements | 1,384.0 | 299.4 | 4.62× faster |
| broadcast to | 1,024 elements | 1,386.7 | 299.8 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| indices | 32 × 32 | 2,068.8 | 446.7 | 4.63× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.9 | 295.9 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 584.0 | 4.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 772.9 | 166.6 | 4.64× faster |
| split | 3 elements | 3,361.9 | 724.0 | 4.64× faster |
| ones like | 1,024 elements | 856.5 | 184.4 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,521.0 | 542.0 | 4.65× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,243.7 | 479.1 | 4.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,958.5 | 2,125.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,139.6 | 456.2 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.8 | 548.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 541.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 541.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 416.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| matmul | 3 elements | 516.2 | 109.5 | 4.71× faster |
| full | 3 elements | 473.5 | 100.4 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,520.5 | 958.0 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,870.8 | 1,452.1 | 4.73× faster |
| meshgrid | two 3-element vectors | 5,780.8 | 1,217.7 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.5 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 541.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 541.0 | 4.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,792.0 | 583.0 | 4.79× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,537.5 | 320.8 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.5 | 542.0 | 4.81× faster |
| zeros like | 1,024 elements | 793.7 | 164.8 | 4.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,417.0 | 917.0 | 4.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 354.5 | 4.82× faster |
| full like | 3 elements | 576.7 | 119.6 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,027.1 | 6,820.9 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,004.2 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 2,634.6 | 541.7 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 312.5 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 312.5 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| where | 3 elements | 522.0 | 107.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,645.5 | 541.0 | 4.89× faster |
| nonzero | 1,024 elements | 2,387.9 | 487.3 | 4.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.4 | 429.2 | 4.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 584.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,404.2 | 6,762.5 | 4.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.4 | 583.3 | 4.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 875.0 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,542.0 | 917.0 | 4.95× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,891.7 | 583.3 | 4.96× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 162.5 | 4.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 250.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 162.5 | 5.00× faster |
| std | 1,024 elements | 5,354.6 | 1,070.8 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,959.0 | 791.5 | 5.00× faster |
| vecdot | 3 elements | 467.7 | 93.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| repeat | 3 elements | 567.9 | 112.3 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 312.5 | 5.07× faster |
| integer operator.matmul | 3 elements, int64 | 496.0 | 97.9 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.5 | 583.5 | 5.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,645.5 | 916.0 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 291.5 | 5.08× faster |
| sum | 1,024 elements | 1,067.0 | 210.2 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 417.0 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 416.5 | 5.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,804.2 | 350.0 | 5.15× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,079.1 | 5,825.0 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 250.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 250.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,520.5 | 875.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 250.0 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,708.5 | 1,875.0 | 5.18× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,641.6 | 316.7 | 5.18× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 583.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 375.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 458.0 | 5.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,291.0 | 437.5 | 5.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| clip | 1,024 elements | 1,876.2 | 358.0 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.5 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 500.0 | 5.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,887.5 | 550.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 459.0 | 5.27× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,304.2 | 437.5 | 5.27× faster |
| 2D vector cross product | pre-existing rows | 301.8 | 57.2 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| amax | 1,024 elements | 931.4 | 176.4 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| rad2deg | 1,024 elements | 1,270.1 | 240.3 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 583.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,150.0 | 5,685.4 | 5.30× faster |
| amin | 1,024 elements | 929.5 | 174.7 | 5.32× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 125.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,000.0 | 1,875.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 329.2 | 5.35× faster |
| degrees | 1,024 elements | 1,272.2 | 237.6 | 5.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,858.4 | 533.3 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,417.0 | 1,750.0 | 5.38× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,667.0 | 1,791.0 | 5.40× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 1,037.5 | 5.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,292.0 | 792.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| zeros like: dtype=bool | 8 elements | 700.0 | 129.1 | 5.42× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,520.8 | 279.2 | 5.45× faster |
| interp.unordered | 1,024 elements | 51,998.1 | 9,529.4 | 5.46× faster |
| Output reuse: stack | 512 × 3, float64 | 6,129.2 | 1,114.6 | 5.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,431.2 | 441.7 | 5.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,537.5 | 279.2 | 5.51× faster |
| random.randint | 1,024 elements | 8,463.5 | 1,532.9 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,312.5 | 416.5 | 5.55× faster |
| Array method: all | 3 elements | 656.1 | 118.1 | 5.56× faster |
| tile | 1,024 elements | 1,872.3 | 336.7 | 5.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,333.5 | 958.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| ravel multi index | 1,024 elements | 3,636.0 | 651.0 | 5.59× faster |
| zeros like: dtype=int | 8 elements | 700.0 | 125.0 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 700.0 | 125.0 | 5.60× faster |
| zeros like: dtype=bool | 512 elements | 760.4 | 135.4 | 5.62× faster |
| Array method: any | 1,024 elements | 1,129.2 | 200.4 | 5.63× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,198.0 | 212.5 | 5.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.5 | 500.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,834.0 | 500.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 416.0 | 5.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,429.2 | 770.9 | 5.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 250.0 | 5.75× faster |
| Output reuse: sum | 8 × 3, float64 | 1,150.0 | 200.0 | 5.75× faster |
| radians | 1,024 elements | 1,268.2 | 220.3 | 5.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.5 | 416.0 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 1,833.0 | 5.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 584.0 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 6,691.6 | 1,154.2 | 5.80× faster |
| argmin | 3 elements | 612.7 | 105.6 | 5.80× faster |
| linspace: dtype=float64 | 512 samples | 3,000.0 | 516.7 | 5.81× faster |
| fabs | 1,024 elements | 1,285.2 | 221.0 | 5.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 458.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,135.4 | 537.5 | 5.83× faster |
| argmax | 3 elements | 612.3 | 104.8 | 5.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 542.0 | 5.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.0 | 584.0 | 5.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 541.0 | 5.85× faster |
| deg2rad | 1,024 elements | 1,271.9 | 216.3 | 5.88× faster |
| argwhere | 1,024 elements | 3,766.1 | 637.2 | 5.91× faster |
| Array method: mean | 3 elements | 1,196.3 | 201.9 | 5.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 583.0 | 5.93× faster |
| searchsorted | 3 elements | 569.6 | 95.8 | 5.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,708.0 | 791.0 | 5.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,959.0 | 1,000.0 | 5.96× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,854.2 | 1,316.7 | 5.97× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 295.8 | 5.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,202.1 | 366.7 | 6.01× faster |
| unique: return index | 512 elements | 13,437.5 | 2,229.2 | 6.03× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,195.8 | 362.5 | 6.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 937.5 | 154.2 | 6.08× faster |
| inner | 3 elements | 461.0 | 75.8 | 6.08× faster |
| operator.matmul | 3 elements | 506.0 | 82.7 | 6.12× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,425.0 | 395.8 | 6.13× faster |
| around | 3 elements | 606.5 | 98.5 | 6.16× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 770.5 | 125.0 | 6.16× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.0 | 150.0 | 6.17× faster |
| hstack | 3 elements | 830.6 | 134.3 | 6.18× faster |
| linspace: dtype=int64 | 512 samples | 3,687.5 | 595.9 | 6.19× faster |
| Output reuse: prod | 8 × 3, float64 | 1,135.4 | 183.3 | 6.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 177.1 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 208.0 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,209.0 | 354.5 | 6.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,979.5 | 959.0 | 6.24× faster |
| Output reuse: amax | 8 × 3, float64 | 1,227.1 | 195.8 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,593.8 | 412.5 | 6.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 145.8 | 6.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.0 | 625.0 | 6.33× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,654.1 | 260.4 | 6.35× faster |
| argsort | 3 elements, non-monotonic | 733.3 | 115.2 | 6.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,041.0 | 791.0 | 6.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,362.5 | 6.37× faster |
| Output reuse: logical or | 8 × 3, float64 | 929.2 | 145.8 | 6.37× faster |
| mean | 1,024 elements | 1,588.3 | 244.2 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 416.0 | 6.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 541.0 | 6.55× faster |
| 2D vector dot product | pre-existing rows | 356.0 | 54.2 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| dot | 3 elements | 363.0 | 54.9 | 6.61× faster |
| unique: return index | 8 elements | 2,618.7 | 395.8 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 416.0 | 6.66× faster |
| 3D vector dot product | pre-existing rows | 367.4 | 54.9 | 6.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.5 | 6.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,937.5 | 437.5 | 6.71× faster |
| ones | 3 elements | 542.1 | 80.6 | 6.73× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 262.5 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.5 | 458.0 | 6.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 229.0 | 6.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,235.4 | 183.4 | 6.74× faster |
| Output reuse: any | 8 × 3, float64 | 1,152.1 | 170.9 | 6.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 395.5 | 6.74× faster |
| Output reuse: all | 8 × 3, float64 | 1,154.2 | 170.9 | 6.75× faster |
| diagflat | 32 elements | 2,513.5 | 371.0 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,417.0 | 500.0 | 6.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,417.0 | 500.0 | 6.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.0 | 667.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,312.5 | 2,950.0 | 6.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,166.0 | 750.0 | 6.89× faster |
| Output reuse: all | 512 × 3, float64 | 4,539.5 | 658.3 | 6.90× faster |
| ones like | 3 elements | 694.6 | 100.2 | 6.93× faster |
| round | 3 elements | 588.0 | 84.7 | 6.94× faster |
| Output reuse: isneginf | 8 × 3, float64 | 795.8 | 114.6 | 6.94× faster |
| 3D vector squared length | pre-existing rows | 375.5 | 53.9 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 417.0 | 7.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| isclose | 1,024 elements | 9,682.3 | 1,362.1 | 7.11× faster |
| squared length | 3 elements | 383.4 | 53.9 | 7.11× faster |
| 2D vector squared length | pre-existing rows | 380.1 | 53.2 | 7.14× faster |
| linspace: dtype=int64 | 8 samples | 2,941.7 | 410.4 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| argmin | 1,024 elements | 1,302.9 | 180.8 | 7.21× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,508.3 | 208.4 | 7.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,460.4 | 1,718.7 | 7.25× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,487.5 | 341.7 | 7.28× faster |
| linspace: dtype=bool | 512 samples | 3,370.9 | 462.5 | 7.29× faster |
| Output reuse: take | 8 × 3, float64 | 1,004.2 | 137.5 | 7.30× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,562.5 | 1,583.0 | 7.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 417.0 | 7.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,235.4 | 1,656.3 | 7.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,541.0 | 208.0 | 7.41× faster |
| outer | 3 elements | 1,074.2 | 144.8 | 7.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,283.3 | 1,654.2 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,477.1 | 333.3 | 7.43× faster |
| allclose | 1,024 elements | 10,685.4 | 1,425.6 | 7.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,875.0 | 383.3 | 7.50× faster |
| linspace: dtype=float64 | 8 samples | 2,535.5 | 337.5 | 7.51× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,145.5 | 417.0 | 7.54× faster |
| isposinf | 1,024 elements | 1,475.0 | 193.5 | 7.62× faster |
| Array protocol: contains | 1,024 int64 elements | 1,138.7 | 149.2 | 7.63× faster |
| cumsum | 3 elements | 839.2 | 109.8 | 7.64× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,498.0 | 195.8 | 7.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| ptp | 3 elements | 1,307.5 | 169.2 | 7.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,560.5 | 2,629.2 | 7.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 120.8 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 250.0 | 7.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 417.0 | 7.84× faster |
| Arguments: interp period | 8 elements | 5,439.6 | 691.7 | 7.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 667.0 | 7.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,101.5 | 520.2 | 7.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 375.0 | 7.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,958.5 | 375.0 | 7.89× faster |
| outer | 1,024 elements | 8,643.3 | 1,080.6 | 8.00× faster |
| isneginf | 3 elements | 776.5 | 96.9 | 8.01× faster |
| squared distance | 3 elements | 626.1 | 77.7 | 8.06× faster |
| random.uniform | 3 elements | 1,083.7 | 133.5 | 8.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 981.3 | 120.8 | 8.12× faster |
| zeros like | 3 elements | 631.4 | 77.7 | 8.13× faster |
| 2D vector squared distance | pre-existing rows | 615.1 | 75.0 | 8.20× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,641.6 | 200.0 | 8.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 208.0 | 8.21× faster |
| prod | 3 elements | 848.7 | 103.3 | 8.22× faster |
| 3D vector squared distance | pre-existing rows | 627.8 | 76.2 | 8.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,104.5 | 375.0 | 8.28× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,645.8 | 197.9 | 8.32× faster |
| cross | 1,024 × 3 | 14,929.6 | 1,789.9 | 8.34× faster |
| linspace: endpoint=False | 512 samples | 2,641.7 | 316.7 | 8.34× faster |
| indices | 2 × 2 | 1,493.7 | 178.7 | 8.36× faster |
| cumprod | 3 elements | 807.7 | 96.3 | 8.39× faster |
| diagflat | 3 elements | 2,223.3 | 264.4 | 8.41× faster |
| Output reuse: any | 512 × 3, float64 | 4,208.3 | 500.0 | 8.42× faster |
| linspace: dtype=bool | 8 samples | 2,706.2 | 320.8 | 8.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,483.4 | 650.0 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.5 | 375.0 | 8.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,233.3 | 145.8 | 8.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 129.1 | 8.49× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,139.5 | 133.3 | 8.55× faster |
| linspace: retstep=True | 512 samples | 2,868.8 | 335.5 | 8.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,542.0 | 1,334.0 | 8.65× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,129.2 | 358.4 | 8.73× faster |
| any | 3 elements | 1,098.5 | 125.4 | 8.76× faster |
| linspace: retstep=True | 8 samples | 2,443.7 | 275.0 | 8.89× faster |
| interp.periodic | 3 elements | 5,133.5 | 566.3 | 9.06× faster |
| linspace: endpoint=False | 8 samples | 2,237.5 | 245.9 | 9.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,025.0 | 112.5 | 9.11× faster |
| Output reuse: take | 512 × 3, float64 | 3,908.3 | 427.1 | 9.15× faster |
| distance | 3 elements | 953.1 | 103.8 | 9.18× faster |
| 3D vector distance | pre-existing rows | 939.1 | 102.2 | 9.19× faster |
| amax | 3 elements | 815.0 | 88.1 | 9.25× faster |
| 2D vector distance | pre-existing rows | 949.6 | 100.9 | 9.41× faster |
| sum | 3 elements | 852.6 | 89.3 | 9.55× faster |
| linspace | 1,024 elements | 3,008.3 | 312.8 | 9.62× faster |
| clip | 3 elements | 1,154.1 | 119.8 | 9.63× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,204.2 | 125.0 | 9.63× faster |
| amin | 3 elements | 824.9 | 85.5 | 9.65× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,141.7 | 220.8 | 9.70× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,104.2 | 216.7 | 9.71× faster |
| Output reuse: mean | 8 × 3, float64 | 2,043.7 | 204.1 | 10.01× faster |
| roll | 1,024 elements | 3,510.4 | 347.9 | 10.09× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,781.3 | 175.0 | 10.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 229.5 | 10.35× faster |
| isposinf | 3 elements | 1,023.3 | 98.8 | 10.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 583.5 | 10.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 583.0 | 10.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,145.5 | 584.0 | 10.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,670.9 | 158.4 | 10.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,187.5 | 584.0 | 10.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,335.4 | 670.8 | 10.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,437.0 | 583.0 | 11.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 584.0 | 11.06× faster |
| linalg.norm | 3 elements | 682.7 | 61.7 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,479.5 | 583.0 | 11.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,479.5 | 583.0 | 11.11× faster |
| 3D vector length (norm) | pre-existing rows | 687.0 | 61.7 | 11.13× faster |
| mean | 3 elements | 1,385.8 | 123.1 | 11.26× faster |
| 2D vector length (norm) | pre-existing rows | 684.1 | 60.7 | 11.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 208.0 | 11.32× faster |
| nansum | 3 elements, finite/NaN | 2,097.7 | 181.5 | 11.56× faster |
| interp | 1,024 elements | 4,865.2 | 417.3 | 11.66× faster |
| random.randint | 3 elements | 2,196.0 | 186.5 | 11.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,531.3 | 1,220.9 | 11.90× faster |
| any | 1,024 elements | 1,497.1 | 125.6 | 11.92× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,533.4 | 204.2 | 12.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,708.0 | 458.0 | 12.46× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,464.6 | 116.7 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,750.0 | 458.0 | 12.55× faster |
| all | 3 elements | 1,065.9 | 84.7 | 12.58× faster |
| Output reuse: var | 8 × 3, float64 | 5,014.5 | 395.8 | 12.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,812.0 | 458.0 | 12.69× faster |
| determinant | 3 × 3 | 1,413.5 | 110.6 | 12.78× faster |
| unique: return counts | 8 elements | 4,370.8 | 341.7 | 12.79× faster |
| roll | 3 elements | 3,252.3 | 252.3 | 12.89× faster |
| linalg.det | 3 × 3 | 1,430.3 | 110.6 | 12.93× faster |
| Output reuse: std | 8 × 3, float64 | 5,333.3 | 402.1 | 13.26× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,891.7 | 2,320.8 | 13.31× faster |
| argwhere | 3 elements | 1,256.6 | 94.4 | 13.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,145.5 | 458.0 | 13.42× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,585.4 | 550.0 | 13.79× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,156.2 | 2,258.3 | 13.80× faster |
| Arguments: unique equal nan | 8 elements | 4,391.6 | 316.7 | 13.87× faster |
| tile | 3 elements | 1,613.3 | 116.0 | 13.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,834.0 | 417.0 | 13.99× faster |
| normalize | 3 elements | 1,076.3 | 76.5 | 14.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| linspace | 3 elements | 2,303.9 | 162.1 | 14.21× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,845.8 | 129.2 | 14.29× faster |
| 3D vector normalization | pre-existing rows | 1,111.7 | 76.9 | 14.46× faster |
| 2D vector normalization | pre-existing rows | 1,089.7 | 75.2 | 14.49× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 34,020.8 | 2,325.0 | 14.63× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,339.5 | 158.3 | 14.78× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,172.9 | 2,304.2 | 14.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.0 | 417.0 | 14.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.5 | 417.0 | 14.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 417.0 | 14.99× faster |
| Arguments: unique options | 8 elements | 7,706.3 | 500.0 | 15.41× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,777.1 | 437.5 | 15.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,272.9 | 339.6 | 15.53× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,829.2 | 814.6 | 15.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,979.5 | 312.5 | 15.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.5 | 333.0 | 16.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 334.0 | 16.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,417.0 | 333.0 | 16.27× faster |
| nanmin | 3 elements, finite/NaN | 1,516.0 | 93.1 | 16.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,242.3 | 1,669.8 | 16.31× faster |
| nanmax | 3 elements, finite/NaN | 1,526.0 | 93.3 | 16.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,647.9 | 1,687.5 | 16.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,249.9 | 1,708.3 | 16.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,339.6 | 1,712.5 | 16.55× faster |
| Arguments: var correction | 8 × 3, float64 | 5,172.9 | 312.5 | 16.55× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,414.6 | 1,687.5 | 16.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,164.6 | 304.2 | 16.98× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,612.5 | 329.2 | 17.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.0 | 334.0 | 17.09× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 292.0 | 17.12× faster |
| random.seed | seed value | 1,511.5 | 87.9 | 17.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,792.0 | 333.0 | 17.39× faster |
| Arguments: std correction | 8 × 3, float64 | 5,464.6 | 304.2 | 17.96× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,479.1 | 304.1 | 18.02× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,433.3 | 1,437.5 | 18.39× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,637.5 | 1,441.7 | 18.48× faster |
| Array protocol: contains | 3 int64 elements | 942.8 | 50.5 | 18.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,260.4 | 1,395.9 | 18.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,579.1 | 1,391.6 | 19.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,756.2 | 679.2 | 20.25× faster |
| unique | 3 elements | 3,833.0 | 183.8 | 20.85× faster |
| std | 3 elements | 4,662.7 | 175.6 | 26.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,029.2 | 575.0 | 27.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,156.5 | 1,297.5 | 28.64× faster |
| unique: axis=0, return index | 8 × 2 | 12,725.0 | 433.3 | 29.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,720.8 | 587.5 | 30.16× faster |
| unique: axis=0, return counts | 512 × 2 | 125,831.2 | 3,964.6 | 31.74× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,008.3 | 5,408.3 | 31.80× faster |
| unique: axis=0, return counts | 8 × 2 | 14,745.8 | 445.9 | 33.07× faster |
| isclose | 3 elements | 7,378.3 | 217.1 | 33.99× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,050.0 | 3,993.7 | 35.32× faster |
| unique: axis=0, return index | 512 × 2 | 133,408.4 | 3,429.2 | 38.90× faster |
| allclose | 3 elements | 8,348.5 | 124.0 | 67.33× faster |
| 3D vector cross product | pre-existing rows | 9,410.9 | 81.3 | 115.76× faster |
| cross | 3 elements | 9,590.3 | 80.9 | 118.55× faster |
| Array protocol: repr | 3 int64 elements | 10,147.3 | 81.8 | 124.05× faster |
| coplanar | 4 points | 11,760.8 | 49.0 | 240.02× faster |
| coplanar | 1,024 points | 693,165.8 | 1,088.3 | 636.93× faster |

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
